#' @keywords internal
#' @noRd
NULL

.onLoad <- function(libname, pkgname) {
    ns <- asNamespace(pkgname)
    sclet::sclet_backend_register(list(
        run = get("sclet_basilisk_run", ns),
        env_path = get("sclet_env_path", ns),
        gpu_env_for = get("sclet_gpu_env_for", ns),
        gpu_status = get("sclet_gpu_status", ns),
        env_device = get("sclet_env_device", ns),
        gpu_scan = get("sclet_gpu_scan", ns),
        env_check = get("sclet_env_check", ns),
        env_clean_vars = get("sclet_env_clean_vars", ns),
        env_entry = get("sclet_env_entry", ns),
        env_python = get("sclet_env_python", ns)
    ))
}

.onUnload <- function(libpath) {
    sclet::sclet_backend_register(NULL)
}
