import sys;sys.path.insert(0,'../t400uni')
from node import *
from run import calls,P
b=26733000
for a in P:
    d='0x'+calls(P[a][1])['initialize ca0ae9d4']
    o=[]
    for ov in ({},{a:{'state':{}}}):
        j=post({'jsonrpc':'2.0','id':1,'method':'eth_call','params':[{'to':a,'from':'0x'+'99'*20,'data':d,'gas':'0x1c9c380'},hex(b),ov]});o.append(j.get('result') or str(j.get('error'))[:60])
    print(a,'as is:',o[0],'| emptied storage:',o[1])
