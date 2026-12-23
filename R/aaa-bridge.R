# The bridge to sclet's internal helpers.
#
# `sclet_internals()` hands over 263 names, but this package only calls four of
# them unqualified. Binding all 263 would shadow this package's own functions
# with same-named core functions at load time, so bind exactly the four needed.
# A missing name fails loudly at load time, which is the failure you want.

..needed <- c("%||%", "sclet_error", "sclet_progress", "sclet_progress_start")
..sclet <- sclet::sclet_internals()
..missing <- setdiff(..needed, names(..sclet))
if (length(..missing)) {
    stop("sclet.backends: sclet_internals() is missing required helper(s): ",
        paste(..missing, collapse = ", "), call. = FALSE)
}
for (..n in ..needed) {
    assign(..n, ..sclet[[..n]])
}
rm(..sclet, ..needed, ..missing, ..n)
