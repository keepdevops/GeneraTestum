#!/usr/bin/env bash
# Install the latest GeneraTestum release wheel from keepdevops/GeneraTestum.
set -euo pipefail

REPO="keepdevops/GeneraTestum"
API="https://api.github.com/repos/${REPO}"

need_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "error: required command not found: $1" >&2
    exit 1
  fi
}

need_cmd curl
need_cmd python3

if ! python3 -m pip --version >/dev/null 2>&1; then
  echo "error: python3 -m pip is required" >&2
  exit 1
fi

# Default to --user outside a virtualenv; inside a venv, install into the env.
if [[ -z "${PIP_ARGS+x}" ]]; then
  if [[ -n "${VIRTUAL_ENV:-}" ]]; then
    PIP_ARGS=""
  else
    PIP_ARGS="--user"
  fi
fi

tmpdir=$(mktemp -d)
cleanup() {
  rm -rf "${tmpdir}"
}
trap cleanup EXIT

echo "Fetching latest release metadata for ${REPO}..."
release_json="${tmpdir}/release.json"
http_code=$(curl -fsSL -o "${release_json}" -w "%{http_code}" "${API}/releases/latest" || true)
if [[ "${http_code}" != "200" ]]; then
  echo "error: could not fetch latest release (HTTP ${http_code}). Publish a release with a .whl asset first." >&2
  exit 1
fi

# Prefer a .whl asset; fall back to first downloadable asset name ending in .whl via python
mapfile -t wheel_info < <(python3 - "${release_json}" <<'PY'
import json, sys
path = sys.argv[1]
with open(path, encoding="utf-8") as f:
    data = json.load(f)
tag = data.get("tag_name") or ""
assets = data.get("assets") or []
wheel = next((a for a in assets if str(a.get("name", "")).endswith(".whl")), None)
if not tag or not wheel:
    sys.exit(2)
print(tag)
print(wheel["name"])
print(wheel["browser_download_url"])
PY
) || {
  echo "error: latest release has no .whl asset" >&2
  exit 1
}

TAG="${wheel_info[0]}"
ASSET_NAME="${wheel_info[1]}"
ASSET_URL="${wheel_info[2]}"
DEST="${tmpdir}/${ASSET_NAME}"

echo "Downloading ${ASSET_NAME} (${TAG})..."
curl -fsSL -o "${DEST}" "${ASSET_URL}"

echo "Installing with: python3 -m pip install ${PIP_ARGS} ${ASSET_NAME}"
# shellcheck disable=SC2086
python3 -m pip install ${PIP_ARGS} "${DEST}"

echo "Install complete. Try: pytest-gen --help"
