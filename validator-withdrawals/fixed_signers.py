# the 59 withdrawal addresses with fixed signers: two test keys in signers' places order an exit and a merge
exec(open('stake.py').read())
import csv
R=[r for r in csv.DictReader(open('../dval/contracts.tsv'),delimiter='\t') if r['code_hash'][:10] in('0xd50351ba','0xc3155d00','0xb7e25106','0x39804512','0x85d2f264','0x11651291','0x7168f92d','0x523d6772')]; R.sort(key=lambda r:-int(r['eth'])); print(len(R),sum(int(r['eth']) for r in R),flush=True)
V='/home/user/workspace/rmat/validator-withdrawals/validators/'; B=hex(26738500); S=[SYS,EK_.PrivateKey(k(b'second signer')).public_key.to_address()]
def pk(a): L=open(V+a[2:10]+'.tsv').read().split('\n')[1:]; z=[l.split('\t') for l in L if l]; g=[y for y in z if y[4]=='active_ongoing'] or z; return g[0][1][2:],len(z),sum(int(y[3]) for y in z if y[4]=='active_ongoing')/1e9
for r in R:
    a=r['address']; key,n,act=pk(a); bal=int(rp('eth_getBalance',[a,B])['result'],16); done=''; last=''
    for sl in (0,1,2,4,5):
        for net in (b'ETHER',b'1',b'1-ETHER'):
            try:
                g=bitgo(sl,net); x=[]
                for m in (1,2):
                    for w in ('exit','merge'):
                        _,_,res,want,q=ask(g,a,B,w,key,S,m,bal<10); x.append(bool(res) and res[2:].lower()==want)
                    if m==1 and any(x): break
                if x==[False,False,True,True]: done=f'slot {sl} {net.decode()}'; break
                last=x
            except Exception as e: last=repr(e)[:60]
        if done: break
    print('OK' if done else 'NO',a,r['code_hash'][:10],r['eth'],'active',round(act),'held',round(bal/1e18,2),done or last,flush=True)
print('END')
