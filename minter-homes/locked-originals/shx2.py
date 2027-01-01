from shx import *
G='CD6VSKXB4HY2DWU7EP2PUIYTBJBJ36LDJXEZN4NSXFYF5YP37DDFX6NF'
print('----')
for c,n in((I,'its'),(G,'gateway')):
  for f in('owner','operator','paused','version','minimum_rotation_delay'): print(n,f,call(c,f))
tk='CCKCKCPHYVXQD4NECBFJTFSCU2AMSJGCNG4O6K4JVRE2BLPR7WNDBQIQ'
tm='CC7EVWQR256N5M35573KIQTWKFS22737KTL5JM6UQLZH3CWGHPUFDOFX'
print('tm owner',call(tm,'owner'))
print('its hub',call(I,'its_hub_address'),'gas',call(I,'gas_service'))
