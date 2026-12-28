import json,urllib.request
def rpc(m,p):
    r=urllib.request.Request('http://127.0.0.1:8546/v',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}); return json.load(urllib.request.urlopen(r,timeout=60))
ST='0x'+'7'*38+'13'; OP='0x8e98aeea7d21ab6466ab9e06dc91d6f84c8ab0d4'; K=json.load(open('/tmp/w8/keys.json')) 
T='''0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f 0x07af8e865d85f50aebd40ff25cfaf64ab1f85bf885e3120d396922b3130048b6
0x4d9aa9946effb4df675318e67e4937e20593f6cb 0x6da7776adcb0e092ee5361fbbc5ebc522c6587e1774eb4bb1447f146073b2a28
0x122a34d6855e84f908cb05a34a029d61386a0aa5 0xb48b8821fc2d415ee04edc4a41abafc8176c7c16c1fb764e13decbdc0642ee26
0x3fd132a7ac4762bd278d9cbfb8beaf7b2b8977b4 0x20c3b2544ca91fbda476b0afebd6bc38e29727951226af6a0183c058e97d7c5f
0xd5c3eee1abc0927fafd8fa35585f100e862d0643 0x879739a912ba011aaf3aaddd27db34989fa0df2071290aa36f3490f03affbf85
0xe9d4d2c4b864144356f4c0ae0d05ba7b64b00598 0x0a35050892c0e738d7961a82191b4ab5f020e85ebda73570d8c4350de0e34814
0x122a34d6855e84f908cb05a34a029d61386a0aa5 0x4956c59852ac6b23718d13e9236240a361277bd762286a5fee3ae1e3fae7e258
0xbf72e7373f16c3548dfc93420793083bd794bd97 0x22f9ca7dfc6da5c8d5706b80ea0f15cf2f2efdb0e64fc6eab285826036ffe761
0x1cfceed168480f13b6eb92218e11d5120e781f53 0x555fe50395c4a6c2aa143734e0fe33e648ffa01b6ee3244d8be73c14c6bc814e
0x3fd132a7ac4762bd278d9cbfb8beaf7b2b8977b4 0x225b33cd6d4d4539f860ee77a749583d01b2ce2f1326dd10e25714b93ddf44b1
0xd056f1d470ba5ddc9d2c1a14a4c2e7bb2bd5e45f 0xa79114a59350a33b45fa9fd5013932512a302d84185ddb5ffe0ccf65d5788887
0x31a4c0105ca85c75007e0603c03eae0b90ef4b18 0x295f3b6c9a9e3ba90a80ac986ff370350da05e045c21e7b96fb1e514bb7b3c23'''
def walk(c,w):
    if c.get('to')==w and c.get('input','0x')[:10] in('0x865cc004','0xc0c3a6b4') and c.get('type')=='CALL': yield c
    for x in c.get('calls',[]): yield from walk(x,w)
for l in T.split('\n'):
    w,h=l.split(); t=rpc('eth_getTransactionByHash',[h])['result']; b=int(t['blockNumber'],16)
    if t['to']==w: c={'input':t['input'],'from':t['from']}
    else:
        from eth_abi import decode
        assert t['input'][:10]=='0x82ad56cb',t['input'][:10]
        cs=decode(['(address,bool,bytes)[]'],bytes.fromhex(t['input'][10:]))[0]
        x=[y for y in cs if y[0].lower()==w][0]; c={'input':'0x'+x[2].hex(),'from':t['to']}
    def call(f,data=None,ov=None):
        x=rpc('eth_call',[{'to':w,'data':data or c['input'],'from':f},hex(b-1)]+([ov] if ov else [])); return 'ok' if 'result' in x else 'REV '+str(x['error'].get('data'))[:20]
    d=c['input']; bad=d[:10+64*7+60]+('0' if d[10+64*7+60]!='0' else '1')+d[10+64*7+61:]
    print(w[:10],c['input'][:10],b,'txfrom',t['from'][:10],'via',c['from'][:10],'| operator',call(c['from']),'| stranger',call(ST),'| client',call(K[w]['client']),'| stranger, calldata changed',call(ST,bad),'| nested error',c.get('error'),flush=True)
