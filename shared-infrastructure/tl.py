import json,re,collections
src=open('.amp/in/orb-backup/m79/read.py').read();exec(src[:src.index("R={r['f']")])
R={r['f']:r for r in json.load(open('/tmp/m79.json'))};D=json.load(open('/tmp/m79r2.json'));S=json.load(open('/tmp/sel.json'))
T='0x44835bbba9d40deda9b64858095ecfb2693c9449';REG='0xb22764f98dd05c789929716d677382df22c05cb6'
L=[f for f in S['ccip'] if D[f]['owner']==T and not re.search('offramp-|commitstore|committeeverifier',f)]
def st(o):
    try: return decode(['string'],o[1])[0]
    except Exception: return None
def sz(A,b):
    c=''.join('73'+a[2:]+'3b61%04x52'%(i*32) for i,a in enumerate(A))+'61%04x5ff3'%(len(A)*32)
    r=rpc('eth_call',[{'data':'0x'+c},hex(b)]);return [int(r[2+64*i:66+64*i],16) for i in range(len(A))]
for f in L:
    a=D[f]['a'];b=D[f]['b']
    m=multi([(a,s(x)) for x in('getToken()','getRebalancer()','getRateLimitAdmin()','token()','typeAndVersion()','getProxyAdmin()')],b)
    t=ad(m[0]) or ad(m[3])
    n=multi([(t,s('symbol()')),(t,s('owner()')),(t,s('getCCIPAdmin()')),(t,s('totalSupply()')),(t,s('balanceOf(address)')+encode(['address'],[a])),(REG,s('getTokenConfig(address)')+encode(['address'],[t])),(t,s('hasRole(bytes32,address)')+keccak(text='MINTER_ROLE')+encode(['address'],[a])),(t,s('decimals()')),(t,s('isMinter(address)')+encode(['address'],[a])),(t,s('getRoleAdmin(bytes32)')+keccak(text='MINTER_ROLE'))],b)
    cfg=['0x'+n[5][1][i*32+12:i*32+32].hex()[:] for i in range(3)] if n[5][0] else None
    dc=int(n[7][1].hex() or '0',16) if n[7][0] else 18
    A=[x for x in [ad(n[1]),ad(m[1]),cfg and cfg[0]] if x and int(x,16)];Z=dict(zip(A,sz(A,b))) if A else {}
    w=lambda x: '-' if not x or not int(x,16) else ('CCIP' if x==T else x[:10]+'/%d'%Z.get(x,0) if x in Z else x[:10])
    print('|'.join([f.split('/')[0][0]+' '+f.split('/')[1][:-3][:42],st(m[4]) or '?',st(n[0]) or '?', 'tokowner '+w(ad(n[1])),'rebal '+w(ad(m[1])),'regadmin '+w(cfg and cfg[0]),'regpool '+('THIS' if cfg and cfg[2]==a else w(cfg and cfg[2])),'minter '+str(int((n[6][1].hex() or '0'),16) if n[6][0] else None)+str(int((n[8][1].hex() or '0'),16) if n[8][0] and len(n[8][1])==32 else ''),'held %.0f'%(int(n[4][1].hex() or '0',16)/10**dc),'sup %.0f'%(int(n[3][1].hex() or '0',16)/10**dc),str(R[f]['y']['value']['usd'])]))
