import sys
src=open('./l12b.py').read().split("if 1:")[0];exec(src)
import pickle,glob
from cards import *
D='/home/user/w6115/triage/'
OUT=pickle.load(open('/tmp/w9/l12.pkl','rb'));X='0x00000000000000000000000000000000000a77b0'
v='0x10735575e14fc4ed86d68fea5bcbdc2455c7154a';op='0xb9e29984fe50602e7a619662ebed4f90d93824c7';W='0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2';m=7093113461000000000
for f in (fin(W,X),eth(X)):
    ov={op:{'code':seq([(v,hx(load('contract-1073')[2]['switch-off'])),(v,cd('setWithdrawer(address)',['address'],[op])),(v,cd('registerWithdrawWhitelist(address,bool)',['address','bool'],[X,True])),(v,cd('withdraw(address,address,uint256)',['address','address','uint256'],[W,X,m]))],f)}};r=ec(op,Z,ov);print(int(r,16)/1e18)
    if int(r,16)>=m:OUT['contract-1073']=(None,op,ov,r)
def add(key,says,fors,extra=(),edits=(),hist="the census's point on #6511, checked here too: ran the switch and the withdrawal in one sequence; LOW holds."):
    p=glob.glob(D+(key if key!='genius' else 'geniusvault')+'*')
    p=[x for x in p if re.search('signer|orders',x) and 'rotate' not in x][0];_,who,ov,r=OUT[key]
    t=open(p).read();new=[q('off-then-out',call=who,data=Z,override=ov,**{'is':r},says=says,**{'for':fors})]+list(extra)
    assert '\nsources:\n- who: "parithosh' in t
    t=t.replace('\nsources:\n- who: "parithosh','\n'+''.join(new)+'sources:\n- who: "parithosh',1)
    for a,b in edits: assert a in t,(p,a);t=t.replace(a,b,1)
    open(p,'w').write(t.rstrip('\n')+'\n- 2026-12-29: '+hist+'\n');print(p.split('/')[-1])
J=['justification','action','notes']
add('contract-7ed67981',"after the owner switches the signer off, it still withdraws all the USDT",J)
add('contract-b9feaf34',"after the owner switches the signer off, it still pays all the USDC out",J)
add('crate',"after the admin switches the claim signer off, it still takes the USDT and the ETH out",J)
add('kyo',"after the owner pauses withdrawals, it still moves all the ETH out",J)
add('resolver',"after the manager revokes the signer and pauses, it still withdraws all the USDC",J)
add('rfqv',"after the owner switches the signer off, it still moves all the USDC out",J)
add('smartw',"after the Safe revokes the plain key's role, it still pays all the USDC out",J)
add('contract-11ac',"after the admin switches the quote signer off, it still withdraws all the WBTC",J)
add('contract-1073',"the operator switches the signer off, names itself withdrawer, lists an address and withdraws all the WETH as ETH",J+['whose','evidence-3'],edits=[("The [operator](https://etherscan.io/address/0xb9e29984fe50602e7a619662ebed4f90d93824c7) can replace the signer without a signature.","The [operator](https://etherscan.io/address/0xb9e29984fe50602e7a619662ebed4f90d93824c7) can replace the signer and then withdraw everything, both without a signature."),("one operator's setting, LOW.","one operator's setting. The operator can also name the withdrawer and list the address it pays, so the money stays reachable (check off-then-out): LOW.")])
v='0xab5ff3bc7343cca575ae0e94b79377182364458d';sf='0xa91e2c32e46f4fd87be2ba3de5594e052d22cfb6'
t=open(glob.glob(D+'geniusvault-ab5ff3bc-refund*')[0]).read();print(re.findall(r"Twelve accounts[^\n]*",t))
add('genius',"the admin Safe revokes all 11 orchestrators; a staker then still withdraws its 1,000 USDC",J,extra=[q('admin-threshold',call=sf,fn='getThreshold()(uint256)',**{'is':2},says="the role admin is a Safe that needs two of its owners",**{'for':['notes','action']})],edits=[("Twelve accounts got the orchestrator role; the admin can revoke each (143) and grant it to a contract, which then calls the functions that need the role itself. Stakers can still withdraw: one operator's settings, LOW.","Eleven accounts hold the orchestrator role. The admin, a Safe, can revoke each (143) and grant it to a contract, which then calls the functions that need the role itself. The run revokes all eleven, and a staker then still withdraws (check off-then-out): one operator's settings, LOW.")])
# art market
u,dat,k,am=OUT['art'];v='0x2cbe14b7f60fbe6a323cba7db56f2d916c137f3c';p=glob.glob(D+'sealedart*signed*')[0];t=open(p).read()
def sdq(i,**f):
    sd=f.pop('sd');s=q(i,**f);ad,(kk,vv)=sd;L=s.split('\n');j=[n for n,l in enumerate(L) if l.startswith('  data')][0]
    return '\n'.join(L[:j+1]+['  override:','    "%s":'%ad,'      stateDiff:','        "%s": "%s"'%(kk,vv)]+L[j+1:])
new=[sdq('exit-paid',call=v,data=dat,sd=(v,(k,'0x'+hex(am)[2:].rjust(64,'0'))),**{'from':u,'is':'0x'},says="a real buyer's withdrawal of its whole balance, started two days earlier, is paid with no signature",**{'for':['justification','action','evidence-3','notes']}),
 sdq('exit-too-much',call=v,data=dat,sd=(v,(k,'0x'+hex(3*am)[2:].rjust(64,'0'))),**{'from':u,'reverts':'true'},says="the same withdrawal for more than the buyer's balance is refused",**{'for':['notes']})]
t=t.replace('\nsources:\n- who: "parithosh','\n'+''.join(new)+'sources:\n- who: "parithosh',1);open(p,'w').write(t.rstrip('\n')+"\n- 2026-12-29: the census's point on #6511, checked here too: ran a buyer's withdrawal without the sequencer; LOW holds.\n")
v='0xf4c27b8b002389864ac214cb13bfeef4cc5c4e8d';d='0x8d7cdbecfbc01d98ca7fbfaf9a6cacb9bc82f032';pv='0x'+'0'*22+'01'+'8a1ff1f8a84c78d89cbc3d2fd4e6442e68af4a9b';z='0x'+'0'*64
p=glob.glob(D+'ethen*signed-orders*')[0];t=open(p).read()
new=[sdq('paused-exit',call=v,data='0x'+cd('withdrawEther(uint256)',['uint256'],[27466465725000000000]).hex(),sd=(v,(z,pv)),**{'from':d,'is':'0x'},says="with trading paused, the largest depositor still withdraws its whole ETH",**{'for':['justification','action','evidence-3','notes']}),
 sdq('paused-is-on',call=v,data='0x5c975abb',sd=(v,(z,pv)),**{'is':'0x'+'1'.rjust(64,'0')},says="that stored value is the paused flag",**{'for':['notes']})]
t=t.replace('\nsources:\n- who: "parithosh','\n'+''.join(new)+'sources:\n- who: "parithosh',1);open(p,'w').write(t.rstrip('\n')+"\n- 2026-12-29: the census's point on #6511, checked here too: ran a depositor's withdrawal while paused; LOW holds.\n")
