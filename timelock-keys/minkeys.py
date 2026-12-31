exec(open('/tmp/w14/yr.py').read().split("R='0xb3bd")[0])
import json,itertools,re,subprocess
src=open('/tmp/w14/tl/roles.py').read();a_=src.index("P=json.load");b_=src.index("out=json.load")
import sys;sys.path.insert(0,'/tmp/w14/fl')
from eth_utils import keccak
from eth_abi import decode
S=lambda s:'0x'+keccak(text=s).hex()[:8]
exec(src[a_:b_])
R_=json.load(open('/tmp/w14/tl/roles.json'));T=json.load(open('/tmp/w14/tl/T.json'));rows={r[1].split('/')[1][:-3]:r for r in json.load(open('/tmp/w14/tl_rows.json'))}
def sets(w,d=0):
    """minimal key sets that can act as w (list of frozensets), None when it isn't keys"""
    p=who(w)
    if p['kind']=='key': return [frozenset([w])] if p['code'] in(0,23) and int(w,16)>10 else []
    if p['kind']=='safe' and d<3:
        os_=[]
        for o in p['owners']:
            s=sets(o,d+1)
            if s: os_.append(min(s,key=len))
        os_.sort(key=len);
        if len(os_)<p['thr']: return []
        if len(os_)>12: return [frozenset().union(*os_[:p['thr']])]
        return [frozenset().union(*c) for c in itertools.combinations(os_,p['thr'])]
    if p.get('owner') and p['kind']=='contract' and p['owner']!=w and int(p['owner'],16): return []
    return []
def route(t):
    r=R_[t]
    if r['kind']=='comp': x=sets(r['admin']) if r.get('admin') else [];return (min(map(len,x)) if x else None),[r.get('admin')]
    ro=r['roles'];best=None;via=None
    P1=[w for k in('proposer',) for w in ro.get(k,[]) if w!=t and w!='ANYONE' and int(w,16)]
    A1=[w for k in('admin','tladmin') for w in ro.get(k,[]) if w!=t and int(w,16)>10]
    E1=[w for w in ro.get('executor',[]) if w!=t]
    for p in P1+A1:
        for ps in sets(p)[:300]:
            opts=[(0,'open')] if 'ANYONE' in E1 else []
            if p in A1: opts.append((0,'admin grants'))
            for e in E1:
                if e=='ANYONE' or not int(e,16): continue
                for es in sets(e)[:300]: opts.append((len(es-ps),e[:10]))
            if opts:
                n=len(ps)+min(o[0] for o in opts)
                if best is None or n<best: best=n;via=[p[:10],min(opts)[1]]
    return best,via
if __name__=='__main__':
    O={}
    for t in R_:
        n,v=route(t);O[t]=[n,R_[t]['delay'],v];byp=(R_[t].get('roles')or{}).get('bypasser')
        ca=[c[:10]+':'+str(who(c).get('thr',who(c)['kind'])) for c in (R_[t].get('roles')or{}).get('canceller',[]) if c not in (R_[t].get('roles')or{}).get('proposer',[])]
        print(t[:10],'keys',n,'wait',R_[t]['delay'],v,'other cancellers',ca,'BYPASS' if byp else '',[c[:40] for c in T[t]['cards'][:3]])
    json.dump(O,open('/tmp/w14/tl/min.json','w'));print('MDONE',len(O))
