exec(open('red.py').read().split("T=[(1,")[0])
import collections
for c,a in((1,'0xd88611a629265c9af294ffdd2e7fa4546612273e'),(8453,'0xd88611a629265c9af294ffdd2e7fa4546612273e'),(1,'0x288741b45ad4042f7b124e38b53cec5e9cca0376'),(8453,'0x50ce4129ca261ccde4eb100c170843c2936bc11b'),(1,'0x06903ae134cca527742fe138a7cb97fe08322000'),(1,'0x2da17faf782ae884faf7db2208bbc66b6e085c22'),(1,'0x9b74d3bd96f54de689cffdeb27ee34f68dff086d'),(1,'0xc20d9413bb7c03cb147a5590960ddaf389afaaa4')):
    R=es(c,f'module=account&action=tokentx&contractaddress={a}&page=1&offset=999&sort=desc')
    if not isinstance(R,list): print(c,a[:10],str(R)[:100]);continue
    F=collections.Counter((x.get('functionName') or x.get('methodId') or '?')[:45] for x in R if x['to']=='0x'+'0'*40);print(c,a[:10],len(R),F.most_common(7))
