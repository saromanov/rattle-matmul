"""Validate all outputs before timing. One multiplication per fresh process."""
import csv
import os
import random
import statistics
import subprocess
from pathlib import Path
from build import variants
import sys
from loops import cases

output = "timings.csv"
if "--loops" in sys.argv:
    variants = [*variants, *cases]
    output = "loops.csv"

os.chdir(Path(__file__).resolve().parent)
cpu = min(os.sched_getaffinity(0))
os.sched_setaffinity(0,{cpu})
print('CPU',cpu,flush=True)
n = 256
seed = 42
values = []
for _ in range(2*n*n):
    seed = (seed*1103515245 + 12345) % 2147483648
    values.append((seed >> 16) % 256)
a = [values[i:i+n] for i in range(0,n*n,n)]
bt = list(zip(*(values[i:i+n] for i in range(n*n,2*n*n,n))))
# Independent dot products, unbounded Python integers, i,j,k order.
ref = [sum(map(int.__mul__,row,col)) for row in a for col in bt]
tests = {'random':ref,'max':[n*255*255]*(n*n)}
for case,expected in tests.items():
    for name in variants:
        out = subprocess.check_output(['bin/'+name+'/mm',case,'full'])
        if list(map(int,out.splitlines()[1:])) != expected:
            raise ValueError((name,case))
    print(case,'all elements match',sum(expected),flush=True)
rng = random.Random(42)
samples = {v:[] for v in variants}
with open(output,'w') as f:
    writer = csv.writer(f,lineterminator='\n')
    writer.writerow(['round','variant','ns'])
    for i in range(-4,32):
        for name in rng.sample(list(variants),len(variants)):
            ns,checksum=map(int,subprocess.check_output(['bin/'+name+'/mm','random','sum']).split())
            if checksum != sum(ref):
                raise ValueError(name)
            if i>0:
                samples[name].append(ns/1e6)
                writer.writerow([i,name,ns])
for name,t in samples.items():
    print(name, 'Q1 median Q3 (ms)', *[round(x,4) for x in statistics.quantiles(t)])
