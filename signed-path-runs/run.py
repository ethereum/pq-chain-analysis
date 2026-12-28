"""Runs each signed function of runs.json at its block, with ecrecover (address 1) replaced by code that returns the
contract's signer. Usage: ETH_RPC_URL=<archive node> python3 run.py [card]"""
import json,os,sys,time,urllib.request
def call(tx,block,ov):
    b=json.dumps(dict(jsonrpc='2.0',id=1,method='eth_call',params=[tx,hex(block),ov])).encode()
    return json.load(urllib.request.urlopen(urllib.request.Request(os.environ['ETH_RPC_URL'],b,{'content-type':'application/json'})))
for r in json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'runs.json'))):
    if len(sys.argv)>1 and sys.argv[1] not in r['card']: continue
    ov={'0x'+'0'*39+'1':{'code':'0x73'+r['signer'][2:]+'5f5260205ff3'},**r['other_state']}
    for _ in range(40):  # behind some RPC addresses only part of the nodes honour the replacement
        x=call({'from':r['from'],'to':r['contract'],'value':hex(r['value']),'data':r['data']},r['block'],ov)
        if 'result' in x: break
        time.sleep(.5)
    print(r['card'],'passes' if 'result' in x else 'REFUSED '+x['error']['message'][:80],sep='\t')
