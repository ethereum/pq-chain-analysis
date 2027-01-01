# USDm issued against orders, less redeemed, and what of it crossed the bridge. All logs up to block 26,740,000, from Etherscan, in pages under its cap of 1,000 rows.
# ETHERSCAN_API_KEY in the environment. Writes rows.tsv: one line per transaction that mints or burns USDm.
import sys,json,collections,subprocess,os
sys.path.insert(0,os.environ.get('ES','/tmp/w14/fl'))
import es
M='0xe0406bee6d58bcd7c1ca78191b6fde9ca060f6f2';U='0xec2af1c8b110a61fd9c3fa6a554a031ca9943926';B=26740000;Z='0x'+'0'*64
k=lambda s:subprocess.run(['cast','keccak',s],capture_output=True,text=True,check=True).stdout.strip()
def logs(a,t0,lo=0,hi=B,**x):
    r=es.q(module='logs',action='getLogs',address=a,topic0=t0,fromBlock=lo,toBlock=hi,page=1,offset=1000,**x)
    if len(r)<1000: return r
    assert hi>lo;m=int(r[500]['blockNumber'],16);m=min(max(m,lo),hi-1);return logs(a,t0,lo,m,**x)+logs(a,t0,m+1,hi,**x)
w=lambda d,i:int(d[2+64*i:66+64*i],16)
mi=logs(M,k('Mint(string,address,address,address,address,uint256,uint256)'));re_=logs(M,k('Redeem(string,address,address,address,address,uint256,uint256)'))
iss=sum(w(l['data'],3) for l in mi);red=sum(w(l['data'],3) for l in re_)
T=k('Transfer(address,address,uint256)');up=logs(U,T,topic1=Z,topic0_1_opr='and');dn=logs(U,T,topic2=Z,topic0_2_opr='and')
sent=logs(U,k('OFTSent(bytes32,uint32,address,uint256,uint256)'));rec=logs(U,k('OFTReceived(bytes32,uint32,address,uint256)'))
S={l['transactionHash'] for l in sent};R={l['transactionHash'] for l in rec}
c=collections.Counter();n=collections.Counter();rows=collections.defaultdict(lambda:[0,0,0])
for L,s in((up,1),(dn,-1)):
    for l in L:
        h=l['transactionHash'];v=int(l['data'],16);kind='bridge' if h in S|R else 'orders';c[kind]+=s*v;n[kind,s]+=1;x=rows[h];x[0]=int(l['blockNumber'],16);x[1]+=s*v;x[2]=kind
f=lambda v:f'{v/1e18:,.2f}'
print('orders filled here:',len(mi),'mint orders',f(iss),'USDm,',len(re_),'redemptions',f(red),'USDm; issued less redeemed',f(iss-red))
print('the token\'s own mints and burns in transactions without a bridge event:',f(c['orders']))
print('over the bridge:',len(sent),'sends',f(sum(w(l['data'],1) for l in sent)),' ',len(rec),'returns',f(sum(w(l['data'],1) for l in rec)),' net gone and not back',f(-c['bridge']))
print('left on Ethereum:',f(c['orders']+c['bridge']),' mints and burns read:',dict((str(a),b) for a,b in n.items()),' transactions',len(rows))
open('rows.tsv','w').write('block\ttransaction\tkind\tUSDm minted less burned\n'+''.join(f'{x[0]}\t{h}\t{x[2]}\t{x[1]/1e18:.6f}\n' for h,x in sorted(rows.items(),key=lambda r:r[1][0])))
if rec: l=max(rec,key=lambda l:int(l['blockNumber'],16));print('last return',int(l['blockNumber'],16),l['transactionHash'],l['topics'],l['data'])
