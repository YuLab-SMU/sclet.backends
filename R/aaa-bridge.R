# The bridge to sclet's internal state contract.
#
# `sclet` exports one hatch, `sclet_internals()`, holding the helpers the
# satellite packages need as a named list (state, records, progress, the error
# constructor, `%||%`). Bind those names into this package's namespace so the
# moved code keeps calling them unqualified. A missing name fails loudly at
# load time, which is the failure you want.

..sclet <- sclet::sclet_internals()
..sclet_names <- names(..sclet)
for (..n in ..sclet_names) {
    assign(..n, ..sclet[[..n]])
}
rm(..sclet, ..sclet_names, ..n)
