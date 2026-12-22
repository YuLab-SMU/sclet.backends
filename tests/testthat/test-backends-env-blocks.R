test_that("sclet_scenic_env pins a full, tested SCENIC dependency set", {
    env <- sclet_scenic_env
    pkgs <- env@packages
    expect_true("python=3.10" %in% pkgs)
    expect_true("pyscenic==0.12.1" %in% pkgs)
    expect_true("loompy==3.0.7" %in% pkgs)
    # Transitive pins needed for current pySCENIC compatibility (#27)
    expect_true("setuptools==80.9.0" %in% pkgs)
    expect_true("arboreto==0.1.6" %in% pkgs)
    expect_true("dask==2024.2.1" %in% pkgs)
    expect_true("distributed==2024.2.1" %in% pkgs)
    expect_true("dask-expr==0.5.3" %in% pkgs)
    expect_true("pyarrow==20.0.0" %in% pkgs)
})

test_that("sclet_env_setup_error raises an actionable sclet_env_setup_failed error", {
    env <- sclet_scenic_env
    err <- tryCatch(
        sclet_env_setup_error(
            env,
            simpleError("Error installing package(s): 'pip', 'wheel', 'setuptools'")
        ),
        error = function(e) e
    )
    expect_s3_class(err, "sclet_env_setup_failed")
    expect_match(conditionMessage(err), "sclet_scenic_env")
    expect_match(conditionMessage(err), "BASILISK_CUSTOM_PYTHON_3_10")
})

test_that("sclet_numpy_compat restores np.object when numpy is present", {
    skip_if_not(reticulate::py_available())
    has_numpy <- tryCatch({
        reticulate::import("numpy")
        TRUE
    }, error = function(e) FALSE)
    skip_if_not(has_numpy)

    # Restore the alias and ensure the shim is idempotent and error-free.
    sclet_numpy_compat()
    np <- reticulate::import("numpy")
    expect_true(reticulate::py_has_attr(np, "object"))
})
