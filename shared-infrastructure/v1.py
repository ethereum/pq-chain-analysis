import json
src=open('.amp/in/orb-backup/m79/read.py').read();exec(src[:src.index("R={r['f']")])
D=json.load(open('/tmp/m79r2.json'));S=json.load(open('/tmp/sel.json'));b=26740000
LO={}
for n,a in(('ep2',EP),('ep1','0x66a71dcef29a0ffbdbe3c6a460a3b5bc225cd675'),('uln301','0x245b6e8ffe9ea5fc301e32d16f66bd4c2123eefc'),('uln302','0xc02ab410f0734efa3f14628780e6e695156024c2')):
    m=multi([(a,s('owner()'))],b);LO[n]=ad(m[0])
print(LO)
def call(fr,to,data,b):
    try:
        r=json.load(urllib.request.urlopen(urllib.request.Request(U,json.dumps(dict(jsonrpc='2.0',id=1,method='eth_call',params=[{'from':fr,'to':to,'data':'0x'+data.hex()},hex(b)])).encode(),{'content-type':'application/json'}),timeout=60))
        return 'ok' if 'result' in r else str(r['error'].get('message'))[:60]
    except Exception as e:return type(e).__name__
n=0
for f in S['lz']:
    d=D[f];o=d['owner'];dl=d['delegate']
    if o in LO.values() or dl in LO.values(): print('LZ-owned',f[9:60],o,dl)
    if d['lzEndpoint'] and not(d['endpoint'] or '').startswith('0x1a44') and o and int(o,16):
        r=call(o,d['a'],s('setReceiveVersion(uint16)')+encode(['uint16'],[5]),d['b']);n+=1
        if r!='ok': print('v1',f[9:60],o,r)
    elif (d['endpoint'] or '').startswith('0x1a44') and not(dl and int(dl,16)) and o and int(o,16):
        print('v2 nodelegate',f[9:60],o,call(o,d['a'],s('setDelegate(address)')+encode(['address'],[o]),d['b']))
print('v1 tested',n)
