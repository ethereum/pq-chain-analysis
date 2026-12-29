import sys
sys.argv=['x','']+sys.argv[1:]
from w21 import *
import w21
OUT={}
def go(f,w,*r):
    print('--',w,hold(w))
    try:
        x=f(w,*r);OUT[w]=x;return int(x['r_take'],16)-x['b0']==x['amt'] if x['r_take'][:3]!='ERR' else False
    except Exception as e:print('FAIL',w,type(e).__name__,str(e)[:160],flush=True);return False
for w,t in (('0xb7edb5d79c1cde621f0ad0bdd01cfe85e017d60f',UT),('0x2b9f31f8d148621e601bfc840f2a65d991889709',U),('0xfac18537eb3edaba15e81ce545fccd5138a02c15',UT),('0x6ee9c26111e37544e7c0b4ebe220a2eb0c9802dc',U),('0xf2c5001639628e63c866815e55ab5cb24bb3cae4',U)):
    for k in('chain','n','old'):
        print(k)
        if go(ownbit,w,t,k):break
for w,t in (('0xd19d8ee0a736bf643f53e3dc5489ac94e947a482',None),('0x749141f0f58ff5bbdf7cd8baaa2fb2b7a4d38108',None),('0xd5a21a6a5fa059d54e620fc29f3364ed2e0ffa3e',UT),('0x4aa4568e34f97b5cbec9fc8c67dab8b5934959b4',UT)):go(nxv,w,t)
yaml.safe_dump(OUT,open('/tmp/w9/w3a.yaml','w'))
