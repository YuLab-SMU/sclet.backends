# sclet.backends

Python environments for [sclet](https://github.com/YuLab-SMU/sclet).

This package has **no user-facing exports**. It is installed so that sclet's
Python-backed methods — SCENIC, CellOracle, CellPhoneDB, cell2location, scVI,
CellRank and RegVelo — can build and run their pinned environments on first use.
sclet needs it only for those methods; everything else works without it.

Install: `remotes::install_github("YuLab-SMU/sclet.backends")`

Documentation lives in sclet: `?sclet_env_check`, `?sclet_env_path`,
`?sclet_gpu_status`.
