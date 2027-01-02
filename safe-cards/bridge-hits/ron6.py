import re
s=open('/tmp/ron5.py').read();exec(s[:s.index('H=[]')]);NM={v:k for k,v in TK.items()}
N=lambda b:int(r('eth_getTransactionCount',[w,hex(b)]),16)
def show(b):
    B=r('eth_getBlockByNumber',[hex(b),True])
    for t in B['transactions']:
        if t['from']!=w: continue
        R=r('eth_getTransactionReceipt',[t['hash']]);print('tx',b,int(B['timestamp'],16),t['to'],t['input'][:10],'status',R['status'],t['hash'],flush=True)
        for l in R['logs']:
            if l['topics'][0].startswith('0xddf252ad') and w[2:] in ''.join(l['topics']): print('    ','IN ' if w[2:] in l['topics'][2] else 'OUT',NM.get(l['address'],l['address']),'other',(l['topics'][1] if w[2:] in l['topics'][2] else l['topics'][2])[26:],int(l['data'],16)/1e18 if l['data']!='0x' else l['topics'][3],flush=True)
def walk(a,e):
    c,z=N(a),N(e);print('== from',a,'to',e,'nonce',c,z,flush=True)
    while c<z:
        x,y=a,e
        while y-x>1:
            m=(x+y)//2
            if N(m)>c:y=m
            else:x=m
        show(y);c=N(y);a=y
walk(10423758,10624217);walk(10113342,10314866);walk(10314942,10423758);print('R6DONE')
