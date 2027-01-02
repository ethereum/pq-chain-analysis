import json,re
s=open('/tmp/ron4.py').read();exec(s[s.index('import json'):s.index('def S(b)')].replace('from eth_abi import encode,decode\nfrom eth_utils import keccak\n',''))
H=[]
for l in open('/tmp/ron2.out'):
    m=re.search(r'(0x[0-9a-f]{64})\s*$',l)
    if m and not l.startswith('window'): H.append((int(l.split()[0]),m[1]))
B=r('eth_getBlockByNumber',[hex(9075681),True])
for t in B['transactions']:
    if t['from']==w: H.insert(0,(9075681,t['hash']));print('extra',t['to'],t['input'][:200],flush=True)
NM={v:k for k,v in TK.items()}
for b,h in H:
    try: R=r('eth_getTransactionReceipt',[h])
    except SystemExit as e: print(b,h,str(e)[:200],flush=True);continue
    print('tx',b,R['to'],'status',R['status'],h,flush=True)
    for l in R['logs']:
        if l['topics'][0].startswith('0xddf252ad') and w[2:] in ''.join(l['topics']):
            print('    ','IN ' if w[2:] in l['topics'][2] else 'OUT',NM.get(l['address'],l['address']),'other',(l['topics'][1] if w[2:] in l['topics'][2] else l['topics'][2])[26:],int(l['data'],16)/1e18 if l['data']!='0x' else l['topics'][3],flush=True)
print('R5DONE')
