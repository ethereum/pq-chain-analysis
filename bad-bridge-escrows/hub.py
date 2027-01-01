import json,urllib.request,urllib.parse,base64,sys
H={'User-Agent':'curl/8','Content-Type':'application/json'}
def get(p,quiet=False):
    e=[]
    for u in ('https://cosmos-rest.publicnode.com','https://cosmos-api.polkachu.com','https://rest.cosmos.directory/cosmoshub'):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u+p,headers=H),timeout=25))
        except urllib.error.HTTPError as x: e.append((u,x.code,x.read()[:200]))
        except Exception as x: e.append((u,str(x)[:80]))
    return {'ERR':str(e)}
A='cosmos1x5t4r4ga8a6f6lr4zsgt5l6jw5mmq7nud3tg9hryvp532rdnn55qcer7zh';N='cosmos1zpetxl65aefgx57zkr9zltc29krs2nndd3pc0nmu482aatz96qds2w3gtt'
if __name__=='__main__':
    for c in (A,N):
        print('HIST',json.dumps(get(f'/cosmwasm/wasm/v1/contract/{c}/history'))[:500])
        for q in (f"wasm._contract_address='{c}'",f"message.sender='{c}'"):
            r=get('/cosmos/tx/v1beta1/txs?'+urllib.parse.urlencode({'query':q,'order_by':'ORDER_BY_DESC','limit':6}))
            if 'ERR' in r: print(q,r['ERR'][:400]);continue
            print(q,'total',r.get('total'))
            for t,x in zip(r['txs'],r['tx_responses']):
                print('  ',x['height'],x['timestamp'],x['code'],x['txhash'][:16],[ (m['@type'].split('.')[-1],m.get('sender'),m.get('contract'),json.dumps(m.get('msg'))[:260]) for m in t['body']['messages'][:2]])
