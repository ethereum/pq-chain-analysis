# every Morpho market each owner-keys wallet ever supplied to (events only name candidates)
import sys,json,os,time;sys.path.insert(0,'.')
from ext import es
MO='0xbbbbbbbbbb9cc5e90e3b3af64bdaf62c37eeffcb';C=json.load(open('cnt.json'));O=json.load(open('cand.json')) if os.path.exists('cand.json') else {}
C.sort(key=lambda x:x[0])
for k,x in enumerate(C):
  a=x[2].lower()
  if a in O: continue
  w='0x'+a[2:].rjust(64,'0')
  for i in range(12):
    r=es(1,module='logs',action='getLogs',address=MO,topic3=w,fromBlock=18000000,toBlock=x[3],page=1,offset=1000)
    if isinstance(r,list) or (r and 'No rec' in str(r)): break
    time.sleep(2)
  else: print('FAIL',a,str(r)[:80],flush=True);continue
  O[a]=sorted({z['topics'][1] for z in r}) if isinstance(r,list) else []
  if isinstance(r,list) and len(r)>=1000: print('CAP',a,flush=True)
  if k%25==0: json.dump(O,open('cand.json','w'));print(len(O),sum(bool(v) for v in O.values()),flush=True)
json.dump(O,open('cand.json','w'));print('CDONE',len(O),sum(bool(v) for v in O.values()))
