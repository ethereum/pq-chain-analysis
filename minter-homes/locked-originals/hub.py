import json,base64,urllib.request
HUB='axelar1aqcj54lzz0rk22gvqgcn8fr5tx4rzwdv5wv5j9dmnacgefvd7wzsy2j2mr'
L=['https://lcd-axelar.imperator.co','https://axelar-api.polkachu.com','https://axelar-rest.publicnode.com','https://rest.lavenderfive.com:443/axelar']
def q(m):
  e=None
  for l in L:
    try:
      r=urllib.request.Request(f'{l}/cosmwasm/wasm/v1/contract/{HUB}/smart/'+base64.b64encode(json.dumps(m).encode()).decode(),headers={'user-agent':'x'});return json.load(urllib.request.urlopen(r,timeout=12))['data']
    except Exception as x: e=str(x)+(x.read().decode()[:200] if hasattr(x,'read') else '')
  return e
T={'SHX':'91e104d86483f05635e0dbb3a9016677e00a7504572ea1890ca478eb8750bcfe','AI':'4eed4be1acf5e047f86fed1d359d4767bb2569b42c9aac71e91d27efc56b8815'}
if __name__=='__main__':
 for s,t in T.items():
  print(s,'config',q({'token_config':{'token_id':t}}))
  for c in ['Ethereum','Polygon','Avalanche','stellar','solana','base','binance','polygon','avalanche','arbitrum','optimism','hyperliquid','sui','xrpl','blast','linea','mantle','fantom','scroll']:
    r=q({'token_instance':{'chain':c,'token_id':t}})
    if r: print(' ',c,str(r)[:200])
 for c in ('Ethereum',): print('SHX',c,q({'token_instance':{'chain':c,'token_id':T['SHX']}}),q({'its_chain':{'chain':c}}))
