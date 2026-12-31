# what each owner did with ETH: every transfer in and out, by month
import os,json,collections,time
os.chdir('/home/user/workspace/repo/.amp/in/orb-backup/drows'); exec(open('cnt.py').read().split("if __name__")[0]); os.chdir('../dpay')
A=json.load(open('all.json'))['O']; al={x for v in A.values() for x in v}
Z={}
for p in '3ee4361b 1dd01835 daeb3c7d 5f48f5a1 6f2cbc73 e1f6b72f'.split():
    a=[x for x in al if x[2:10]==p][0]; R=[]
    for k in('txlist','txlistinternal'):
        kp=[]; full(k,a,26740000,kp,60)
        for x in kp:
            v=int(x['value'])/1e18
            if x.get('isError','0')!='0': continue
            f,t=x['from'].lower(),(x['to'] or '').lower()
            if k=='txlist' and f==a: R.append((int(x['blockNumber']),int(x['timeStamp']),-v,t,x.get('functionName','')[:20]))
            if t==a and v: R.append((int(x['blockNumber']),int(x['timeStamp']),v,f,''))
    R.sort(); Z[a]=R; m=collections.OrderedDict(); bal=0
    print('\n##',p,len(R))
    for b,ts,v,o,fn in R:
        bal+=v; q=m.setdefault(time.strftime('%Y-%m',time.gmtime(ts)),[0,0,collections.Counter(),0,0]); q[0 if v>0 else 1]+=v; q[3]=bal; q[4]+=1
        if abs(v)>=5: q[2][('from ' if v>0 else 'to ')+o[:10]]+=v
    for k,q in m.items(): print(k,'in',round(q[0],1),'out',round(-q[1],1),'left',round(q[3],1),'n',q[4],[(x,round(y,1)) for x,y in sorted(q[2].items(),key=lambda z:-abs(z[1]))[:4]])
json.dump(Z,open('out.json','w'))
