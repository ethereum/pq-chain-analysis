
from simlib import *
T='cosmos1g73tt6vae4x5x5yk7uwlwfckzqml7a6kj0pkp7hns5c743z8weusrjf4s0'
print('height',get('/cosmos/base/tendermint/v1beta1/blocks/latest')['block']['header']['height'])
print(json.dumps(get(f'/cosmwasm/wasm/v1/contract/{T}'))[:500]);print(json.dumps(get(f'/cosmwasm/wasm/v1/contract/{T}/history'))[:500])
cw=sm(T,{'config':{}});print(cw,sm(T,{'pending':{}}))
cw=cw['data'] if isinstance(cw.get('data'),str) else None
if cw:
    print(json.dumps(get(f'/cosmwasm/wasm/v1/contract/{cw}'))[:400]);al=sm(cw,{'all_tokens':{'limit':30}});print(al)
    for t in al.get('data',{}).get('tokens',[]):
        o=sm(cw,{'owner_of':{'token_id':t}}).get('data',{}).get('owner');print(t,o)
        if o and len(o)<50:
            r=sim(o,[(cw,{'send_nft':{'contract':T,'token_id':t,'msg':base64.b64encode(bytes.fromhex('11'*20)).decode()}})]);print(r.get('ERR') or [{a['key']:a['value'] for a in e['attributes']} for e in r['result']['events'] if e['type']=='wasm']);break
    print('minter',sm(cw,{'minter':{}}),sm(cw,{'num_tokens':{}}))
