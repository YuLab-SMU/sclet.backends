# sclet.backends 1.3.1

- Split the Python-environment layer out of `sclet`: this package owns the eight
  pinned `basilisk` environments, the lazy-build logic and the interpreter
  runner, so installing `sclet` no longer pulls in `basilisk`.
- Interpreter paths and cache environment values are quoted in every
  subprocess call, so an `SCLET_ENV_ROOT` containing spaces no longer breaks
  builds or import checks.
- `jsonlite` and `reticulate` are in `Imports`; eleven undeclared dependencies
  are gone.
- The bridge binds only the four core helpers this package actually uses from
  `sclet_internals()`.
- The GPU probe caches by the resolved environment path, skips the torch probe
  when no interpreter is present, and the duplicate `sclet_gpu_available()` is
  removed.
- Unloading clears only this package's backend hooks, so hooks registered by
  other packages survive.
- A README and this NEWS file are included.
