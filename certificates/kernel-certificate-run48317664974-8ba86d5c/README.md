# Official CI kernel certificate: run 48317664974 on commit 8ba86d5c

`kernel-certificate-run48317664974.zip` is the GitHub Actions artifact `kernel-certificate`
(artifact id 16322718471) from the push run of the workflow "Kernel certificate":

- Run: https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/48317664974 (conclusion: success)
- Commit: 8ba86d5c201961c9df5584c630cd4e63a7931a96 (main, "Merge pull request #47 from BenFrohman/certs/kernel-certificate-run47636678971")
- Run date: 2026-12-09 07:55 CT (13:55 UTC)
- Artifact expires on GitHub: 2027-03-09
- Zip SHA-256: 031e7a52cb886eb7e8e3210b75ebaa3adeb90fc4b930e2c59bae0c3b82a339e6

The zip is committed byte-for-byte as GitHub produced it (downloaded from the artifact API; its
members were checked against `gh run download` of the same artifact). The Lean sources, lakefile,
lake-manifest.json and lean-toolchain at 8ba86d5c are identical to those on `main` when this file was added.

Contents (11 files, unmodified; SHA-256 of each in `SHA256SUMS.txt`):
KernelCertificateAudit.lean, axioms.raw.txt, axioms.txt, build.log, coverage.txt, environment.txt, lake-manifest.json, lake-manifest.json.sha256, leanchecker.txt, modules.txt, sorry-scan.txt.

Result lines, quoted from the files:
- environment.txt: `lean-toolchain: leanprover/lean4:v4.26.0`
- build.log: `Build completed successfully (8568 jobs).`
- sorry-scan.txt: `RESULT: 0 hits`
- axioms.txt: `AUDIT PASS: 5411 theorems in 814 modules depend only on propext, Classical.choice, Quot.sound (or on no axioms)`
- leanchecker.txt: `RESULT: 822 of 822 modules replayed through the kernel, 0 failures`

Why a zip and not the extracted files: the artifact's generated `KernelCertificateAudit.lean`
has no module header and is not a built module, so committing it extracted would put an
unbuilt `.lean` file in the tree. The zip keeps every artifact file exactly as CI produced it.

The older certificate files elsewhere in certificates/ (run 43983732101, run 47636678971) are unchanged and kept as history.
