import sys,json,base64,urllib.request;sys.path.insert(0,'.')
from hub import get,A,N,H
from cosmpy.protos.cosmwasm.wasm.v1.tx_pb2 import MsgExecuteContract
from cosmpy.protos.cosmos.tx.v1beta1.tx_pb2 import TxBody,AuthInfo,SignerInfo,ModeInfo,Fee,TxRaw
from cosmpy.protos.cosmos.crypto.secp256k1.keys_pb2 import PubKey
from google.protobuf.any_pb2 import Any
CW='cosmos12gsv9tmjhhg86wg9fnd9cnju28jx3fxva9cn8dh9meketkfxxajqmg3exz'
q=lambda m:base64.b64encode(json.dumps(m).encode()).decode()
sm=lambda c,m:get(f'/cosmwasm/wasm/v1/contract/{c}/smart/'+q(m))
def sim(snd,msgs):
    acc=get(f'/cosmos/auth/v1beta1/accounts/{snd}')['account'];seq=int(acc.get('sequence',0))
    b=TxBody()
    for c,m in msgs:
        x=MsgExecuteContract(sender=snd,contract=c,msg=json.dumps(m).encode());a=Any();a.Pack(x,type_url_prefix='/');b.messages.append(a)
    pk=Any()
    if acc.get('pub_key'): pk.Pack(PubKey(key=base64.b64decode(acc['pub_key']['key'])),type_url_prefix='/')
    si=SignerInfo(public_key=pk,mode_info=ModeInfo(single=ModeInfo.Single(mode=1)),sequence=seq)
    raw=TxRaw(body_bytes=b.SerializeToString(),auth_info_bytes=AuthInfo(signer_infos=[si],fee=Fee(gas_limit=2000000)).SerializeToString(),signatures=[b'\0'*64]).SerializeToString()
    for u in ('https://cosmos-rest.publicnode.com','https://cosmos-api.polkachu.com'):
        try: return json.load(urllib.request.urlopen(urllib.request.Request(u+'/cosmos/tx/v1beta1/simulate',json.dumps({'tx_bytes':base64.b64encode(raw).decode()}).encode(),H),timeout=30))
        except urllib.error.HTTPError as e: err=e.read().decode()[:500]
        except Exception as e: err=str(e)
    return {'ERR':err}
