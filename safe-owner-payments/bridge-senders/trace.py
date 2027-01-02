import json,urllib.request,re,sys
from eth_abi import decode
U='http://127.0.0.1:8546/v4'
def rpc(m,p): return json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}),timeout=60)).get('result')
def web(u):
    try: return json.load(urllib.request.urlopen(urllib.request.Request(u,headers={'user-agent':'Mozilla/5.0'}),timeout=30))
    except Exception as e: return {'err':str(e)[:80]}
ad=lambda t:'0x'+t[-40:].lower()
def src(h,pay):
    r=rpc('eth_getTransactionReceipt',[h]);L=r['logs'];o=[]
    m=web(f'https://scan.layerzero-api.com/v1/messages/tx/{h}')
    for x in (m.get('data') or []):
        try: o.append(('LayerZero',x['pathway']['sender']['chain'],x['source']['tx']['from'].lower(),x['source']['tx']['txHash']))
        except Exception as e: o.append(('LZ?',str(x)[:150]))
    for l in L:
        if not l['topics']: continue
        t=l['topics'][0];e=l['address'].lower()
        if t=='0x58200b4c34ae05ee816d710053fff3fb75af4395915d3d2a771b24aa10e3cc5d' or t.startswith('0xff48c13e'): # CCTP MessageReceived v1 / v2
            b=bytes.fromhex(l['data'][2:])
            for v in re.findall(r'',''): pass
            try:
                body=decode(['uint32','bytes32','bytes'],b)[2] if t.startswith('0x5820') else decode(['bytes32','bytes32','uint32','bytes'],b)[3];dom=int.from_bytes(b[:32],'big');o.append(('CCTP domain',dom,'0x'+body[112:132].hex() if len(body)>=132 else body.hex()[:80],''))
            except Exception as ex: o.append(('CCTP?',str(ex)[:60]))
        if t=='0x20af7f3bbfe38132b8900ae295cd9c8d1914be7052d061a511f3f728dab18964': o.append(('Arbitrum outbox','42161',ad(l['topics'][2]),''))
    return r['from'],r['to'],o,[(l['address'][:10],(l['topics'] or ['0x'])[0][:10]) for l in L][:10]
if __name__=='__main__':
    D=json.load(open('inflow.json'))
    for n in D:
        if sys.argv[1:] and not any(k in n for k in sys.argv[1:]): continue
        print('##',n)
        for p,b,v,f,h,s in D[n][:12]:
            x=src(h,p);print('  ',p[:10],b,round(v),s,f[:10],h[:14],'tx from',x[0][:10],[(y[0],y[1],y[2][:10]+(' SELF' if y[2]==p else ''),y[3][:12]) if len(y)==4 else y for y in x[2]] or x[3])
