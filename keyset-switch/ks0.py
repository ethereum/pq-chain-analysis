from d1 import *
C={'GEN':'0x5fd4f8c1','Plume':'0x85ec1b91','Reya':'0x6ca2a628','LaserNet':'0x661b39a5','SX':'0xd80a805c'}
import subprocess,re,yaml
fs=subprocess.run("git -C . ls-tree -r --name-only origin/main | grep -E '(findings|triage)/sequencerinbox.*da-committee'",shell=True,capture_output=True,text=True).stdout.split()
c=lambda a,s,ar=():node('eth_call',[{'to':a,'data':cd(s,ar)},B]); ad=lambda x:'0x'+x[-40:] if isinstance(x,str) else x
T='0x'+keccak(text='SequencerBatchDelivered(uint256,bytes32,bytes32,bytes32,uint256,(uint64,uint64,uint64,uint64),uint8)').hex()
out={}
for n,p in C.items():
    f_=next(x for x in fs if p[2:] in x); y=yaml.safe_load(subprocess.run(['git','-C','.','show','origin/main:'+f_],capture_output=True,text=True).stdout.split('---\n')[1]); I=y['contract']['address']; ks=next(k['args'][0] for k in y['checks'] if 'isValidKeysetHash' in str(k.get('fn')))
    R=ad(c(I,'rollup()')); O=ad(c(R,'owner()')); br=ad(c(I,'bridge()')); d=dict(file=f_,block=y['block'],inbox=I,ks=ks,valid=c(I,'isValidKeysetHash(bytes32)',(bytes.fromhex(ks[2:]),))[-1],rollup=R,owner=O,bridge=br,count=int(c(I,'batchCount()'),16),read=int(c(I,'totalDelayedMessagesRead()'),16),dcount=int(c(br,'delayedMessageCount()'),16),delaybuf=str(c(I,'isDelayBufferable()'))[-60:],outbox=ad(c(R,'outbox()')),ownercode=len(node('eth_getCode',[O,B]))//2-1)
    b=26700000
    for i in range(60):
        r=node('eth_getLogs',[{'address':I,'topics':[T],'fromBlock':hex(b-999),'toBlock':hex(b)}])
        if isinstance(r,list) and r: break
        b-=1000
    if isinstance(r,list) and r: t=node('eth_getTransactionByHash',[r[-1]['transactionHash']]); d.update(last=int(r[-1]['blockNumber'],16),tx=t['hash'],frm=t['from'],to=t['to'],sel=t['input'][:10],inp=t['input'][:20000],poster=c(I,'isBatchPoster(address)',(t['from'],))[-1])
    out[n]=d; print(n,{k:v for k,v in d.items() if k!='inp'},flush=True)
json.dump(out,open('ks.json','w'))
