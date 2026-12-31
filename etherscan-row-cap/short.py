import sys;sys.path.insert(0,'/tmp/w14/fl')
from es import q
def pages(act,a,e=26738500):
    sb=0;out=[];sizes=[]
    while 1:
        r=q(module='account',action=act,address=a,startblock=sb,endblock=e,page=1,offset=1000,sort='asc');sizes.append(len(r))
        if not r: return out,sizes
        nb=int(r[-1]['blockNumber'])
        # the last block may be cut: keep it for the next page unless it fills the page or this is a repeat
        if len(r)>=900 and nb>sb: out+=[t for t in r if int(t['blockNumber'])<nb];sb=nb
        else: out+=r;sb=nb+1
if __name__=='__main__':
    for x in sys.argv[1:]:
        act,a=x.split(':');o,s=pages(act,a);print(a,act,len(o),s)
