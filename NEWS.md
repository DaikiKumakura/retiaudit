# retiaudit 0.1.1

* A `pyproject.toml` counts as a Poetry marker only when it has a `[tool.poetry]`
  table, as in reticulate 1.47. uv and PEP 621 projects no longer get
  `PROJECT_TOOLING_HINT`.
* The default `r-reticulate` environment is looked up in
  `RETICULATE_VIRTUALENV_ROOT` first, then `WORKON_HOME`, as in
  `reticulate::virtualenv_root()`.
* New findings: `INVALID_PYTHON_ENV` and `PYTHON_ENV_NAME_UNVERIFIED` for
  `RETICULATE_PYTHON_ENV`; `EXPECTED_ACTIVATED_MISMATCH` and
  `EXPECTED_LOCAL_ENV_MISMATCH` when an activated or project-local environment
  would win over `expected`.
* The Markdown report points to `reticulate::py_discover_config()` for
  confirmation.

# retiaudit 0.1.0

* First release.
