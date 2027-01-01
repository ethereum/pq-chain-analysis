# unk.py ADDRESS…: each inflow whose owner the replay only assumed (a mint or payout the wallet asked for, with nothing it had put in before), largest first
import sys,os;sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)));import who as WW;from who import *
for a in sys.argv[1:]:
    a=a.lower();R=J(f'{G}R/{a[2:10]}.json');d=lst(a);price({z['contractAddress'] for z in d['tok']});H.UNK.clear();H.replay(a,d,set(R['tied']),'prop',BL)
    U=sorted(H.UNK,key=lambda z:-z[4]);print('==',a,'held',R['prop']['held'],'assumed',round(sum(z[4] for z in U)),'n',len(U))
    for b,h,p,t,v,s,_ in U[:6]: print('  ',b,h,'from',p,'token',t[:12],round(v),'owners',round(s,3) if s is not None else s,flush=True)
print('END')
