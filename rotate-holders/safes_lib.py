"""verdict(address, block): what the address is and whether it can act, following Safes through their owners."""
from node import *
C={}
SEN='0'*63+'1'
def burn(a): n=int(a,16); return n<2**20 or n==0xdead or a in('0x'+'dead'*10,'0x'+'f'*40,'0xdead000000000000000042069420694206942069')
def look(a,b):
    if (a,b) in C: return C[a,b]
    if burn(a): k=dict(t='burn')
    else:
        n,h=codes([a],b)[a]
        if n==0: k=dict(t='eoa')
        elif n==23 and h[:3]==b'\xef\x01\0': k=dict(t='7702')
        else:
            x=multi([(a,'e75235b8'),(a,'a0e67e2b'),(a,'cc2f8452'+SEN+f'{10:064x}')],b);k=dict(t='contract',n=n)
            try:
                th=decode(['uint256'],x[0][1])[0];ow=list(decode(['address[]'],x[1][1])[0])
                if x[0][0] and x[1][0] and th and ow:
                    k=dict(t='safe',th=th,own=ow)
                    try: k['mod']=list(decode(['address[]','address'],x[2][1])[0]) if x[2][0] else []
                    except Exception: k['mod']=[]
            except Exception: pass
    C[a,b]=k;return k
def can(a,b,p=()):
    k=look(a,b)
    if k['t']=='burn' or a in p: return False
    if k['t'] in('eoa','7702'): return True
    if k['t']=='safe':
        s=[]
        for o in k['own']:
            s.append(can(o,b,p+(a,)))
            if s.count(True)>=k['th']: return True
        return 'read' if len(s)-s.count(False)>=k['th'] or k['mod'] else False
    return 'read'
def verdict(a,b):
    k=look(a,b);c=can(a,b);d=k['t']+(f" {k['th']}/{len(k['own'])}" if k['t']=='safe' else f" {k['n']}" if k['t']=='contract' else '')
    return d+(' DEAD' if c is False else '' if c is True else ' ?')
