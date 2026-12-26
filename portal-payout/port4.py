import re
s=open('port2.py').read(); s=re.sub(r"^P=\{.*$","P={'Boba':('0x7b02d13904d8e6e0f0efaf756ab14cb0ff21ee7e','0xdc1664458d2f0b6090bea60a8793a4e66c2f1c00'),'Zircuit':('0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1','0x386b76d9ca5f5fb150b6bfb35cf5379b22b26dd8')}",s,flags=re.M).replace("open('port.json','w')","open('port4.json','w')"); exec(s)
o=json.load(open('port_old.json')); o.update(json.load(open('port4.json'))); json.dump(o,open('port.json','w'))
