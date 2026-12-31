exec(open('stake.py').read())
d=json.load(open('../dval/safes.json'));T=json.load(open('../dval/todo.json'));PK=dict(l.split() for l in open('../dval/pk.txt'));B=hex(26738500)
for a,e,t,n,r,mine,c,o in T:
    if mine or c or o or r=='OK' or a[2:10]=='3262f13a': continue
    x=d[a]
    if a not in PK or not t: print('--',a,e,t,n,x['h'],a in PK); continue
    ow=[o for o,c in zip(x['ow'],x.get('kinds') or [0]*9) if c in (0,23)]
    done=''
    for nm,kd in (('safe',safe),('msw',msw)):
        for low in (False,True):
            try:
                R=[]
                for m in (t-1,t):
                    for w in ('exit','merge'):
                        _,_,res,want,q=ask(kd,a,B,w,PK[a],ow[:t],m,low); R.append(bool(res) and res[2:].lower()==want)
                if R==[False,False,True,True]: done=nm+(' +16 wei' if low else ''); break
            except Exception as ex: R=str(ex)[:80]; break
        if done: break
    print('OK' if done else 'NO',a,e,t,n,x['h'],done or R,flush=True)
