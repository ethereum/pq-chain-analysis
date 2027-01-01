import json
T=json.load(open('tok.json'));
def px(a,d=0):
    t=T.get(a)
    if not t: return None
    if t['px'] and (t['px'][1] or 0)>=.8: return t['px'][0]
    if d<3 and t['asset'] and t['cv'] and t['asset'] in T:
        p=px(t['asset'],d+1)
        if p: return p*t['cv']/10**T[t['asset']]['dec']
    return None
R=[]
for a,t in T.items():
    p=px(a)
    if p is None: continue
    v=t['sup']/10**t['dec']*p;R.append((v,a,t['sym'],p,t['src'],bool(t['px'] and (t['px'][1] or 0)>=.8)))
R.sort(reverse=True);json.dump(R,open('val.json','w'))
if __name__=='__main__':
    print(len(R),sum(v>=5e6 for v,*_ in R),sum(v>=3e6 for v,*_ in R))
    for v,a,s,p,src,l in R[:400]: print(f'{v/1e6:>12,.0f} {s[:14]:14} {p:<12.6g} {a[:10]} {",".join(src)} {"" if l else "4626"}')
