test_that("the device an environment runs on is reported per environment", {
    local_mocked_bindings(sclet_env_gpu_available = function(envname) {
        identical(envname, "sclet_scvi_env")
    }, .package = "sclet.backends")
    expect_identical(sclet_env_device("sclet_scvi_env"), "cuda")
    expect_identical(sclet_env_device("sclet_cellrank_env"), "cpu")
})

test_that("an environment that is not there cannot see a card", {
    expect_error(sclet_env_gpu_available("sclet_gpu_env_not_built_at_all"),
        class = "sclet_unknown_env")
})
