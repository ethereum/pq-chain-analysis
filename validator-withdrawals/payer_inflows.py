# who paid ETH into each account that paid stake: normal and internal transfers, whole life to 26,740,000
import os,json
os.chdir('/home/user/workspace/repo/.amp/in/orb-backup/drows'); exec(open('cnt.py').read().split("if __name__")[0]); os.chdir('../dpay')
Z=json.load(open('in.json')) if os.path.exists('in.json') else {}
for a in open('acc.txt').read().split():
    if a in Z: continue
    I=[]
    for k in('txlist','txlistinternal'):
        kp=[]; c=full(k,a,26740000,kp,60)
        for x in kp:
            if x['to'].lower()==a and int(x['value'])>0 and x.get('isError','0')=='0': I.append([int(x['blockNumber']),x['from'].lower(),int(x['value'])/1e18,k[6:]])
        print(a,k,c,len(I),flush=True)
    Z[a]=I; json.dump(Z,open('in.json','w'))
print('END')
