from eng import *
def p(n,f):
    try: print(n,str(f())[:1100],flush=True)
    except Exception as e: print(n,'ERR',repr(e)[:260],flush=True)
short=lambda r:{k:v for k,v in r.items() if k in('ok','stranger','herr','serr','get','kind')}
o={'block':26438999}
N='0x39e2f550fef9ee15b459d16bd4b243b04b1f60e5'; b32=lambda s:s.encode().ljust(32,b'\0'); SY=b32('System')
T='0x'+keccak.new(digest_bits=256,data=b'RoleUpdated(bytes32,bytes32,bytes32,string)').hexdigest()
L=[]
for pg in range(1,8):
    x=es(module='logs',action='getLogs',address=N,fromBlock=0,toBlock=26438999,topic0=T,page=pg,offset=1000)
    if not isinstance(x,list): break
    L+=x
    if len(x)<1000: break
ids=list(dict.fromkeys(x['topics'][1] for x in L)); print('role logs',len(L),'objects',len(ids),flush=True)
C=[(N,cd('getRoleInContext(bytes32,bytes32)',[bytes.fromhex(i[2:]),SY])) for i in ids]; res=[]
for i in range(0,len(C),60): res+=multi(o,ST,C[i:i+60])
H={}
for i,(a,b) in zip(ids,res):
    r=b.rstrip(b'\0').decode('latin1') if a else '?'
    if r: H.setdefault(r,[]).append(i)
for r,v in H.items(): print(r,len(v),v[:4],flush=True)
def acct(i): return '0x'+i[2:42]
for r in ('System Admin','System Manager','Onboarding Approver'):
    p(r,lambda:[(acct(i),kind(o,acct(i))) for i in H.get(r,[])[:6]])
if H.get('System Manager'):
    m=acct(H['System Manager'][0]); nid=bytes.fromhex(NEW[2:]).ljust(32,b'\0')
    p('assign',lambda:short(test(o,N,[('assignRole(bytes32,bytes32,string)',[nid,SY,'Onboarding Approver'])],m,(N,'isInGroup(bytes32,bytes32,string)',[nid,SY,'Onboarding Approvers']))))
    e=b'\x11'*32
    p('entity',lambda:short(test(o,N,[('setEntity(bytes32,bytes32)',[nid,e])],m,None)))
IT='0x4a2457948cf69f6747af1a7d5e3f84707bf1ab84'
for t in ('Super','SmartContract'): 
    def f(): 
        r=call(o,IT,'getAllOfficialEntities(string,bool)',[t,False]); d=decode(['(string,string,address,uint256,uint256,bool,uint256)[]'],bytes.fromhex(r[2:]))[0]; return [(x[1][:20],x[2],x[5],kind(o,x[2])) for x in d][:12]
    p(t,f)
KR='0x6593c7de001fc8542bb1703532ee1e5aa0d458fd'; KS='0xcc4b5b07316be81ed6edb44ca61e4cab28a1950d'
OCt='(uint32,uint32,uint32,uint24,uint16,uint96,uint32,uint32,uint32,uint32,uint256,uint256,address,address[],address)'
sg='setConfigTypeSafe(address[],address[],uint8,'+OCt+',uint64,bytes)'
ss=['0x'+f'{i:02x}'*20 for i in range(0x31,0x35)]; oc=(1,1,5000000,90000,3,10**17,5000000,1000,1000,1000,10**10,10**15,NEW,[NEW],NEW)
p('keep',lambda:short(test(o,KR,[(sg,[ss,ss,1,oc,1,b''])],KS,None))); p('keep owner',lambda:kind(o,KS))
R_='0x119fbeedd4f4f4298fb59b720d5654442b81ae2c'; vl=b32('validators')
for g in ('0xb024ac5a7c6bc92fbacc8c3387e628a07e1da016','0x886d405949f709bc3f4451491bdd07ff51cdf90a'):
    p('ttg '+g[:6],lambda:short(test(o,R_,[('addToList(bytes32,address)',[vl,NEW]),('removeFromList(bytes32,address)',[vl,'0xee4d4938296e3bd4cd166b9b35ee1b8fed2f93c1'])],g,('0xf7f9638cb444d65e5a40bf5ff98ebe4ff319f04e','isValidatorApproved(address)',[NEW]))))
