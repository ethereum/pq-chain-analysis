from simlib import *
print('height',get('/cosmos/base/tendermint/v1beta1/blocks/latest')['block']['header']['height'])
print('config',sm(A,{'config':{}}),'pending',sm(A,{'pending':{}}))
n=0
for t in ('1','2','3','5','8','13','21','40','77','100','250'):
    o=sm(CW,{'owner_of':{'token_id':t}}).get('data',{}).get('owner')
    if not o or len(o)>50: continue
    for c,name in ((A,'old'),(N,'new')):
        r=sim(o,[(CW,{'send_nft':{'contract':c,'token_id':t,'msg':base64.b64encode(bytes.fromhex('11'*20)).decode()}})])
        if 'ERR' in r: print(t,o,name,r['ERR'][:300])
        else: print(t,o,name,'OK gas',r['gas_info']['gas_used'],[ {a['key']:a['value'] for a in e['attributes']} for e in r['result']['events'] if e['type']=='wasm'])
    n+=1
    if n==2: break
