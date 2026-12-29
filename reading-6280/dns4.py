import sys; sys.path.insert(0,'/home/user/workspace/repo/.amp/in/orb-backup/d6132')
from eng import *
o={'block':26722000}; X='0x95123b1ec97df0d3c52c728ab38fbbb7a3ca6da6'; RT='0xab528d626ec275e3fad363ff1393a41f581c5897'
print(int(call(o,RT,'controllers(address)',[X]),16),kind(o,X))
for a in ('owner()','getThreshold()'):
    r=call(o,X,a); print(a,r)
    if ad(r) and a=='owner()': print(kind(o,ad(r)))
