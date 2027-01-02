import hashlib,json,base64,urllib.request
AL='123456789ABCDEFGHJKLMNPQRSTUVWXYZabcdefghijkmnopqrstuvwxyz'
def b58(b):
    n=int.from_bytes(b,'big');s=''
    while n:n,r=divmod(n,58);s=AL[r]+s
    return '1'*(len(b)-len(b.lstrip(b'\0')))+s
p=2**255-19;d=(-121665*pow(121666,p-2,p))%p
def on(b):
    y=int.from_bytes(b,'little')&((1<<255)-1)
    if y>=p:return False
    u=(y*y-1)%p;v=(d*y*y+1)%p;x2=u*pow(v,p-2,p)%p
    return x2==0 or pow(x2,(p-1)//2,p)==1
def pda(seeds,prog):
    for bump in range(255,-1,-1):
        h=hashlib.sha256(b''.join(seeds)+bytes([bump])+prog+b'ProgramDerivedAddress').digest()
        if not on(h):return h
def r(m,ps):return json.load(urllib.request.urlopen(urllib.request.Request('https://api.mainnet-beta.solana.com',json.dumps({'jsonrpc':'2.0','id':1,'method':m,'params':ps}).encode(),{'content-type':'application/json','user-agent':'x'}),timeout=20))
import subprocess
out=subprocess.run(['cast','call','0x164be303480f542336be0bbe0432a13b85e6fd1b','getPeer(uint16)((bytes32,uint8))','1','--block','26740000','--rpc-url','http://127.0.0.1:8546/v4'],capture_output=True,text=True).stdout
prog=bytes.fromhex(out.split(',')[0].strip('(').strip()[2:]);print('program',b58(prog))
for cand in (prog,):
    c=pda([b'config'],cand);a=r('getAccountInfo',[b58(c),{'encoding':'base64'}]);print('config',b58(c),a['result']['context'],bool(a['result']['value']))
    if a['result']['value']:
        D=base64.b64decode(a['result']['value']['data'][0]);i=9+32;i+=33 if D[i] else 1;mint=D[i:i+32];i+=32;tp=D[i:i+32];i+=32;mode=D[i];print('mint',b58(mint),'mode byte',mode,'(0 burning, 1 locking)',D[i:i+40].hex());print(r('getTokenSupply',[b58(mint)])['result']['value']['uiAmountString'])
    else:print(r('getAccountInfo',[b58(cand),{'encoding':'base64','dataSlice':{'offset':0,'length':40}}])['result'])
j=i+1+2+1+1+16+1;cus=D[j:j+32];print('custody',b58(cus));z=r('getTokenAccountBalance',[b58(cus)]);print(z.get('result') or z)
m=r('getAccountInfo',[b58(mint),{'encoding':'jsonParsed'}])['result']['value'];inf=m['data']['parsed']['info'];print('mint authority',inf['mintAuthority'],'token_authority pda',b58(pda([b'token_authority'],prog)))
