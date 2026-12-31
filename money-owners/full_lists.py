# rows of each Etherscan list per address, 1,000 a page, block cursors; the last block of a full page is dropped and read again
import json,os,re,time,glob,urllib.request
K=os.environ['ETHERSCAN_API_KEY']; S='/home/user/workspace/repo/.amp/in/orb-backup/'
def g(act,a,sb,eb,pg=1):
    for i in range(30):
        try: r=json.load(urllib.request.urlopen(f'https://api.etherscan.io/v2/api?chainid=1&module=account&action={act}&address={a}&startblock={sb}&endblock={eb}&page={pg}&offset=1000&sort=asc&apikey={K}',timeout=60)); q=r['result']
        except Exception: time.sleep(2); continue
        if isinstance(q,list): time.sleep(.7); return q
        time.sleep(1.5)
    raise Exception((act,a,sb))
def full(act,a,eb,keep=None,cap=400):
    # a page under 1,000 rows can still have rows behind it: stop only when a call from the next block on comes back empty
    out=0; sb=0; short=0
    for _ in range(cap):
        q=g(act,a,sb,eb)
        if not q: return out,('short pages %d'%(short-1) if short>1 else '')
        lb=int(q[-1]['blockNumber'])
        if len(q)<900: out+=len(q); keep is not None and keep.extend(q); short+=1; sb=lb+1; continue
        if lb==int(q[0]['blockNumber']):   # one block fills a page
            p=1
            while True:
                z=g(act,a,lb,lb,p); out+=len(z); keep is not None and keep.extend(z); p+=1
                if not z or p>12: break
            sb=lb+1; continue
        w=[x for x in q if int(x['blockNumber'])<lb]; out+=len(w); keep is not None and keep.extend(w); sb=lb
    return out,'+'
if __name__=='__main__':
    L=[]; ad=lambda f:re.search(r'0x[0-9a-fA-F]{40}',open(f).read())
    for l in open('/home/user/workspace/rmat/holdings/holdings.tsv').read().split('\n')[1:]:
        if l: c=l.split('\t'); L.append(('holdings',c[0].lower(),int(c[1])))
    for f in glob.glob(S+'c1764/0x*.txt'): L.append(('rule1764',os.path.basename(f)[:-4].lower(),26438999))
    for f in glob.glob(S+'r41/brief-*.md'):
        p=os.path.basename(f)[6:14]; m=re.search('0x'+p+'[0-9a-fA-F]{32}',open(f).read(),re.I); 
        if m: L.append(('r41',m[0].lower(),26438999))
        else: print('NO ADDRESS',f)
    for l in open('extra.txt'): t,a=l.split(); L.append((t,a.lower(),26740000))
    R=json.load(open('rows.json')) if os.path.exists('rows.json') else {}
    print(len(L),'addresses')
    import concurrent.futures as cf,threading; lk=threading.Lock()
    ACT=dict(holdings=('tokentx','tokennfttx','token1155tx'),rule1764=('tokentx','tokennfttx','token1155tx'),r41=('tokentx','tokennfttx','token1155tx'),snd=('txlist',),one=('tokentx','txlist','txlistinternal'),c4338=('txlist','txlistinternal'))
    def job(x):
        t,a,b=x; k=f'{t}|{a}'
        if k in R: return
        v={act:full(act,a,b) for act in ACT[t]}
        with lk:
            R[k]=v; json.dump(R,open('rows.json','w')); m={x:z for x,z in v.items() if z[0]>=1000}
            if m: print(k,m,flush=True)
    with cf.ThreadPoolExecutor(1) as ex: list(ex.map(job,L))
    print('END')
