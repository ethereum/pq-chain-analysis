import json,urllib.request,re
def rpc(m,p): return json.load(urllib.request.urlopen(urllib.request.Request('http://127.0.0.1:8546/v4',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'Content-Type':'application/json'}),timeout=60))['result']
H='''0x42ed5e6e4d0b90f5ca5cb14a74e469bbf89bbbc96b964cd80d9a898db97e62d3 0x1893f63311b11cf5064ffa64b780fe74fafa9b59c9d29e3fce961907df19a9f5 0x95514aa82bd317c7071684083f95ba0c53d17cb548aeace9362fee40a8a61323 0x44a4edc817398b274b14a98e16df0d1c6e5d33d90d6266f183b6f867216cd609 0x5c8156337f73e4996519aeed3810db7a13d44b4e52a23e583c2204ec95676ed6 0x73145e86387a42a8d85dbaa1dc40e3ea3d226946103638908f36911f10c857c9 0x60dc6a25582e4ba767849d402557077ded7b7feb884b1c7063d9c5af6a1d8cd6 0xfd584b1d7cdf52dd945089ac2d0b24c9f9d8e79e8e73505371cdd37b438a46c0 0x21950b1d816f8aba034ddea6bf936892716278eb1461c27772a2d8f324f41e3b 0x433900f09791e4af7100de8abe9be37fbc84ef00fc3f06669aaf366615770c54 0xe9d476715d925ed3f295e3005b96726e31083706a99ee2e92f2c746923709c5c 0xa85a917013a38514a8663ae59fbe74a283e4e29664040f98e67e32e1780159a6'''.split()
S='a711a3a64f2b2d7e05dc3f564d3862d7499c6d69'
for h in H:
    t=rpc('eth_getTransactionByHash',[h]);i=t['input'];b=i[10:];W=[b[j:j+64] for j in range(0,len(b),64)]
    ad=[(j,w[24:]) for j,w in enumerate(W) if w[:24]=='0'*24 and w[24:34]!='0'*10]
    rc=rpc('eth_getTransactionReceipt',[h]);src=[int(l['topics'][1],16) for l in rc['logs'] if l['topics'][0].startswith('0x05665fe9ad')]
    k=[j for j,a in ad if a==S];print(h[:12],int(t['blockNumber'],16),i[:10],'chain',src,'safe at',k,'addresses near',[a for j,a in ad if k and min(abs(j-x) for x in k)<16][:8])
print()
for h in H[3:]:
    t=rpc('eth_getTransactionByHash',[h]);i=t['input'];rc=rpc('eth_getTransactionReceipt',[h])
    p=[m.start() for m in re.finditer(S,i)]
    src=[(l['topics'][0][:12],[int(x,16) for x in l['topics'][1:2]]) for l in rc['logs'] if l['address'].startswith('0x26d3681d')]
    print(h[:12],t['to'],len(i),p,[i[x-50:x] for x in p][:3],src)
