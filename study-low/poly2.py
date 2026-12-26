exec(open('poly.py').read().split("print('false exit root with the unmodified")[0])
AG='0x046bb8bb98db4cecbb2929542686b74b516274b3'; V5='0x0459d576a6223feea177fb3df53c9c77bf84c459'; V6='0xc3c6dddac8829b233dc6536ec024775a57b0af2a'; SF='0x242dae44f5d8fb54b198d03a94da45b5a4413e21'
import re
c0=open('./findings/sp1verifier-0459d576-bn254-plonk-proof.md').read(); m=re.search(r'0x242dae44[0-9a-f]{32}',c0); SF=m.group(0) if m else SF; print('freeze Safe',SF)
def go(rt):
    b=list(a); b[4]=bytes.fromhex(rt)+a[4][4:]; s2=ok(s.raw(M,cd(F,*b),t['from'])); return str(s2)[-90:]
def rts(): return {r:s.v(AG,'pessimisticVKeyRoutes(bytes4)',bytes.fromhex(r)).hex()[24:64]+'|'+s.v(AG,'pessimisticVKeyRoutes(bytes4)',bytes.fromhex(r)).hex()[-1:] for r in('00000004','00000008','0000000e')}
try: print(rts())
except Exception as e: print('routes',e)
import copy
print('unmodified',[ (r,go(r)[-70:]) for r in('00000004','00000008','0000000e')])
MODE=sys.argv[1]
if MODE in('v5','frozen'): s.code(V5,'0000')
if MODE=='v6': s.code(V6,'0000')
if MODE in('frozen','v6'):
    for r in('00000004','00000008'): print('freeze',r,'Safe',ok(s.raw(AG,cd('freezePessimisticVKeyRoute(bytes4)',bytes.fromhex(r)),SF))[-60:])
    print('stranger freeze',ok(s.raw(AG,cd('freezePessimisticVKeyRoute(bytes4)',bytes.fromhex('0000000e')),ME))[-60:])
r=sys.argv[2]; print(MODE,'route',r,go(r))
