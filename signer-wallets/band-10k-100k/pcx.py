"""Forged-signature runs for any contract: ecrecover is replaced by one that recovers normally, then reads a test
key's address as the real signer's (what a forged signature gives). Nothing in the contract under test changes."""
import sys
args_=sys.argv[1:];sys.argv=['x','']
exec(open('/home/user/workspace/repo/.amp/in/orb-backup/trust/w4.py').read().split("if __name__")[0])
P1='0x'+'0'*39+'1';ZR='0x'+'0'*40
def alias(m):
    pre='3660051460%02x57'%9+'600d56'   # 5 bytes of input: answer 42, which shows this node applies the override
    pre='36600514600957600f565b602a5f5260205ff35b'
    b=bytes.fromhex(pre);j=b.index(0x5b);k=b.rindex(0x5b);pre=pre.replace('600957','60%02x57'%j).replace('600f56','60%02x56'%k)
    c=pre+'365f5f3760205f365f61dead5afa503d60ZZ575f5ff35b5f51'
    i=bytes.fromhex(c.replace('ZZ','00')).rindex(0x5b);c=c.replace('ZZ','%02x'%i)
    for a,b in m.items(): c+='8073'+a[2:]+'1473'+'%040x'%(int(a,16)^int(b,16))+'0218'
    er=bytes.fromhex(sel('Error(string)'))+encode(['string'],['NOMOVE']);q=bytes.fromhex('60205f60055f60015afa503d60ZZ57'.replace('ZZ','%02x'%(15+10)))
    q+=bytes.fromhex('60%02x60%02x5f3960%02x5ffd'%(len(er),15+12,len(er)))+b'\x5b\x00'+er
    return {QM:{'code':'0x'+q.hex()},P1:{'movePrecompileToAddress':'0x'+'0'*36+'dead','code':'0x'+c+'5f5260205ff3'}}
QM='0x'+'0'*34+'0a77ae'
_ec=ec
def ecp(to,ov):
    import time
    b0=int(time.time()*10)%10**8
    for i in range(400):
        z=_ec(to,'0x'+'%08x'%(b0+i+1),ov,'0x'+'%040x'%(0x1000+(b0+i)*7919))
        if 'NOMOVE' not in z:return z
        if i>4:time.sleep(3)
    raise SystemExit('no node applies the override')
_s=open(cards.__file__).read() if 'cards' in globals() else open('/home/user/workspace/repo/.amp/in/orb-backup/trust/cards.py').read()
_s=_s[_s.index('def seq('):_s.index('def ec(')].replace("for i,(to,b) in enumerate","for i,(to,b,*vv) in enumerate").replace("b'\\x5f\\x5f\\x73'","b'\\x5f'+(b'\\x7f'+vv[0].to_bytes(32,'big') if vv else b'\\x5f')+b'\\x73'").replace("for _,b in calls","for _,b,*_v in calls").replace("out=b'';off=off0","out=b'\\x36\\x60\\x05\\x57\\x00\\x5b';off=off0")
exec(_s)   # calls may carry a value; a plain payment to the caller is accepted
T=[0xF0E1+i for i in range(8)]
def runp(name,w,t,caller,mk,real,n,amt,to=None,extra=None,b0=None):
    """mk(keys)->[(to,calldata)] sent by caller"""
    R_=to or (Y if t is None else X)
    fin=lambda a:(M,cd('getEthBalance(address)',['address'],[a])) if t is None else (t,cd('balanceOf(address)',['address'],[a]))
    R={'w':w,'t':t,'amt':amt,'n':n,'b0':bal(t,R_) if b0 is None else b0,'X':caller,'held':bal(t,w)}
    ks=T[:n];al={addr(k):r for k,r in zip(ks,real)}
    for nm,kk,m in (('take',ks,al),('short',ks[:n-1],al),('real',ks,{}),('dup',ks[:n-1]+[ks[n-2]],al)):
        if nm=='dup' and n<2: continue
        try:calls=mk(kk)
        except IndexError:R['r_'+nm]='-';continue
        ex=dict(extra or {});ov={caller:{**ex.pop(caller,{}),'code':seq([(QM,b'')]+calls,fin(R_))},**alias(m),**ex};R[nm]=ov;R['r_'+nm]=ecp(caller,ov)
    z=R['r_take'];ok=z[:3]!='ERR' and int(z,16)-R['b0']==amt;R['ok']=ok
    print(name,w[:10],'amount',amt,'of',R['held'],'TAKEN' if ok else z[:200],'| short:',R['r_short'][:80],'| twice:',R.get('r_dup','-')[:80],'| not listed:',R['r_real'][:80],flush=True);return R
a_=lambda x:bytes.fromhex(x[2:]);gA=lambda a,s,*x:'0x'+get(a,s,*x)[-40:]
TS=int(rpc('eth_getBlockByNumber',[hex(B),False])['timestamp'],16)
O_=json.load(open('/tmp/w9/b107.json'));full={o['a'][2:10]:o['a'] for o in O_};V=json.load(open('/tmp/w9/gapv.json'))
DAI='0x6b175474e89094c44da98b954eedeac495271d0f';WBTC='0x2260fac5e5542a773aa44fbcfedf7c193bc2c599';WETH='0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
TK={'USDC':U,'USDT':UT,'ETH':None,'WETH':WETH,'DAI':DAI,'WBTC':WBTC,'LINK':'0x514910771af9ca656af840dff83e8264ecf986ca'}
top=lambda a:TK[max(V[a],key=V[a].get)]
# second form, for code whose digest isn't known: a marked signature passes as the signer's, whatever digest the contract asks for
RB=int('11'*31+'00',16);mark=lambda i:W(RB+i+1)+W(1)+b'\x1b';vrs=lambda s:(s[64],s[:32],s[32:64])
def aliasr(real):
    pre='36600514600957600f565b602a5f5260205ff35b';b=bytes.fromhex(pre);j=b.index(0x5b);k=b.rindex(0x5b);pre=pre.replace('600957','60%02x57'%j).replace('600f56','60%02x56'%k)
    c=pre+'5f'
    for i,a in enumerate(real):c+='6040357f'+(W(RB+i+1)).hex()+'1473'+a[2:]+'0218'
    c+='801561ZZZZ575f5260205ff3';d=len(bytes.fromhex(c.replace('ZZZZ','0000')));c=c.replace('ZZZZ','%04x'%d)+'5b50365f5f3760205f365f61dead5afa503d5ff3'
    o=alias({});o[P1]['code']='0x'+c;return o
def runr(name,w,t,caller,mk,real,n,amt,to=None,extra=None,b0=None):
    """mk(list of 65-byte signatures)->calls"""
    R_=to or (Y if t is None else X)
    fin=lambda a:(M,cd('getEthBalance(address)',['address'],[a])) if t is None else (t,cd('balanceOf(address)',['address'],[a]))
    R={'w':w,'t':t,'amt':amt,'n':n,'b0':bal(t,R_) if b0 is None else b0,'X':caller,'held':bal(t,w)}
    S=[mark(i) for i in range(n)];other=[mark(20+i) for i in range(n)]
    for nm,ss,m in (('take',S,real),('short',S[:n-1],real),('real',S,[]),('dup',S[:n-1]+[S[n-2]],real)):
        if nm=='dup' and n<2: continue
        try:calls=mk(ss)
        except IndexError:R['r_'+nm]='-';continue
        ex=dict(extra or {});ov={caller:{**ex.pop(caller,{}),'code':seq([(QM,b'')]+calls,fin(R_))},**aliasr(m[:n]),**ex};R[nm]=ov;R['r_'+nm]=ecp(caller,ov)
    z=R['r_take'];ok=z[:3]!='ERR' and int(z,16)-R['b0']==amt;R['ok']=ok
    print(name,w[:10],'amount',amt,'of',R['held'],'TAKEN' if ok else z[:200],'| short:',R['r_short'][:80],'| twice:',R.get('r_dup','-')[:80],'| not listed:',R['r_real'][:80],flush=True);return R
