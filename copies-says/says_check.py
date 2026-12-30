# says_check.py BASE HEAD : every changed file of HEAD against BASE: which lines differ, and that each is a `says:` line
import subprocess,sys,collections,re
G=lambda *a:subprocess.run(['git',*a],capture_output=True,text=True).stdout
d=G('diff','-U0','--no-renames',sys.argv[1],sys.argv[2]);C=collections.Counter();bad=[];f=None;per={}
for l in d.split('\n'):
    if l.startswith('diff --git'): f=l.split(' b/')[1];per[f]=[[],[]]
    elif l.startswith(('+++','---','@@','index','new file','deleted','rename')): 
        if l.startswith(('new file','deleted','rename')): bad.append((f,l))
    elif l[:1] in '+-' and l: per[f][l[0]=='+'].append(l[1:])
for f,(a,b) in per.items():
    ok=len(a)==len(b)==2 and a==['  says: 0xa168e54d… is a stored key','  says: 0xecca2883… is a stored key'] and all(re.fullmatch(r'  says: 0x[0-9a-f]{8}… is a stored key',x) for x in b)
    C[(len(a),len(b))]+=1
    if not ok: bad.append((f,a,b))
    t=G('show',f'{sys.argv[2]}:{f}') if len(sys.argv)>3 else ''
    if t:
        s=re.findall(r"slot: '0x0{24}([0-9a-f]{40})'",t)
        if [x[8:18] for x in b]!=['0x'+x[:8] for x in s[:2]]: bad.append((f,'not its own slots'))
print(len(per),'files;','lines removed and added per file:',dict(C),';',len(bad),'files with any other change',bad[:3])
