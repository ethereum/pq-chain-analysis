import sys,re,glob,json,yaml,datetime
sys.path.insert(0,'/tmp/w8')
from act import rpc
files=sorted(glob.glob(sys.argv[1]))
cache=json.load(open('/tmp/w8/ncache.json')) if __import__('os').path.exists('/tmp/w8/ncache.json') else {}
def R(m,p):
    k=m+json.dumps(p)
    if k not in cache:
        try: cache[k]=rpc(m,p).get('result')
        except Exception as e: cache[k]=None
    return cache[k]
def ts(b):
    r=R('eth_getBlockByNumber',[hex(b),False]); return datetime.datetime.utcfromtimestamp(int(r['timestamp'],16)) if r else None
M='January February March April May June July August September October November December'.split()
for f in files:
    t=open(f).read(); _,fm,body=t.split('---',2); d=yaml.safe_load(fm)
    B=int(d['block']); txt=' '.join([d.get('title') or '',d.get('justification') or '',d.get('action') or '',body]+[str(c.get('says','')) for c in d.get('checks') or []])
    txt=re.sub(r'### History.*?(?=\n### |$)','',txt,flags=re.S); txt=re.sub(r'0x[0-9a-fA-F]{8,}','0xH',txt)
    facts={} # str-> source
    def add(v,s): facts.setdefault(v,set()).add(s)
    add(B,'pin')
    addrs={str(d['contract']['address']).lower()}
    if d['contract'].get('proxy_of'): addrs.add(str(d['contract']['proxy_of']).lower())
    addrs|=set(a.lower() for a in re.findall(r'0x[0-9a-fA-F]{40}(?![0-9a-fA-F])',t))
    dates=set(); blocks={B}; vals=set(); gas=set()
    txs=set(x.lower() for x in re.findall(r'0x[0-9a-fA-F]{64}(?![0-9a-fA-F])',t))
    for x in txs:
        r=R('eth_getTransactionByHash',[x])
        if r and r.get('blockNumber'):
            b=int(r['blockNumber'],16); blocks.add(b); w=ts(b); dates.add(w.date())
            vals.add(int(r['value'],16)/1e18); gas.add(int(r['gas'],16))
            q=R('eth_getTransactionReceipt',[x]); gas.add(int(q['gasUsed'],16))
            blocks|={int(q['blockNumber'],16)}
    for c in d.get('checks') or []:
        if 'logs' in c:
            blocks|={c.get('from'),c.get('to')}
            fl={'address':c['logs'],'topics':[c['topic']],'fromBlock':hex(int(c.get('from') or B)),'toBlock':hex(int(c.get('to') or B))}
            r=R('eth_getLogs',[fl]) if (int(c.get('to') or B)-int(c.get('from') or B))<400000 else None
            for l in (r or [])[:200]:
                b=int(l['blockNumber'],16); blocks.add(b)
                if len(r)<40: dates.add(ts(b).date())
        if c.get('at'): blocks.add(int(c['at'])); 
    sizes={}
    for a in addrs:
        code=R('eth_getCode',[a,hex(B)]) or '0x'; n=(len(code)-2)//2
        if n: sizes[n]=a
        bal=R('eth_getBalance',[a,hex(B)]); 
        if bal: vals.add(int(bal,16)/1e18)
    out=[]
    for m in re.finditer(r'(?<![\d.,])(\d{1,2}(?:,\d{3}){2})(?![,\d])',txt):
        n=int(m.group(1).replace(',',''))
        near=txt[max(0,m.start()-70):m.end()+70]
        if 1_000_000<n<26_900_000 and re.search(r'(?<![\d,])20(1\d|2\d)(?!\d)',near): out.append(('NEAR %s'%ts(n).date(),m))
    for m in re.finditer(r'(?<![\d.,])\d{1,2}(?:,\d{3}){2}(?![,\d])|(?<![\d.])(?:1\d|2[0-7]|[3-9])\d{6}(?![\d])',txt):
        n=int(m.group().replace(',',''))
        if 1_000_000<n<27_000_000 and n not in blocks: out.append(('BLOCK',m))
    for m in re.finditer(r'(\d{1,3}(?:,\d{3})*) bytes',txt):
        n=int(m.group(1).replace(',',''))
        if n not in sizes and n>64: out.append(('BYTES',m))
    for m in re.finditer(r'20[12]\d-\d\d-\d\d',txt):
        if m.group() not in {str(x) for x in dates}|{str(ts(B).date())}: out.append(('DATE',m))
    for m in re.finditer(r'(?:(\d{1,2}) )?('+'|'.join(M)+r')(?: (\d{1,2}),?)? (20\d\d)',txt):
        mo=M.index(m.group(2))+1; y=int(m.group(4)); dd=m.group(1) or m.group(3)
        if not any(x.year==y and x.month==mo and (not dd or x.day==int(dd)) for x in dates): out.append(('DATE',m))
    for m in re.finditer(r'(\d[\d,]*(?:\.\d+)?) (?:ETH|ether)\b',txt):
        s=m.group(1).replace(',',''); p=len(s.split('.')[1]) if '.' in s else 0
        if not any(abs(v-float(s))<=0.51*10**-p for v in vals): out.append(('ETH',m))
    for m in re.finditer(r'(?<![\d.,])\d{2,3},\d{3}(?![,\d])',txt):
        n=int(m.group().replace(',',''))
        if n not in gas and n not in sizes and n not in vals: out.append(('NUM',m))
    seen=set()
    for k,m in out:
        ctx=txt[max(0,m.start()-110):m.end()+70].replace('\n',' ')
        if (k,m.group()) in seen: continue
        seen.add((k,m.group())); print(f"{f.split('/')[-1][:46]} | {k} {m.group()} | {ctx}")
    json.dump(cache,open('/tmp/w8/ncache.json','w'))
