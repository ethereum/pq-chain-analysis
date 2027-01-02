import subprocess,yaml,json,re
R='/home/user/workspace/repo';o=[]
fs=subprocess.run(['git','-C',R,'grep','-l','pattern: ["\']\?PQ-12\\b','origin/main','--','findings','triage'],capture_output=True,text=True).stdout.split()
print(len(fs))
pr=subprocess.Popen(['git','-C',R,'cat-file','--batch'],stdin=subprocess.PIPE,stdout=subprocess.PIPE)
for f in fs:
  pr.stdin.write((f+'\n').encode());pr.stdin.flush();n=int(pr.stdout.readline().split()[2]);t=pr.stdout.read(n).decode();pr.stdout.read(1)
  h=yaml.load(t[4:t.index('\n---\n')],Loader=yaml.CSafeLoader)
  o.append([h['id'],f.split(':')[1].split('/')[0],h['contract']['address'].lower(),int(h['block']),(h['value'] or {}).get('usd') or 0,bool(re.search('aave v4',t,re.I)),h['status'],(h['value'] or {}).get('whose'),bool(re.search('compound (v3|iii)|comet',t,re.I))])
json.dump(o,open('cnt2.json','w'));print(len(o),sum(x[5] for x in o),sum(x[8] for x in o),len({x[3] for x in o}))
