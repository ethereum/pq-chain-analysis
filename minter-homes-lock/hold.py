import json,urllib.request,time
from lib7 import *
T={'btw':'0x3a63de3572c69a1307ff08394f3ee7702c16d25d'}
L=[r for r in json.load(open('locks.json'))]
W=['bitwayoft-3a63de35','wolf-044fe338','fxrpoft-ce6170ea','vatreniethereumoft-4cda244c','wfraxtokenoftupgradeable-04acaf8d','bridgedgensyntokenmintburnoftadapter-44a39b6b','bridgedfp-d34a99bc','peaqoft-1eef2089','oadapter-ffc10029','oftimplementation-bdf43eca','pudgypenguinsoft-6418c0dd']
from home10 import cd as CD
def c(a,d): return rpc('eth_call',[{'to':a,'data':d},B])
for w in W:
    a=A[w+'-dvn-mint'];t='0x'+c(a,CD('token()'))[-40:];dec=int(c(t,CD('decimals()')),16);sup=int(c(t,CD('totalSupply()')),16)
    try: r=json.load(urllib.request.urlopen(urllib.request.Request(f'https://api.ethplorer.io/getTopTokenHolders/{t}?apiKey=freekey&limit=10',headers={'user-agent':'Mozilla/5.0'}),timeout=30)).get('holders',[])
    except Exception as e: r=[];print(w,'ethplorer',str(e)[:80])
    print(w,t,'supply',round(sup/10**dec))
    for h in r[:8]:
        b=int(c(t,CD('balanceOf(address)',h['address'])),16);code=rpc('eth_getCode',[h['address'],B]);print('   ',h['address'],f'{b/sup:.2%}','code' if code not in('0x',None) else 'key',len(code or '')//2,flush=True)
    time.sleep(2)
