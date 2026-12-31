import json,glob,collections,sys
sys.path.insert(0,'/tmp/w14/pay')
def norm(L):
    M=collections.defaultdict(collections.Counter);R={}
    for t in L:
        c=t.get('confirmations','');k=json.dumps({a:b for a,b in t.items() if a!='confirmations'},sort_keys=True);M[k][c]+=1;R[k]=t
    out=[];rem=0
    for k,m in M.items(): n=max(m.values());out+=[R[k]]*n;rem+=sum(m.values())-n
    out.sort(key=lambda t:int(t['blockNumber']));return out,rem
if __name__=='__main__':
    tot=0;W={}
    for f in glob.glob('/tmp/w14/pay/0x*.json'):
        d=json.load(open(f));r={}
        for x in d: d[x],r[x]=norm(d[x])
        if sum(r.values()): W[f[-47:-5]]=r;json.dump(d,open(f,'w'))
    json.dump(W,open('/tmp/w14/pay/normed.json','w'));print(len(W),W)
