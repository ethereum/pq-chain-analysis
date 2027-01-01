from stellar_sdk import SorobanServer,TransactionBuilder,Account,Keypair,scval,xdr,Network
S=SorobanServer('https://mainnet.sorobanrpc.com');K=Keypair.random()
def call(c,f,*a):
  tx=TransactionBuilder(Account(K.public_key,1),Network.PUBLIC_NETWORK_PASSPHRASE,100).append_invoke_contract_function_op(c,f,list(a)).set_timeout(300).build()
  r=S.simulate_transaction(tx)
  return scval.to_native(r.results[0].xdr) if r.results else r.error[:300]
I='CBDBMIOFHGWUFRYH3D3STI2DHBOWGDDBCRKQEUB4RGQEBVG74SEED6C6';T=scval.to_bytes(bytes.fromhex('91e104d86483f05635e0dbb3a9016677e00a7504572ea1890ca478eb8750bcfe'))
print('ledger',S.get_latest_ledger().sequence)
tk=call(I,'registered_token_address',T);print('token',tk);tm=call(I,'deployed_token_manager',T);print('tm',tm);print('type',call(I,'token_manager_type',T))
tk=getattr(tk,'address',tk);tm=getattr(tm,'address',tm)
print('name',call(tk,'name'),call(tk,'symbol'),'dec',call(tk,'decimals'));print('bal',call(tk,'balance',scval.to_address(tm)));print('admin',call(tk,'admin'))
print('flow',call(I,'flow_limit',T),'paused',call(I,'paused'),'trusted eth',call(I,'is_trusted_chain',scval.to_string('Ethereum')))
