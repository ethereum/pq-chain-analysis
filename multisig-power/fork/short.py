# the first missing key, for the multisigs whose run had no such line
from run import *
import sys
f=Fork(BLK,8663 if len(sys.argv)<2 else 8667)
import sys
for row in (' '.join(sys.argv[1:]) or '892bb7ee a4e99d8d 24686038 42f38ec5 ca302172 f92f14a0 60589964 52acc443 3b0aaf6e 8baccca3 97a90ec9 cdd57d11 8d358b8a 33333333 b3696a81 d1e66263 242dae44 26b2ec4e cca54b09 08ae0946').split():
    m={'8d358b8a':'0x8d358b8ae881f8ea92c3d07783abca21727c6309','33333333':'0x33333333bd7045f1a601a1e289d7ab21036fb5ef'}.get(row) or full(row)
    if m not in I: t,o=int(f.sc(m,'getThreshold()'),16),OW(f,m); I[m]=(t,o); KD.update({x:'eoa' for x in o})
    r=Run(f)
    try:
        a=r.ms(m,ATT,'0x',short=True); b=r.ms(m,ATT,'0x'); print(row,I[m][0],'of',len(I[m][1]),'short:','WORKED' if a['ok'] else why(a),'| full:',b['ok'] or why(b),flush=True)
    except BaseException as e: print(row,'ERROR',str(e)[:200],flush=True)
print('END'); f.close()
