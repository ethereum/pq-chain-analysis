"""Runs for cards: real signatures of test keys, plain code/storage overrides only (any archive node can repeat them).
The digest each contract asks for is read by letting a stand-in ecrecover revert with it."""
import sys;_i=sys.argv[1:];sys.argv=['cr','lib']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/y7.py').read())
def probe_mock(known):
    o=aliasr(known);c=o[P1]['code'];i=c.rindex('5b50365f5f37');o[P1]['code']=c[:i]+'5b505f355f5260205ffd';return o   # an unknown mark: revert with the digest
def raw(to,ov,val=0,fr=None):
    import random
    for i in range(400):
        n=random.getrandbits(31);j=post({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':to,'data':'0x%08x'%n,'from':fr or ZR,**({'value':hex(val)} if val else {})},hex(B),ov]});s=json.dumps(j)
        if 'NOMOVE' not in s:return j
        if i>4:time.sleep(3)
import time
TR='0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'  # holds ETH; sends the attack's few wei
def solve(caller,mk,n,extra,known,fin,val=0):
    D=[]
    for i in range(n):
        ov={caller:{'code':seq([(QM,b'')]+mk([mark(j) for j in range(n)]),fin)},**probe_mock(known[:i]+['0x'+'0'*39+'9']*0),**{k:dict(v) for k,v in extra.items()}}
        j=raw(caller,ov,val,TR if val else None);e=j.get('error',{});d=e.get('data') or ''
        if len(d)!=66:raise Exception('no digest %d: %s'%(i,json.dumps(j)[:200]))
        D.append(bytes.fromhex(d[2:]))
    return D
def crun(name,x,t,caller,mk,ks,sd,to=None,want=None,quorum=False,val=0,dg=None):
    """mk(sigs)->calls; ks test keys; sd(addresses)->overrides that name them as the signers"""
    w=full[x];R_=to or (Y if t is None else X);fin=(M,c('getEthBalance(address)',R_)) if t is None else (t,c('balanceOf(address)',R_));A=[addr(k) for k in ks];ex=sd(A);n=len(ks)
    if dg:D=dg
    elif quorum:
        ov={caller:{'code':seq([(QM,b'')]+mk([mark(j) for j in range(n)]),fin)},**probe_mock([]),**ex};j=raw(caller,ov,val,TR if val else None);d=j.get('error',{}).get('data') or ''
        if len(d)!=66:raise Exception('no digest '+json.dumps(j)[:200])
        D=[bytes.fromhex(d[2:])]*n
    else:D=solve(caller,mk,n,ex,A,fin,val)
    S=[sign(k,h) for k,h in zip(ks,D)];R={'w':w,'t':t,'X':caller,'held':bal(t,w),'n':n,'val':val,'b0':bal(t,R_)}
    bad=sign(0xBAD,D[0]);V_=[('take',S,ex),('real',S,{}),('short',S[:-1]+[bad],ex)]
    if quorum and n>1:V_+=[('dup',S[:-1]+[S[-2]],ex)]
    for nm,s,e in V_:
        ov={caller:{'code':seq(mk(s),fin)},**e}
        try:z=rpc('eth_call',[{'to':caller,'data':'0x00000000',**({'value':hex(val),'from':TR} if val else {})},hex(B),ov])
        except RuntimeError as er:z='ERR '+str(er)
        R[nm]=ov;R['r_'+nm]=z
    R['amt']=int(R['r_take'],16)-R['b0'] if R['r_take'][:3]!='ERR' else 0
    print(name,w[:10],'got',R['amt'],'of',R['held'],'|',*[k+': '+(str(int(R['r_'+k],16)) if R['r_'+k][:3]!='ERR' else R['r_'+k])[:70] for k in('take','real','short','dup') if 'r_'+k in R],flush=True)
    yaml.safe_dump({w:R},open(f'/tmp/w9/cr-{x}.yaml','w'));return R
SL=lambda x,s,pre='0'*24:(lambda A:{full[x]:{'stateDiff':{'0x'+W(s).hex():'0x'+pre+A[0][2:]}}})
MP=lambda x,s,val=one:(lambda A:{full[x]:{'stateDiff':{mp(a,s):val for a in A}}})
KEY=[0xA77AC1,0xA77AC2,0xA77AC3]
KEY.sort(key=addr)
