# keys each run of run-cheapest.txt needed: the quorums of every verifier forged in the delivery that minted
import re
t=open('run-cheapest.txt').read()
for b in re.split(r'(?m)^(?=\[(?:PASS|FAIL))',t)[1:]:
    n=b.split('(')[0].replace('[PASS] test_','');full=b.split('one verifier short: refused')[1].split('  required: ')[1];print(n,'verifiers',full.count('DVN forged'),'keys',sum(map(int,re.findall(r'quorum: (\d+)',full))))
