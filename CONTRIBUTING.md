# Community review

Reviewing the source requires no execution. Is there a supported way to release the mapping without interrupting Start and Search? Suggestions for checking the exact mapped file, handling access errors and using a monotonic timer are welcome.

For an issue, include Windows build, game, package version, inner error, mapping observations, whether the update completed and whether Start and Search recovered. Negative results are useful. Remove account names, SIDs, device names and personal paths. Do not upload raw traces or desktop screenshots.

For a pull request, explain the change, list tests and limitations, and refresh SHA256SUMS.txt for changed files. Keep the scripts readable and avoid automatic elevation, downloads or persistent changes. Checksums compare the seven listed files byte for byte. Line-ending conversions change hashes. Matching hashes alone do not prove safety.
