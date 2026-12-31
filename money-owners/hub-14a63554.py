exec(open('full_lists.py').read().split("if __name__")[0])
from collections import Counter
a='0x14a635549fc5d087d39a0cd1339345b8b8c6fdba'; E_=26732540; k=[]; full('tokentx',a,E_,k); S=('USDT','USDC','WETH','DAI','WBTC')
U=[x for x in k if x['tokenSymbol'] in S and int(x['value'])]; I=Counter(x['from'] for x in U if x['to']==a); O=Counter(x['to'] for x in U if x['from']==a)
print('rows',len(k),'of the five tokens',len(U),'payers',len(I),'payments in',sum(I.values()),'paid',len(O),dict(O),'both sides',set(I)&set(O),Counter(x['tokenSymbol'] for x in U))
t=[]; full('txlist',a,E_,t); i=[]; full('txlistinternal',a,E_,i); T=[x for x in t+i if x['isError']=='0' and int(x['value'])]; p={x['from'] for x in T if x['to']==a}; q={x['to'] for x in T if x['from']==a}; print('ETH payers',len(p),'paid in ETH',len(q),'both',p&q, 'ETH payer paid in tokens',p&set(O))
b='0xe978d95b437d75826aba2ed1a0bdb534f173e28c'; print('e978 payments', len([x for x in g('txlist',b,26000000,26438999) if x['isError']=='0' and x['input'][:10] in('0x0adcf464','0x98ad68a7')]))
