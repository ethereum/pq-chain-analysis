import json,pickle,re,collections,sys
D='/home/user/workspace/repo/.amp/in/orb-backup/downers/'; O='/home/user/workspace/repo/.amp/in/orb-backup/dpow/'
H=json.load(open(D+'hold.json')); G=json.load(open(D+'graph2.json')); E=json.load(open(D+'edges.json')); CD=pickle.load(open(D+'code2.pkl','rb')); IM={**json.load(open(D+'im0.json')),**json.load(open(D+'im.json'))}; T={x[1]:x for x in json.load(open(D+'top.json'))}
import os
X=json.load(open(O+'reread.json')) if os.path.exists(O+'reread.json') else {}
V={a:sum(x for _,x in t) for a,t in H.items()}
GT={'8da5cb5b':'owner','f851a440':'admin','893d20e8':'owner','5aa6e675':'governance','0c340a24':'governor','bf7e214f':'authority','f77c4791':'controller','d33219b4':'timelock','4162169f':'dao','d4aae0c4':'kernel','3e47158c':'proxy admin','6e9960c3':'admin','84ef8ffc':'default admin','025313a2':'proxy owner','570ca735':'operator'}
SL={'slotS1':'proxy admin','slotS2':'beacon','slotS4':'proxy admin','slotS5':'owner'}
RO={'0x00000000':'default admin role','0x5f58e3a2':'timelock admin role','0x189ab7a9':'upgrader role','0xb09aa5ae':'proposer role','0x9f2df0fe':'minter role'}
safe=collections.defaultdict(list); role=collections.defaultdict(list)
for a,o,h in E:
    if h=='safe-owner': safe[a].append(o)
    elif h.startswith('role') and h[5:] in RO: role[a].append((o,RO[h[5:]]))
def up(a):
    out={}
    for b,l in {**G.get(a,{}),**X.get(a,{})}.items():
        p=GT.get(l[3:]) if l.startswith('get') else SL.get(l)
        if p and p not in('operator','controller') and int(b,16)>2**120: out[b]=p
    for o,r in role.get(a,[]): out.setdefault(o,r)
    return out
if __name__=='__main__':
    tg=[a for a,v in V.items() if v>=1e7]; print('targets',len(tg),'of them Safes',sum(a in safe for a in tg)); tg=[a for a in tg if a not in safe]
    seen=set(); emp=set(); st=[(a,0) for a in tg]
    while st:
        a,d=st.pop()
        if a in seen or a in safe: continue
        seen.add(a)
        if a not in G or not G[a]: emp.add(a)
        if d<6: st+=[(b,d+1) for b in up(a)]
    print('contracts on the way',len(seen),'never read or empty',len(emp),'targets among them',len(emp&set(tg)),'no controller',sum(not up(a) for a in tg))
    json.dump(sorted(a for a in seen if not up(a)),open(O+'again.json','w')); print('to read again',sum(not up(a) for a in seen))
