# Official CI kernel certificate: run 47636678971 on commit 337d2e66

`kernel-certificate-run47636678971.zip` is the GitHub Actions artifact `kernel-certificate`
(artifact id 15990522664) from the push run of the workflow "Kernel certificate":

- Run: https://github.com/BenFrohman/p2q-jumps-lean/actions/runs/47636678971 (conclusion: success)
- Commit: 337d2e662391fffe119ed5350cd51fda72158ffd (main, "Merge pull request #44 from BenFrohman/truthgate/repin-v161")
- Run date: 2026-12-06 04:06 CT (10:06 UTC)
- Artifact expires on GitHub: 2027-03-06
- Zip SHA-256: 1ac6af14b29ce6c0614f2cecd3cdcf76c4f017b06748cd62bd0013e45664b61f
- Zip MD5: 19fde11404f1f965e2603c7474170551

The zip is committed byte-for-byte as GitHub produced it, and it is byte-identical to the file
`certificates__kernel-certificate-337d2e66-run47636678971.zip` in Zenodo record 24885316 (v1.6.1).
The same zip is attached to the GitHub release `cert-run-47636678971`.

Contents (11 files, unmodified; SHA-256 of each in `SHA256SUMS.txt`):
KernelCertificateAudit.lean, axioms.txt, axioms.raw.txt, build.log, coverage.txt,
environment.txt, lake-manifest.json, lake-manifest.json.sha256, leanchecker.txt,
modules.txt, sorry-scan.txt.

What the certificate shows:
- environment.txt: leanprover/lean4:v4.26.0, commit 337d2e66.
- lake-manifest.json.sha256 = 4d3ae22e8ed4d49aca48ed63bd17a6e491c1a7d22469f20494b7c147a85f0dcc,
  equal to the sha256 of the committed lake-manifest.json.
- build.log: "Build completed successfully (8565 jobs)."
- sorry-scan.txt: "RESULT: 0 hits".
- axioms.txt / axioms.raw.txt: every declaration depends only on propext, Classical.choice
  and/or Quot.sound; 0 occurrences of sorryAx.
- leanchecker.txt: "RESULT: 819 of 819 modules replayed through the kernel, 0 failures".

Why a zip and not the extracted files: the artifact's generated `KernelCertificateAudit.lean`
has no module header and is not a built module, so committing it extracted makes the required
"header" check (scripts/lean_header.py) and the kernel-certificate coverage check
(scripts/check_lean_coverage.py) fail. The zip keeps every artifact file exactly as CI produced it.

The older files directly in certificates/ (16 Nov 2026, local logs recorded around 922aa91)
are unchanged and kept as historical logs.
