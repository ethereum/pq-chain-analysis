import json,os,re,sys,urllib.request
import pyrevm; from eth_abi import encode,decode; from eth_utils import keccak
U=os.environ['ETH_RPC_URL']; X='0x'+'99'*20; NEW='0x'+'ab'*20; Z='0x'+'00'*20
def rpc(m,p):
    q=urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}); r=json.load(urllib.request.urlopen(q,timeout=60)); return r.get('result',r.get('error'))
S=lambda s:keccak(text=s)[:4]; ad=lambda a:encode(['address'],[a])
def run(o,g,data,name):
    b=o['b']; evm=pyrevm.EVM(fork_url=U,fork_block=hex(b)); t=int(rpc('eth_getBlockByNumber',[hex(b),False])['timestamp'],16)
    def env(d=0): evm.set_block_env(pyrevm.BlockEnv(number=b+d//12,timestamp=t+d,basefee=0,gas_limit=60000000))
    env(); cl=set()
    def call(fr,to,d,static=False):
        evm.set_balance(fr,10**19)
        c=rpc('eth_getCode',[fr,hex(b)])
        if c.startswith('0xef0100') and fr not in cl: evm.insert_account_info(fr,pyrevm.AccountInfo(nonce=int(rpc('eth_getTransactionCount',[fr,hex(b)]),16),balance=10**19)); cl.add(fr)
        try: return 'ok',bytes(evm.message_call(caller=fr,to=to,calldata=d,gas=5000000,is_static=static)).hex()
        except Exception as e: return 'REV',str(e)[-160:]
    G=['verifyingSigner()','signer()','owner()','backendSigner()','voucherSigner()','signingAuthority()','pendingSigner()','signer1()','verifier()']; H=['signers(address)','isSigner(address)','signerStatus(address)','isValidSigner(address)','allowedSigners(address)','isIssuerActive(address)','authorizedSigners(address)']
    def look(): return {x:call(X,o['a'],S(x),True)[1][-40:] for x in G}|{x:call(X,o['a'],S(x)+ad(NEW),True)[1][-64:] for x in H}|{'hasRole(OPERATOR_ROLE,address)':call(X,o['a'],S('hasRole(bytes32,address)')+bytes.fromhex('97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929')+ad(NEW),True)[1][-64:]}|{'0x040c6e14':call(X,o['a'],bytes.fromhex('040c6e14')+ad(NEW),True)[1][-64:]}
    A=look(); st=call(X,o['a'],data); w=o['owner']
    if o['oc']=='code171':
        ow=decode(['address[]'],bytes.fromhex(call(X,w,S('getOwners()'),True)[1]))[0]; th=int(call(X,w,S('getThreshold()'),True)[1],16); n=int(call(X,w,S('nonce()'),True)[1],16)
        T='(address,uint256,bytes,uint8,uint256,uint256,uint256,address,address,'; ty=['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address']; ar=[o['a'],0,data,0,0,0,0,Z,Z]
        h=call(X,w,S('getTransactionHash'+T+'uint256)')+encode(ty+['uint256'],ar+[n]),True)[1]; sg=b''
        for a in sorted(ow)[:th]: call(a,w,S('approveHash(bytes32)')+bytes.fromhex(h)); sg+=bytes(12)+bytes.fromhex(a[2:])+bytes(32)+b'\x01'
        gd=rpc('eth_getStorageAt',[w,'0x4a204f620c8c5ccdca3fd54d003badd85ba500436a431f0cbda4f558c93c34c8',hex(b)])[-6:]
        r=call(sorted(ow)[0],w,S('execTransaction'+T+'bytes)')+encode(ty+['bytes'],ar+[sg])); r=(r[0],r[1][-4:],f'safe {th}/{len(ow)} guard {gd}')
    else: r=call(w,o['a'],data)
    if 'propose' in name:
        for d in(3600,86400*2,86400*31):
            env(d); q=call(w,o['a'],S('applySigner()')); print('   apply after',d,q[0],q[1][:80])
            if q[0]=='ok':break
    if 'candide' in o['n']: q=call(NEW,o['a'],S('acceptOwnership()')); print('   new owner accepts',q[0])
    B=look(); ch={k:(A[k][-8:],B[k][-8:]) for k in A if A[k]!=B[k]}
    print(o['n'][:44],name,'stranger',st[0],'owner',r[0],r[2:] ,'changed',ch,flush=True)
if __name__=='__main__':
    for a,j in json.load(open('run.json')).items():
        if len(sys.argv)>1 and a[2:10] not in sys.argv[1:]: continue
        run({'a':a,'b':j['block'],'n':j['name'],'owner':j['owner'],'oc':j['oc']},j['setter'],bytes.fromhex(j['data'][2:]),j['setter'])
