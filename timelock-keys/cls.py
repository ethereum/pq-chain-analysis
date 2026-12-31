import json,re,subprocess,collections
T=json.load(open('/tmp/w14/tl/T.json'));rows={r[1].split('/')[1][:-3]:r for r in json.load(open('/tmp/w14/tl_rows.json'))}
g=lambda *a:subprocess.run(['git',*a],capture_output=True,text=True,cwd='/home/user/workspace/repo').stdout
M={'0x055e84e7':(3,'1 day'),'0x44835bbb':(4,'3 h'),'0xd829f278':(4,'1 day'),'0x70a64840':(4,'5 days'),'0x8488dd29':(1,'7 days'),'0x916b6301':(1,'2 days'),'0x99d3cf6a':(1,'2 days'),'0xd2160ad3':(4,'2 days'),'0xc26016f1':(6,'3 days'),'0x4b75fa2a':(2,'2 days'),'0x469f45d0':(3,'1 day'),'0xa72f2eac':(2,'1 day'),'0xc07c5b10':(2,'1 day'),'0x518ada72':(3,'2 days'),'0x45828180':(4,'1 day'),'0xe9d09b2f':(3,'7 days'),'0x67861f1e':(3,'2 days'),'0xef146245':(5,'3 days'),'0x9f26d4c9':(6,'10 days'),'0xe8dc0fab':(5,'1 day'),'0x0cd4c0f2':(3,'none'),'0xfe43c3a0':(None,''),'0x057f9151':(2,'3 days'),'0xe21ec034':(2,'2 days')}
W={1:r'one key|single key|plain key|1[- ]of[- ]1',2:r'two (?:signatures|of|owner|approvals)|2[- ]of|2 of',3:r'three (?:signatures|of|owner|approvals)|3[- ]of|3 of|3 signatures',4:r'four (?:signatures|of|owner|approvals)|4[- ]of|4 of',5:r'five (?:signatures|of|owner|forged owner)|5[- ]of|5 of',6:r'six (?:signatures|of)|6[- ]of|needs 6|6 of'}
D={}
for a,t in T.items():
    if t['delay']>10**9: continue
    for c in t['cards']: D.setdefault(c,set()).add(a[:10])
print('cards with a real timelock',len(D),collections.Counter((rows[c][2]) for c in D),'fluid',sum(any(x=='0x2386dc45' for x in v) for v in D.values()),'timelocks',sum(t['delay']<10**9 for t in T.values()))
for tl,(n,w) in M.items():
    if n is None: continue
    for c in sorted(x for x in D if tl in D[x]):
        s=g('show','origin/main:'+rows[c][1]);b=s[s.index('\n## What'):].split('### History')[0]
        S=[x for x in re.split(r'(?<=[.;])\s+|\n',b) if re.search(r'(?i)timelock|propos|admin|owner|safe|multisig',x)]
        num=[x for x in S if re.search('(?i)'+W[n],x)];wait=[x for x in S if re.search(r'(?i)day|hour|delay|seconds|wait',x)]
        print(tl,n,w,c[:54],rows[c][4],rows[c][3][:4],rows[c][5],'NUMBER' if num else 'no number','WAIT' if wait else 'no wait','|',(num[0][:110] if num else ''))
