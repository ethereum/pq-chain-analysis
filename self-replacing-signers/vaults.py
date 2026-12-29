# python3 vaults.py code1.hex ...  (files with the runtime code as 0x hex)
import ai as aic,glob,sys
for f in sys.argv[1:]:
    b=bytes.fromhex(open(f).read().strip()[2:]);r=aic.run(b)
    print(f[-12:-4],'no-ec writers/callers:',{(f'{k:08x}' if isinstance(k,int) else k):sorted(v) for k,v in r.items() if 'ec' not in v and ({'call','sstore','CAP','lost','dc'}&v)}); print('   ec+call',[f'{k:08x}' for k,v in r.items() if {'ec','call'}<=v],'odd',[k for k,v in r.items() if {'CAP','lost','dc'}&v])
