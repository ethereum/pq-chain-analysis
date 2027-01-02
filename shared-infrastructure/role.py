import sys,json
sys.path.insert(0,'.amp/in/orb-backup/sgb')
from ext import es
src=open('.amp/in/orb-backup/m79/read.py').read();exec(src[:src.index("R={r['f']")])
D=json.load(open('/tmp/m79r2.json'))
P=['burnminttokenpool-229a1956','burnminttokenpool-3300f27e','burnminttokenpool-779a9dc9','burnminttokenpool-ba0e1c1f','burnminttokenpool-de71a07e','burnminttokenpoolandproxy-ce8342b8','burnwithfrommintrebasingtokenpool-4109f7e5','contract-7b6e9ea7','contract-fd34e186','burnminttokenpool-06f9817a','burnminttokenpool-44622f46','burnminttokenpool-d4c6184d','indirectoftv2withfee-1b89cb4e']
RG='0x'+keccak(text='RoleGranted(bytes32,address,address)').hex().replace('0x','')
for p in P:
    f=[x for x in D if p in x][0];a=D[f]['a'];b=D[f]['b']
    m=multi([(a,s('getToken()')),(a,s('token()'))],b);t=ad(m[0]) or ad(m[1])
    r=es(1,module='logs',action='getLogs',address=t,fromBlock=0,toBlock=b,topic0=RG,page=1,offset=1000)
    r=r if isinstance(r,list) else r.get('result') if isinstance(r,dict) else []
    g={(l['topics'][1],'0x'+l['topics'][2][-40:]) for l in r if isinstance(l,dict)}
    G=sorted(g);h=multi([(t,s('hasRole(bytes32,address)')+bytes.fromhex(x[2:])+encode(['address'],[w])) for x,w in G],b) if G else []
    nm={('0x'+keccak(text=n).hex().replace('0x','')):n for n in('MINTER_ROLE','MINT_ROLE','BURNER_ROLE','MANAGER','ADMIN_ROLE','OWNER_ROLE')};nm['0x'+'0'*64]='ADMIN0'
    print('##',p,t,a)
    for (x,w),o in zip(G,h):
        if o[0] and int(o[1].hex() or '0',16):
            n=nm.get(x,x[:10]); c=rpc('eth_getCode',[w,hex(b)]); print('  ',n,w,(len(c)-2)//2,'THIS' if w==a else '')
