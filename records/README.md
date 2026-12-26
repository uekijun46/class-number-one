# Records of the earlier long runs

These files are copied from the branches `k53-data`, `k59-data`, `k125-data` and from the folders `k53/`, `k59/`, `k125/` of the branch `main` of the working repository https://github.com/uekijun46/Weber_class_number.
They record the long computations of step 1 (c) for p^n ∈ {53, 59, 5³} that were run in GitHub Actions and were not run again from these files.
The residues and the complete logs are in `k53-data.tar.gz`, `k59-data.tar.gz` and `k125-data.tar.gz` of the release `data-2026-12` of this repository.

- `k53/`: the two integers |Nm det C_i| of step (c) (`nmdet_*_set1.txt`, `nmdet_*_set2.txt`; 43,113 and 44,278 digits) and the output of the gcd check (`gcd.txt`), from GitHub Actions run 47638348543; the SHA-256 of the certificate and of the remaining matrix of steps (a)(b) (`cert.sha256`, `dense.sha256`), from run 47592715595; the record of the computation (`RESULT.md`).
- `k59/`: the same for p^n = 59 (48,686 and 50,453 digits; combining run 49614904054); `primes.sha256` and `tcheck.txt` concern the set T. The integers were computed again from the stored residues on December 26, 2026 (`checks/s1_k59_c_combine.txt`), with the same SHA-256.
- `k125/`: the residues of step (c) (`R0.txt`, `R1.txt`), the log of steps (a)(b) (`span_fast_n_b.log`), the job log of the verification run 47698608508 (`job_146237223609.txt`, ending with "PASS: the gcd is 1"), and the record of the computation (`RESULT.md`).

The files `RESULT.md` are working records written during the computations; they refer to paths of the working branches.
