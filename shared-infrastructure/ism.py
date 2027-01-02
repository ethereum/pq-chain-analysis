import json,re,collections,subprocess,yaml,io,tarfile
S=json.load(open('/tmp/sel.json'));D=json.load(open('/tmp/m79r2.json'))
L=[f for f in S['hyp'] if re.search(r'signer-quorum|multisig-ism-validators|hyperlane-multisig',f) and not(D[f]['owner'] and int(D[f]['owner'],16))]
d=subprocess.run(['git','archive','origin/main']+L,stdout=subprocess.PIPE).stdout
t=tarfile.open(fileobj=io.BytesIO(d));c=collections.Counter();bad=[]
for m in t:
    if not m.isfile(): continue
    s=t.extractfile(m).read().decode();y=yaml.load(s[4:].split('\n---\n',1)[0],Loader=yaml.CSafeLoader)
    ow=[];ism=[];oth=[]
    for k in y['checks']:
        if k.get('fn','').startswith(('owner()','proxyAdmin','admin()')): ow.append((str(k.get('call'))[:10],str(k.get('is'))))
    me=D[m.name]['a'][:10];ow=[(a,i) for a,i in ow if a!=me and i.startswith('0x')]
    z=[a for a,i in ow if int(i,16)<2**20 or i.endswith('dead')]
    c[(len(ow)>0,len(z))]+=1
    if not ow or z: bad.append((m.name[9:-3],len(ow),z,y['justification']))
print(len(L),c)
for b in bad[:30]: print(*b,sep=' | ')
