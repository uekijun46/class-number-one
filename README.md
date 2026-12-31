# Programs and certificates for "Class number one for some layers of cyclotomic ℤ_p-extensions of ℚ"

This repository contains the programs and the certificates for the computations in the note

> Jun Ueki, *Class number one for some layers of cyclotomic ℤ_p-extensions of ℚ*, preprint, December 2026.

A PDF of the note is in `paper/`.
For each of the eleven prime powers p^n in Theorem 1.1 of the note, the note shows that the layer k_{p^n} of degree p^n of the cyclotomic ℤ_p-extension of ℚ has class number 1, without assuming the generalized Riemann hypothesis (GRH).
The same programs also give a second proof for p^n = 23, which was proved earlier by Chakkour and Kim (see the note).
Each proof has three steps, and the folders follow them.

| folder | step of the note | what the programs prove |
|---|---|---|
| `step1/` | Section 4 (Propositions 4.4 and 4.11) | the prime ideals above the split primes of a finite set are principal |
| `step2/` | Section 5 (Propositions 5.2 and 5.6) | an upper bound for the class number |
| `step3/` | Section 6 (Proposition 6.4) | no odd prime ℓ with ℓ^f below the bound divides the class number |

As in Section 1.1 of the note, a *certificate* is a list of elements of the ring of integers used in step 1, and a *verifier* is a program that checks a certificate.

**Status.** The note is a preprint and is not peer reviewed. The programs were written and audited with Claude (Anthropic) under the direction of the author; the reports of the audits are the files `docs/audit_*.md` of the working repository https://github.com/uekijun46/Weber_class_number (branch `chat/2026-12-24` at the time of this release), and `docs/recomputed.md` there states what the audits computed again and what they did not.

## Requirements

Python 3.10 or later, and

```sh
pip install python-flint==0.9.0 numpy scipy
```

The verifiers use only python-flint (FLINT and Arb) and numpy.
PARI/GP (through `pip install cypari2`) is used only by `step3/fge2_check.py`, and in the searches that produced the certificates; the searches are not part of the proofs.
The C programs in `step3/` are compiled with `gcc -O2 -o luf luf.c -lm` (and the same for `luf3.c`).

## What was run again

On December 26, 2026, the commands below were run again from a fresh copy of these files (Python 3.13, python-flint 0.9.0, two cores).
In the tables, "yes" means that the output agrees with the note; the times are wall-clock times on one core.
The long computations were not run again; their records are in `records/` and in the release `data-2026-12` (see "Large files and long computations").

### Step 1: principal prime ideals

| p^n | certificate | command (in `step1/`) | time | run again |
|---|---|---|---|---|
| 23 | `data/k23/` | see below | 30 s | yes |
| 29 | `data/k29/` | base and first range as below; the other 80 ranges: see "Large files" | 1 s (base) | base and first range |
| 7² | `data/k7_2/cert_k7_2.txt` | `python3 verify.py data/k7_2/cert_k7_2.txt` | 10 s | yes |
| 3⁴ | `data/k3_4/` | `python3 verify.py data/k3_4/base_cert.txt --complete 10000000`; the 82 ranges: see "Large files" | 3 s (base) | base |
| 31 | `data/k31/span_cert.txt` | `python3 span.py data/k31/span_cert.txt --rows 1000,1000000 --core 60` | 3 min | yes |
| 37 | `data/k37/span_cert.txt` | `python3 span.py data/k37/span_cert.txt` | 8 min | yes |
| 41 | `data/k41/span_cert.txt` | `python3 span.py data/k41/span_cert.txt` | 16 min | yes |
| 43 | `data/k43/span_cert.txt` | `python3 span.py data/k43/span_cert.txt` | 12 min | yes |
| 47 | `data/k47/span_cert.txt` | `python3 span.py data/k47/span_cert.txt` | 48 min | yes |
| 53 | `data/k53/cert.txt` | steps (a)(b) and (c), see below | (a)(b): about 2 h; (c): GitHub Actions | earlier run; record in `records/k53/` |
| 59 | `data/k59/cert.txt` | steps (a)(b) and (c), see below | (a)(b): 49 min; (c): GitHub Actions, then 3 min | (a)(b) yes; (c) CRT and gcd from the stored residues |
| 5³ | `data/k125/cert.txt` | `span_fast_n.py`, `det_np_n.py`, see below | GitHub Actions | earlier run; record in `records/k125/` |

For p^n ∈ {23, 29, 3⁴} (Proposition 4.4), a certificate consists of a base file and of range files.
`verify.py CERT --complete B` checks a base file that covers all split primes below B, and `verify.py ROWS --range A B` checks a range file for the split primes q with A ≤ q < B.
`aggregate.py DIR PROCS p n END` checks that the ranges recorded in `DIR/summary_*.json` cover [0, END) without a gap, recomputes the split primes and the prime sums with ball arithmetic, and prints the bound of Proposition 5.2; from a summary it uses only the fact that the range passed `verify.py`.
For p^n = 23:

```sh
cd step1
python3 verify.py data/k23/base_cert.txt --complete 30000
python3 verify.py data/k23/rows_30000_1000000.txt --range 30000 1000000
python3 verify.py data/k23/rows_1000000_25000000.txt --range 1000000 25000000
python3 verify.py data/k23/rows_25000000_50000000.txt --range 25000000 50000000
python3 aggregate.py data/k23 2 23 1 50000000          # h < 30.1354 < 47
```

For p^n = 29 and 3⁴, `python3 aggregate.py data/k29 1 29 1 4000000000` (72 s) and `python3 aggregate.py data/k3_4 1 3 4 30000000000` (166 s) print h < 42.7877 < 59 and h < 99.8767 < 163; they rely on the range files listed in "Large files", which were checked in GitHub Actions and checked again with a second, separately written program (`data/k29/recheck/`, `data/k3_4/recheck/`).

For p^n ∈ {31, …, 59, 5³} (Proposition 4.11), `span.py` carries out steps (a), (b) and (c) of the proof.
It also prints a bound "UNDER GRH"; that line is not used in the note, which uses only the line `SPAN PASS` and the list of settled primes.
`span_fast.py` is the same verifier with faster steps (a)(b), and `span_fast2.py` also writes the remaining matrix, on which `det_np.py` computes the integers Nm(det C_i) of step (c) by the Chinese remainder theorem (Remark 4.12):

```sh
SPAN_DUMP=dense.pkl SPAN_PRIMES=primes.txt python3 span_fast2.py data/k59/cert.txt --nogrh
python3 det_np.py dense.pkl info 6                           # the sets and the auxiliary primes needed
python3 det_np.py dense.pkl res SET K0 K1 OUT                # residues; split into many jobs in practice
python3 det_np.py dense.pkl combine SET OUT...               # CRT, checked against the bound and further primes
python3 det_np.py dense.pkl gcd nmdet_*_set*.txt             # PASS if the gcd is a power of p
```

For p^n = 59, steps (a)(b) were run again here: the remaining matrix `dense.pkl` and the list of primes `primes.txt` have the SHA-256 checksums recorded in `k59-data.tar.gz` of the release `data-2026-12` (`k59cert/dense/`).
The residues Nm(det C_i) mod l of step (c) were not computed again (they took many GitHub Actions jobs); from the stored residues (`k59cert/res/` in `k59-data.tar.gz`), `det_np.py ... combine` and `det_np.py ... gcd` were run again and gave the two integers of the note (48,686 and 50,453 digits, the same SHA-256 as `k59cert/combine/`) and gcd 1.

For p^n = 5³, `span_fast_n.py data/k125/cert.txt --rows 4,400 --rows-protect 2 --stop-density 0.5 --dump d.npz` and `det_np_n.py d.npz info|res|final` play the same roles.
The programs in `step1/export/` made the certificates for p^n ∈ {53, 59, 5³} from the output of the searches; they are not part of the proof.

`subfields.py 3 4` and `subfields.py 7 2` check that the proper subfields of k_{3⁴} and k_{7²} have class number 1 (1 s each; an alternative to Proposition 3.3).

### Step 2: upper bounds

| p^n | program | command | time | run again |
|---|---|---|---|---|
| 23, 29, 7², 3⁴ | Miller's inequality, in `step1/aggregate.py` and `step1/verify.py` | (step 1) | (step 1) | yes |
| 31, …, 47 | `step2/friedman/bound.py` | `python3 bound.py 31 ../../step1/data/k31/span_primes.txt 1` | 0.5–2 min | yes |
| 53, 59 | `step2/friedman/bound.py` | `python3 bound.py 53 1e6 156567/2500000,398679/100000,-2373/2500` | 70 s | yes |
| 5³ | `step2/friedman_k125/bound.py` | `python3 bound.py 125 1e7 PSI12` (the coefficients of ψ₁₂ in the note) | 3 min | yes |

The outputs quoted in Table 4 of the note are in `step2/friedman/out/`.

### Step 3: excluding prime numbers

| p^n | ℓ | program | time | run again |
|---|---|---|---|---|
| 31, …, 47 | all | `python3 lu1.py 31 445.158` etc.; outputs in `step3/out/lu1_k*.txt` | under 30 s | yes |
| 53 | ℓ ≡ 1 mod 53, ℓ < 10¹¹ | `./luf 53 LO HI` over 10 intervals in GitHub Actions; summaries in `step3/out/k53_luf/` | long | ℓ < 10⁸ (1 min) |
| 53 | f ≥ 2 | `python3 lu_small_f.py 1e11` | 2 min | yes |
| 59 | ℓ ≡ 1 mod 59, ℓ < 8.1·10¹⁰ | `./luf 59 LO HI` over 80 intervals in GitHub Actions (run 49458751963); summary in `step3/out/k59_luf/summary.txt` | long | ℓ < 10⁸ (1 min) |
| 59 | f ≥ 2 | `python3 lu_small_f59.py 7.6823019622e10` | 2 min | yes |
| 5³ | ℓ ≡ 1 mod 125, ℓ < 10¹⁰ | `./luf3 LO HI`; outputs in `step3/out/k125_luf/` | long | ℓ < 10⁸ (8 s) |
| 5³ | f ≥ 2 | `python3 fge2_check.py` (PARI/GP) | 1 s | yes |

## Checksums

The SHA-256 checksums of the certificates for p^n ∈ {53, 59, 5³} (Remark 4.13 of the note) are

```
83daf04c443412375f9822c04f689ecd30351e389daf142b41827b5f625c6045  step1/data/k53/cert.txt
509a5e1efe6295e7125cee956435fdffdeba48218490bbd2bd83f9ca7dfe8c32  step1/data/k59/cert.txt
7c55f2cd0ce485fb6414e9b582e5d976fd806c4b5a4812224d029a07e4fbc7fb  step1/data/k125/cert.txt
```

`SHA256SUMS` lists every file of this repository.

## Large files and long computations

The large data files are in the release `data-2026-12` of this repository (https://github.com/uekijun46/class-number-one/releases/tag/data-2026-12), with their SHA-256 in `SHA256SUMS_data.txt` there.

- `k29_range_files.tar` and `k3_4_range_files.tar` (about 180 MB and 490 MB): the range files of p^n ∈ {29, 3⁴}, as gzip files `rows_A_B.txt.gz`. The SHA-256 of each decompressed file is in `step1/data/k29/rows_*.sha256` and `step1/data/k3_4/rows_*.sha256`; this was checked for all 162 files when the release was made.
- `k53-data.tar.gz`, `k59-data.tar.gz` and `k125-data.tar.gz`: the residues, the integers Nm(det C_i) and the logs of the long runs (step (c) for p^n ∈ {53, 59, 5³}, `luf`, `luf3`; folders `k53cert/`, `k59cert/`, `k125cert/` and `k125data/`), together with the search output from which the certificates were made. They are the branches of the same names of the working repository https://github.com/uekijun46/Weber_class_number; `source_commits.txt` in the release gives the commits.
- The folder `records/` contains the results of the long runs of step 1 (c) (the integers Nm(det C_i), the gcd checks, and the job logs), so that they can be read without unpacking the release.

## Layout

```
README.md        this file
LICENSE          MIT License
CITATION.cff     how to cite
SHA256SUMS       checksums of all files
paper/           the note (PDF)
step1/           verifiers (verify.py, aggregate.py, subfields.py, span.py, span_fast*.py, det_np*.py, ...)
step1/data/      certificates: k23, k29, k7_2, k3_4, k31, k37, k41, k43, k47, k53, k59, k125
step1/export/    programs that made certificates from search output (not part of the proof)
step2/           bounds by Friedman's identity (friedman/ for p^n <= 59, friedman_k125/ for 5^3), and outputs
step3/           the criterion with cyclotomic units (lu1.py, luf.c, luf3.c, ...), and outputs
checks/          the outputs of the runs of December 26, 2026 listed above
records/         the records of the earlier long runs (step 1 (c) for 53, 59, 5³)
.github/         the workflow that made the release data-2026-12 from the working repository
```

## Changes from the working repository

The computations were carried out in the working repository https://github.com/uekijun46/Weber_class_number, which also contains other notes and the records of the work.
The programs here are copies of those in the working branches of that repository (`relations/`, `k53pipe/`, `k125v/`, `kernel2/`, `k125/kernel2/`, `first_layers/`, `k53/`, `k59/`, `k125/`, `audit/k125b/`), placed in flat folders.
The only change is the import path in `step3/lu_small_f59.py`.

## License

MIT License (see `LICENSE`). It covers the programs, the certificates and the other data files of this repository.
