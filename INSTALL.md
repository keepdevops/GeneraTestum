# Install GeneraTestum

GeneraTestum ships as a Python wheel on [GitHub Releases](https://github.com/keepdevops/GeneraTestum/releases). The setuptools project name is `pytest-code-generator`; the import package is `pytest_gen`; the console script is `pytest-gen`.

## System requirements

| Requirement | Notes |
| --- | --- |
| Python | 3.8 or newer |
| pip | Current `pip` recommended |
| OS | Linux, macOS, or Windows (pure Python wheel) |

## Linux and macOS

### Option A: install script

```bash
curl -fsSL https://raw.githubusercontent.com/keepdevops/GeneraTestum/main/install.sh | bash
```

The script downloads the latest `.whl` asset from this repository's Releases and installs it with `python3 -m pip`. Outside a virtualenv it defaults to `--user`; inside a virtualenv it installs into the active env. Override flags with `PIP_ARGS`, for example:

```bash
curl -fsSL https://raw.githubusercontent.com/keepdevops/GeneraTestum/main/install.sh | PIP_ARGS='--upgrade' bash
```

### Option B: manual pip install from the latest release

```bash
# Resolve the latest release tag and download the wheel
TAG=$(curl -fsSL https://api.github.com/repos/keepdevops/GeneraTestum/releases/latest | python3 -c "import sys,json; print(json.load(sys.stdin)['tag_name'])")
ASSET=$(curl -fsSL "https://api.github.com/repos/keepdevops/GeneraTestum/releases/tags/${TAG}" | python3 -c "import sys,json; print(next(a['name'] for a in json.load(sys.stdin)['assets'] if a['name'].endswith('.whl')))")
curl -fsSL -o "/tmp/${ASSET}" "https://github.com/keepdevops/GeneraTestum/releases/download/${TAG}/${ASSET}"
python3 -m pip install --user "/tmp/${ASSET}"
```

Verify:

```bash
pytest-gen --help
python3 -c "from pytest_gen import generate_tests; print('ok')"
```

## Windows

1. Install [Python 3.8+](https://www.python.org/downloads/) and ensure `python` and `pip` are on `PATH`.
2. Open PowerShell and download the latest `.whl` from [Releases](https://github.com/keepdevops/GeneraTestum/releases).
3. Install it:

```powershell
python -m pip install --user path\to\pytest_code_generator-*-py3-none-any.whl
pytest-gen --help
```

`install.sh` targets Unix shells. On Windows, use the manual wheel download above.

## Optional extras

Dashboard (FastAPI UI):

```bash
python3 -m pip install --user "pytest-code-generator[dashboard]"
```

AI providers use environment variable names such as `OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, `PYTEST_GEN_AI_PROVIDER`, and `PYTEST_GEN_AI_MODEL`. Set values locally; do not commit secrets.

## Quick usage

```bash
pytest-gen generate path/to/module.py
pytest-gen gui --port 5007
```

Library:

```python
from pytest_gen import generate_tests, GeneratorConfig
generate_tests("module.py", config=GeneratorConfig(output_dir="tests"))
```

## Troubleshooting

- If `pytest-gen` is not found after a `--user` install, add your user scripts directory to `PATH` (Linux/macOS often `~/.local/bin`).
- Prefer a virtual environment if you do not want a user-site install: create a venv, activate it, then `pip install` the downloaded wheel without `--user`.
