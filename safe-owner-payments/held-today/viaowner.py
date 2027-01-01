# the share when money an owner took out, outsiders' part included, keeps that part if the owner pays it in again (census 8271534419, point 2)
import sys;sys.path[:0]=['/home/user/workspace/repo/.amp/in/orb-backup/trust/pay','/tmp/w14/pay','/tmp/w14/apos']
import rheld as Q,held as H
o=H.replay
def one(x,B=26738500):
    n=[k for k in Q.CS if x in k and '-owner-ecdsa' in k][0];G={}
    def rp(a,d,t,m,B=26738500,upto=None): G.update(a=a,d=d,t=set(t));return o(a,d,t,m,B,upto)
    H.replay=rp;r=Q.run(n);H.replay=o;sv=dict(H.SH);k0=[r[m]['sh'] for m in('prop','lifo','own')]
    for k in G['d']:
        for z in G['d'][k]:
            if z['from'] in G['t'] and z['to']==G['a']: H.SH.setdefault((z['from'],z['hash']),1.0)
    out=[o(G['a'],G['d'],G['t'],m,B).mix() for m in('prop','lifo','own')];H.SH.clear();H.SH.update(sv);return n,Q.CS[n]['w'],k0,out
if __name__=='__main__':
    import json
    L=sys.argv[1:] or [n for n,c in json.load(open('/tmp/w14/pay/fin3.json')).items() if c['w'] in('mixed','operator') and '-owner-ecdsa' in n]
    f=lambda s:[None if q is None else round(q*100,1) for q in s]
    for x in L:
        try: n,w,a,b=one(x)
        except Exception as e: print(x,'ERR',e,flush=True);continue
        print(n[:30],w,f(a),'-> via owner',f(b),'DIFF' if a[0] is not None and b[0] is not None and (abs(a[0]-b[0])>.02 or abs((a[1] or 0)-(b[1] or 0))>.02) else '',flush=True)
    print('END')
