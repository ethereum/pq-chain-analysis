from agg import *; import subprocess,glob
L=json.load(open('/tmp/dv/rel.json')); W='0xcd2eb13d6831d4602d80e5db9230a57596cdca63'
def cls(a):
    if a==TM: return 'pool'
    r=L.get(a)
    if isinstance(r,dict): return 'full' if r['ok'] else ('limit' if any(k.startswith(('0x6a526abb','0x5f713586')) for k in r['bad']) else 'gate')
    return 'none'
own=lambda a:O[a]['deleg'] if O[a]['deleg'] and int(O[a]['deleg'],16) else O[a]['owner']
print('class totals',{c:sum(val(a) for a in O if a not in POOL and cls(a)==c) for c in('full','pool','limit','gate','none')}, 'all',sum(val(a) for a in O if a not in POOL))
for d,A in sorted(R.items(),key=lambda y:-sum(val(a) for a in y[1])):
    f=[os.path.basename(x) for x in glob.glob('/home/user/wdv/findings/*'+d[2:10]+'*')] if (os:=__import__('os')) else 0
    v=[a for a in A if val(a)]; s=lambda c,q=None:sum(val(a) for a in v if cls(a) in c and (q is None or A[a]['req']==q))
    if not v and not f: continue
    print(f"{reg.get(d,'?')[:26]:26}|{d[2:10]}|n{len(v)}|req {s(('full','pool'),True)/1e6:.2f}|opt {s(('full','pool'),False)/1e6:.2f}|lim {s(('limit',))/1e6:.2f}|unsim {s(('gate','none'))/1e6:.2f}|own {len({own(a) for a in v})}|mink {min([A[a]['k'] for a in v] or [0])}|{f[:1]}")
