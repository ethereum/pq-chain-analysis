import sys;sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/t6053b')
from graph import *
G=json.load(open('/tmp/w9/gapf.json'));L=[a for a in G['F'] if a not in G['tgt']];S={}
for i in range(0,len(L),800):
    for a,c in getcodes(L[i:i+800]).items():
        if len(c)<300:S[a]=c.hex()
json.dump(S,open('/tmp/w9/small.json','w'));print(len(S))
