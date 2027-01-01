# GeneraTestum

GeneraTestum is a test scaffold generator for Python and Java. The installable package is `pytest_gen` (setuptools name `pytest-code-generator`, CLI `pytest-gen`). It analyzes source modules and writes pytest or JUnit 5-oriented test files, with an optional Panel GUI and AI assistant.

**Product site:** [https://keepdevops.github.io/GeneraTestum/](https://keepdevops.github.io/GeneraTestum/)

**Releases:** [https://github.com/keepdevops/GeneraTestum/releases](https://github.com/keepdevops/GeneraTestum/releases)

This public repository holds the website and installation material only. Application source is not published here.

## Install

Quick install on Linux or macOS (downloads the latest release wheel):

```bash
curl -fsSL https://raw.githubusercontent.com/keepdevops/GeneraTestum/main/install.sh | bash
```

Or follow the step-by-step guide in [INSTALL.md](INSTALL.md), including Windows.

## System requirements

- Python 3.8 or newer
- `pip`
- Supported platforms for the published wheel: Linux, macOS, and Windows (pure Python package, `py3-none-any`)

Optional:

- Panel GUI needs the dependencies shipped with the wheel (`panel`, `param`, `bokeh`, `pandas`, and related packages)
- AI features need provider credentials as documented in INSTALL.md (OpenAI, Anthropic, or local Ollama)
- Dashboard extra: `pip install "pytest-code-generator[dashboard]"` after the base install

## License

Apache License 2.0. Copyright 2026 Bret Kuhne, Coficube LLC. See [LICENSE](LICENSE).
