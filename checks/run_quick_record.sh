#!/bin/bash
# quick checks run from a fresh copy of the package
set -u
P=$(cd "$(dirname "$0")/.." && pwd); O=$P/checks   # the record was made from a separate copy of these files
cd $P/step1
t() { local name=$1; shift; local s=$(date +%s); echo "\$ $*" > $O/$name.txt; "$@" >> $O/$name.txt 2>&1; echo "exit $? time $(( $(date +%s)-s ))s" >> $O/$name.txt; }
t s1_k31 python3 span.py data/k31/span_cert.txt --rows 1000,1000000 --core 60
for k in 37 41 43 47; do t s1_k$k python3 span.py data/k$k/span_cert.txt; done
cd $P/step2/friedman
for k in 31 37 41 43 47; do t s2_k$k python3 bound.py $k ../../step1/data/k$k/span_primes.txt 1; done
cd $P/step3
t s3_k31 python3 lu1.py 31 445.158
t s3_k37 python3 lu1.py 37 10731.548
t s3_k41 python3 lu1.py 41 67081.618
t s3_k43 python3 lu1.py 43 67100.600
t s3_k47 python3 lu1.py 47 146459.914
echo ALLDONE > $O/done.txt
