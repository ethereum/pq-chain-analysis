# which owners' public keys their signatures in the Safe's own transactions reveal
import json,os,time,urllib.request
from eth_abi import decode,encode
from eth_keys import keys as EK
from Crypto.Hash import keccak as KK
k=lambda b:KK.new(digest_bits=256,data=b).digest()
X=json.load(open('x.json')); I=json.load(open('../dpow/nest.json'))['I']; K=os.environ['ETHERSCAN_API_KEY']; R={}
TH=k(b'SafeTx(address to,uint256 value,bytes data,uint8 operation,uint256 safeTxGas,uint256 baseGas,uint256 gasPrice,address gasToken,address refundReceiver,uint256 nonce)'); DT=k(b'EIP712Domain(uint256 chainId,address verifyingContract)')
if os.path.exists('keys.json'): R=json.load(open('keys.json'))
import sys
for s in [z for z in X if z!='nonces' and (len(sys.argv)<2 or z[2:10] in sys.argv[1:])]:
    for t in range(6):
        l=json.load(urllib.request.urlopen(f'https://api.etherscan.io/v2/api?chainid=1&module=account&action=txlist&address={s}&startblock=0&endblock=26740000&page=1&offset=120&sort=desc&apikey={K}',timeout=60))['result']
        if isinstance(l,list): break
        time.sleep(1.5)
    ow=set(I[s][1]); ds=k(DT+encode(['uint256','address'],[1,s])); n=X[s]['nonce']; got={}
    for x in l:
        if x['to'].lower()!=s or not x['input'].startswith('0x6a761202') or x['isError']!='0': continue
        a=decode(['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address','bytes'],bytes.fromhex(x['input'][10:])); sg=a[9]
        for q in range(max(0,n-1),max(-1,n-14),-1):
            h=k(b'\x19\x01'+ds+k(encode(['bytes32','address','uint256','bytes32','uint8','uint256','uint256','uint256','address','address','uint256'],[TH,a[0],a[1],k(a[2]),*a[3:9],q]))); hit=[]
            for j in range(I[s][0]):
                p=sg[65*j:65*j+65]
                if len(p)<65 or p[64]<27: continue
                v=p[64]; m=h if v<=30 else k(b'\x19Ethereum Signed Message:\n32'+h); v=v-4 if v>30 else v
                try: o=EK.Signature(p[:64]+bytes([v-27])).recover_public_key_from_msg_hash(m).to_address()
                except Exception: continue
                if o in ow: hit.append(o)
            if hit:
                n=q
                for o in hit: got.setdefault(o,x['hash'])
                break
    R[s]=got; json.dump(R,open("keys.json","w")); ex={o for o in ow if o not in I and (o in got or X['nonces'].get(o,0)>0)}; pl=[o for o in ow if o not in I]
    print(s[:10],'need',I[s][0],'plain',len(pl),'known public key',len(ex),'by signature',len(got),flush=True); time.sleep(.3)
json.dump(R,open('keys.json','w'))
