import sys; sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/d6132')
from eng import *
import datetime
o={'block':26722000}
C='0x2acbf518b3759f6e1fa163294eda55bf1d0ae051'; e=int(call(o,C,'expiration()'),16); print('exp',datetime.datetime.fromtimestamp(e,datetime.UTC)); w=ad(call(o,C,'owner()')); print(w,kind(o,w))
G='0x323a76393544d5ecca80cd6ef2a560c6a395b7e3'
for f in('name()','votingDelay()','votingPeriod()','proposalThreshold()'): print(f,call(o,G,f)[-64:])
BR='0x961a030ed67f52ab0589c6e0f41c9b50d16e3e12'; AC='0xefd488cad139eab30d63c7e16a286f6afe2f26eb'
A='0xe78ec9d71ab25a62821ae2f6473f4f628ed3afc0'; S='0x589198af132aa196866478677535ee2f343a945c'
r=test(o,A,[('setOracle(address)',[NEW])],S,(A,'oracle()',[])); print({k:r[k] for k in('ok','stranger','get')})
