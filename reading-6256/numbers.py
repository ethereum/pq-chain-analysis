import json,urllib.request,yaml,itertools
from eth_abi import encode,decode
from eth_utils import keccak
def rpc(m,p):
    r=urllib.request.Request('http://127.0.0.1:8546/s4338',data=json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),headers={'content-type':'application/json'}); j=json.load(urllib.request.urlopen(r)); return j.get('result',j.get('error'))
B=hex(26438999); C='0x6ca573c3042f09c89b0ad93df532198f1be439e2'; BR='0x06b96bf0c3b455fb058713188d43e4e4f48759ba'; V='0x2f7d56e20e3e43714171a3776b77c87d2434a468'
def call(to,sig,ty=[],a=[],out=None,b=B):
    r=rpc('eth_call',[{'to':to,'data':'0x'+(keccak(text=sig)[:4]+encode(ty,a)).hex()},b]); 
    return decode(out,bytes.fromhex(r[2:])) if out and isinstance(r,str) and len(r)>2 else r
t=open('/home/user/workspace/r6256/triage/bridgecommittee-6ca573c3-signer-upgrade-only.md').read(); h=yaml.safe_load(t.split('\n---')[0])
print([ (c['id'],str(c.get('says'))[:80]) for c in h['checks']][:60])
import re
cr=json.load(urllib.request.urlopen(__import__('urllib.request',fromlist=['x']).Request('https://api.etherscan.io/v2/api?chainid=1&module=contract&action=getcontractcreation&contractaddresses='+C+'&apikey='+__import__('os').environ['ETHERSCAN_API_KEY'])))['result'][0]; tx=rpc('eth_getTransactionByHash',[cr['txHash']]); inp=tx['input']
A=[]
for m in re.finditer(r'0{24}([0-9a-f]{40})',inp):
    a='0x'+m[1]
    if a not in A and int(a,16)>2**100: A.append(a)
M=[]
for a in A:
    s=call(C,'committeeStake(address)',['address'],[a],['uint16'])
    if isinstance(s,tuple) and s[0]: M.append((s[0],a,rpc('eth_getCode',[a,B]),call(C,'blocklist(address)',['address'],[a],['bool'])[0],int(rpc('eth_getTransactionCount',[a,B]),16),call('0xee2d52470f0b3b4a8c6e9f0a9a3a8c3d4d6a416f','committeeStake(address)',['address'],[a])))
M.sort(reverse=True); st=[m[0] for m in M]; print(len(M),sum(st),st,'code',set(m[2] for m in M),'blk',set(m[3] for m in M),'nonces',[m[4] for m in M])
for need in(3334,5001,450):
    c=0;n=0
    for s in st:
        c+=s;n+=1
        if c>=need: print('need',need,'min members',n,c); break
tot=sum(st); 
for need in(3334,5001):
    c=0;n=0
    for s in st:
        c+=s;n+=1
        if tot-c<need: print('stops below',need,'after the largest',n,'move, left',tot-c); break
    c=0;n=0
    for s in sorted(st):
        c+=s;n+=1
        if tot-c<need: print('   or after the smallest',n); break
print('committee',call(BR,'committee()'),'vault',call(BR,'vault()'),'paused',call(BR,'paused()'),'limiter',call(BR,'limiter()'),'owner of vault',call(V,'owner()'))
T={'USDC':('0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48',6),'USDT':('0xdac17f958d2ee523a2206206994597c13d831ec7',6),'WETH':('0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2',18),'WBTC':('0x2260fac5e5542a773aa44fbcfedf7c193bc2c599',8)}
for a in(V,BR,C): print(a[:8],{k:call(x,'balanceOf(address)',['address'],[a],['uint256'])[0]/10**d for k,(x,d) in T.items()},'eth',int(rpc('eth_getBalance',[a,B]),16))
print('upgrade nonce',call(C,'nonces(uint8)',['uint8'],[5]),'code same as c3ea', )
