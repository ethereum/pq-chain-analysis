import json,os,time,urllib.request
from eth_abi import decode,encode
from eth_keys import keys as EK
from Crypto.Hash import keccak as KK
k=lambda b:KK.new(digest_bits=256,data=b).digest(); K=os.environ['ETHERSCAN_API_KEY']
api=lambda q:json.load(urllib.request.urlopen('https://api.etherscan.io/v2/api?chainid=1&'+q+'&apikey='+K,timeout=60))['result']
Q=['0x1a9a5e9cc31996de00d95e78dfa2adde310209a0','0x1d06b64b2b1ccc291e6f4a66fc803a7842de6429','0x3b18cc5d67a6a16b86dba241881a66d455f1d722','0xf13c1897b17ce3699fb136e2b5455d0f9eae67c7']; got={}
TH=k(b'SafeTx(address to,uint256 value,bytes data,uint8 operation,uint256 safeTxGas,uint256 baseGas,uint256 gasPrice,address gasToken,address refundReceiver,uint256 nonce)'); DT=k(b'EIP712Domain(uint256 chainId,address verifyingContract)')
for s in ['0xede9454f2acad4e4d046df11d2614acfbad85a43','0x65749a94741ce2a491b6cc7f886b769205c4ef13','0xe59d1adccee20dbb0cbd30b8c0cfcc87a04bbd5b','0x72c70f057e36d58f1ce17574ba10737ffdc7a4ac','0xc170c1686332e37613420bba168e80fe42476b26']:
    n=int(api(f'module=proxy&action=eth_call&to={s}&data=0xaffed0e0&tag=latest'),16); l=api(f'module=account&action=txlist&address={s}&startblock=0&endblock=99999999&page=1&offset=100&sort=desc'); print(s[:10],'nonce',n,'txs',len(l) if isinstance(l,list) else l,flush=True); ds=k(DT+encode(['uint256','address'],[1,s]))
    for x in l if isinstance(l,list) else []:
        if not x['input'].startswith('0x6a761202') or x['isError']!='0': continue
        a=decode(['address','uint256','bytes','uint8','uint256','uint256','uint256','address','address','bytes'],bytes.fromhex(x['input'][10:]))
        for q in range(n-1,max(-1,n-40),-1):
            h=k(b'\x19\x01'+ds+k(encode(['bytes32','address','uint256','bytes32','uint8','uint256','uint256','uint256','address','address','uint256'],[TH,a[0],a[1],k(a[2]),*a[3:9],q]))); hit=0
            for j in range(4):
                p=a[9][65*j:65*j+65]; v=p[64] if len(p)==65 else 0
                if v<27: continue
                m=h if v<=30 else k(b'\x19Ethereum Signed Message:\n32'+h); v=v-4 if v>30 else v
                try: o=EK.Signature(p[:64]+bytes([v-27])).recover_public_key_from_msg_hash(m).to_address()
                except Exception: continue
                if o in Q: got.setdefault(o,[]).append((x['hash'],int(x['blockNumber']))); hit=1
            if hit: break
    time.sleep(.3)
print({o:(len(v),v[-1]) for o,v in got.items()}); json.dump(got,open('ku.json','w'))
