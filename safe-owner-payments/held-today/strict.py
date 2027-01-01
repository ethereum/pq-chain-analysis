# lower bound: no Safe that isn't an owner counts, by funding, by name, or as a same-owner Safe
import sys,json;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/trust/pay','/tmp/w14/pay','/tmp/w14/apos']
import rheld as Q,held as H
F3=json.load(open('fin3.json'));f=lambda s:[None if x is None else round(x*100,1) for x in s];o=H.replay;U=set();N=json.load(open('c_nonce.json'))
def rp(a,d,t,m,B=26738500,upto=None):
    own=set(Q.OW.get(a,[]))|set(Q.FM.get(a,{}));s={p for p in t if p not in own and p!=a and (H.CODE.get(p)==100 or N.get(p,[0])[0] in(170,171))};U.update(s);return o(a,d,t-s,m,B,upto)
H.replay=rp
for n,c in F3.items():
    if c['w'] not in('mixed','operator'): continue
    U.clear();r=Q.run(n)
    if U: print(n[:30],c['w'],c['st'][:4],f(c['s']),'->',f([r[m]['sh'] for m in('prop','lifo','own')]),[p[:10] for p in U],flush=True)
print('END')
