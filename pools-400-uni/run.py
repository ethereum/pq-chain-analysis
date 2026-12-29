import json,re,subprocess,sys,time,urllib.request
from eth_abi import encode
from eth_utils import keccak
A='http://127.0.0.1:9046';K='0xaa0afc85bc509270345bb579e6b3f4dffe4d8777';S='0x9999999999999999999999999999999999999999'
UNI='0x1f9840a85d5af5bf1d1762f925bdaddc4201f984';D='0xd1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1d1'
def rpc(m,p=[]):
    j=json.load(urllib.request.urlopen(urllib.request.Request(A,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=180))
    if 'error' in j: raise RuntimeError(str(j['error'].get('message'))[:100]+' '+str(j['error'].get('data'))[:80])
    return j['result']
P={'0x08bb550158c8edae63090ab513a2d047712ade11':('0x9cf14dd5b4347c55da5b1d2f2393cf54cc457ebe','0x900355f98018f908d284673b13da506c5bd5d206'),
'0x09b53da099ef755556f06f347d28c32b978bf0fd':('0x9cf14dd5b4347c55da5b1d2f2393cf54cc457ebe','0x0769e5e0b20aae24f8c75498822406823d31eafd'),
'0x4b4ff9158414126ac58b29749c5a0464c278d5a9':('0x9cf14dd5b4347c55da5b1d2f2393cf54cc457ebe','0xb4e22b89bf32c52eac44fc00f8968effa822bf95'),
'0x68a3fe90d35c1207e6592b87aea4ae3a842c2f00':('0x1f85258d5e7d64559452831ac848562bc18672ce','0x41ae141e2ba61cd4f02860805c3b9c4e63beb25f'),
'0x807403430a52a8c98f54ef49c0e2be07cee19f37':('0x1f85258d5e7d64559452831ac848562bc18672ce','0x508febba3114b3e65157b25bcc4118d9f0348b88'),
'0x8a58727eb7391beebadaaca4afe282618089fc49':('0x1f85258d5e7d64559452831ac848562bc18672ce','0xd7c68570bbba3a7ec2a48efa9902b9230c1809be'),
'0xd7f55edf728811fb6e2e77602c9ab85a3fae4929':('0x1f85258d5e7d64559452831ac848562bc18672ce','0x8a0a646e1d5a9fb6bb5ad8f3a9597c25277c083e'),
'0x9cb8b6a087705a3748a2640defb7af9350a8cdb6':('0x2cb32157bb66215ab04816c15a8ed58d22599561','0x089dbbac9cfc5e77b7328e90f4fcf45b4880752b'),
'0xdb5586e34018da0b5eff1aae466e2311ecd43283':('0x1f85258d5e7d64559452831ac848562bc18672ce','0x3f631bb3f665902a1168f26439774aaf51ffaa99'),
'0xe7eaee5bec5950ac9af55a35bc249c82065d0b09':('0x6d16749cefb3892a101631279a8fe7369a281d0e','0x01358cf1c74d8614f6ab6e2b2121921a78289dec')}
IM={'4a4c4221':'0x4a4c42213abf1fc9571941f3077799e87cab15d8','dce52f44':'0xdce52f4426a8610282123df6cb89e05b7f7852b6','60245b1f':'0x60245b1f107517411ba269c373daf480de789906'}
e=lambda t,v:encode(t,v).hex()
def calls(inv,i=0):
    return {'token payout 2d923501':'2d923501'+e(['address','address[]'],[UNI,[inv]]),'confirm token c0d9e7fb':'c0d9e7fb'+e(['address','bytes','bytes'],[UNI,b'',b'']) if 0 else 'c0d9e7fb'+UNI[2:].zfill(64)+'0'*192,
    'currency claim fffe58a2':'fffe58a2'+e(['address[]'],[[inv]]),'open refund ac5eda28':'ac5eda28','fail()':'a9cc4718','fee 12d7e533':'12d7e533'+'0'*64,
    'initialize ca0ae9d4':'ca0ae9d4'+e(['address','uint256','uint256','uint256','uint256','uint256','address[]','bool','uint256'],[UNI,0,0,10**8,10**12,10**12,[S],False,0]),
    'whitelist def86cbb':'def86cbb'+e(['address[]','address[]'],[[S],[]]),'settings d3c4c4d0':'d3c4c4d0'+e(['uint256','uint256','uint256','address[]'],[10**8,10**12,10**12,[]]),'switch 646129e5':'646129e5'+'0'*64,
    'deposit 20e8c565':'20e8c565'+e(['address','address','uint256','uint256'],[UNI,S,10**18,0]),'tokenFallback c0ee0b8a':'c0ee0b8a'+e(['address','uint256','bytes'],[S,1,b'']),
    '83f6d2bf':'83f6d2bf'+e(['address','address','uint256','uint256','bytes'],[UNI,'0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',1,1,b'']),'withdrawAll()':'853828b6','plain ETH':''}
def bal(a): return int(rpc('eth_call',[{'to':UNI,'data':'0x70a08231'+a[2:].zfill(64)},'latest']),16)/1e18
def send(f,to,d,v=0):
    rpc('anvil_impersonateAccount',[f]);rpc('anvil_setBalance',[f,hex(10**20)])
    try: h=rpc('eth_sendTransaction',[{'from':f,'to':to,'data':'0x'+d,'gas':hex(4000000),'value':hex(v)}])
    except RuntimeError as x: return 'refused'
    r=None
    while not r: r=rpc('eth_getTransactionReceipt',[h])
    return 'ok' if r['status']=='0x1' else 'reverts'
def st(a): return int(rpc('eth_getStorageAt',[a,'0x0','latest']),16)>>16&0xff
def patched(a):
    """signed 1fb75dbf: replace the key by a test key in the pool code, sign the digest the code recovers"""
    return
if __name__=='__main__':
    out={}
    for a,(adm,inv) in P.items():
        s0=rpc('evm_snapshot');print('##',a,'state',st(a),'UNI',bal(a),flush=True);out[a]={}
        for path in (['now'] if st(a) else ['now','after admin fail()']):
            if path!='now': print('  admin fail():',send(adm,a,'a9cc4718'),'-> state',st(a))
            s1=rpc('evm_snapshot')
            for n,d in calls(inv).items():
                row=[]
                for w,f in(('admin',adm),('key',K),('investor',inv),('stranger',S)):
                    r=send(f,a,d,10**15 if not d else 0);b=bal(a);row.append(f'{w} {r}'+(f' state->{st(a)}' if r=='ok' else '')+(f' UNI {b}' if b!=400 else ''))
                    rpc('evm_revert',[s1]);s1=rpc('evm_snapshot')
                print('  ',path,'|',n,'|',' ; '.join(row),flush=True)
        rpc('evm_revert',[s0])
