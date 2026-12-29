from w21 import *
def up(w):
    q=int(get(w,'getThreshold()'),16);ks=K[:q];A=[addr(k) for k in ks]
    Z='0x'+'3'*40;Z2='0x'+'4'*40;nn=987654322
    h=bytes.fromhex(ec(w,'0x'+cd('getTransactionHash(address,uint256,bytes,uint8,uint256)',['address','uint256','bytes','uint8','uint256'],[Z,0,b'',1,nn]).hex())[2:])
    tx=cd('execTransaction(address,uint256,bytes,uint8,uint256,bytes)',['address','uint256','bytes','uint8','uint256','bytes'],[Z,0,b'',1,nn,b''.join(sign(k,h) for k in ks)])
    ov={w:{'stateDiff':{mp(a,1):one for a in A}},Z:{'code':'0x73'+Z2[2:]+'5f5500'},Z2:{'code':'0x602a5f5260205ff3'},X:{'code':seq([(w,tx)],(w,cd('getThreshold()',[],[])))}}
    r=ec(X,'0x00000000',ov);print(w,'after the vote the wallet answers from the new code:',r);return {'ov':ov,'r':r}
yaml.safe_dump({w:up(w) for w in('0x3715ebd8c61e77ac446f1fc6debc5dac65d2f40d','0xe7bfde727524f913118cb7756cde33af1ff29071','0x3f1ada2c5436c2ac2ef12ee486ca3bbeea21ba81')},open('/tmp/w9/nxvup.yaml','w'))
