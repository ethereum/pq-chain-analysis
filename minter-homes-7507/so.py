import json,urllib.request,base64
exec(open('/tmp/sol9.py').read().split("def acc")[0])
def R(m,p):
    return json.load(urllib.request.urlopen(urllib.request.Request('https://api.mainnet-beta.solana.com',json.dumps(dict(jsonrpc='2.0',id=1,method=m,params=p)).encode(),{'content-type':'application/json'}),timeout=20)).get('result')
for n,h in(('YU','2780c94f91b55a6ceeb86f38c01ef74524b84f79ebe728f8b13e779e0cee572c'),('DEUS','1d724ce93b79bd557d70972315a0bab2a150919cba30923212f978acc4d8dc16')):
    p=b58(bytes.fromhex(h));a=R('getAccountInfo',[p,{'encoding':'base64'}])['value'];d=base64.b64decode(a['data'][0]);print(n,p,'prog',a['owner'],len(d))
    # OFTStore: disc8, oft_type u8, ld2sd u64, token_mint 32, token_escrow 32, endpoint 32, bump, tvl u64
    ty=d[8];mint=b58(d[17:49]);esc=b58(d[49:81]);print(' type',ty,'mint',mint,'escrow',esc)
    for x in(mint,esc):
        v=R('getAccountInfo',[x,{'encoding':'jsonParsed'}])['value'];i=v['data']['parsed']['info'] if isinstance(v['data'],dict) else None;print('  ',{k:i.get(k) for k in('mintAuthority','supply','decimals','tokenAmount','owner')} if i else v['owner'])
