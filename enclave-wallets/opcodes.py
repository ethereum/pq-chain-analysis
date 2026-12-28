import json,urllib.request,re
def rpc(m,p):
    r=urllib.request.Request('http://127.0.0.1:8546/v',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':p}).encode(),{'content-type':'application/json'}); return json.load(urllib.request.urlopen(r,timeout=60))['result']
for a in('0xae1b7dc35cfec147ac55ecfeb1fc316f8d2c57ac','0x8d4432e9e99f42dbf13c8d7c1994b29e3e3a5127','0x813f7e208038592a340e0d2489682ef1c5a8c960'):
    c=bytes.fromhex(rpc('eth_getCode',[a,hex(26730000)])[2:]); i=0; o=[]; end=len(c)
    while i<end:
        if c[i] in(0x33,0x32,0xf4,0xf1,0xfa,0xf2,0xff): o.append((hex(i),{0x33:'CALLER',0x32:'ORIGIN',0xf4:'DELEGATECALL',0xf1:'CALL',0xfa:'STATICCALL',0xf2:'CALLCODE',0xff:'SELFDESTRUCT'}[c[i]]))
        i+=1+(c[i]-0x5f if 0x60<=c[i]<=0x7f else 0)
    print(a,end,o)
