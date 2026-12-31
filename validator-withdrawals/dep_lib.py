# Can six forged StakeWise oracle keys send a vault's unstaked ETH to a validator that pays somebody else?
import sys; sys.path.insert(0,'/tmp/cspec/tests/core/pyspec')
from lib import *
from eth_abi import encode
from eth_keys import keys as EK
from eth_consensus_specs.fulu import mainnet as S
from eth_consensus_specs.utils import bls
KP='0x6b5815467da09daa7dc83db21c9239d98bb487b5'; DC='0x00000000219ab540356cbb839cbe05303d7705fa'; ST='0x'+'22'*20; b32=lambda x:bytes.fromhex(x[2:])
k_=lambda b:keccak(b) if isinstance(b,bytes) else keccak(b.encode()); G=10**9
AC=b'\1'+bytes(11)+bytes.fromhex(ATT[2:])
def newkey(i):
    sk=1000+i; pk=S.BLSPubkey(bls.SkToPk(sk)); m=S.DepositMessage(pubkey=pk,withdrawal_credentials=S.Bytes32(AC),amount=S.Gwei(G)); r=S.compute_signing_root(m,S.compute_domain(S.DOMAIN_DEPOSIT)); return pk,bls.Sign(sk,r)
def droot(pk,cr,amt,sig): return bytes(S.hash_tree_root(S.DepositData(pubkey=pk,withdrawal_credentials=S.Bytes32(cr),amount=S.Gwei(amt),signature=S.BLSSignature(sig))))
f=Fork(BLK,8678); EV=[]
def note(r):
    for l in r.get('logs',[]):
        if l['address'].lower()==DC:
            d=bytes.fromhex(l['data'][2:]); g=lambda o,n:d[o:o+n]; q=[int.from_bytes(d[32*i:32*i+32],'big') for i in range(5)]
            EV.append(dict(pubkey=d[q[0]+32:q[0]+80],withdrawal_credentials=d[q[1]+32:q[1]+64],amount=int.from_bytes(d[q[2]+32:q[2]+40],'little'),signature=d[q[3]+32:q[3]+128]))

root=lambda:b32(f.sc(DC,'get_deposit_root()'))
def pre(i):
    pk,sg=newkey(i); x=f.tx(ATT,DC,cd('deposit(bytes,bytes,bytes,bytes32)',(bytes(pk),AC,bytes(sg),droot(pk,AC,G,sg))),value=10**18); assert x['ok'],why(x); note(x); return pk
def beacon(K):
    st=S.BeaconState(); st.slot=S.Slot(64); st.finalized_checkpoint.epoch=S.Epoch(2); st.fork.current_version=S.config.FULU_FORK_VERSION
    for i in range(64):
        st.validators.append(S.Validator(pubkey=S.BLSPubkey(i.to_bytes(48,'big')),withdrawal_credentials=S.Bytes32(b'\2'+bytes(31)),effective_balance=S.Gwei(2048*G),activation_epoch=S.Epoch(0),activation_eligibility_epoch=S.Epoch(0),exit_epoch=S.FAR_FUTURE_EPOCH,withdrawable_epoch=S.FAR_FUTURE_EPOCH)); st.balances.append(S.Gwei(2048*G)); st.previous_epoch_participation.append(S.ParticipationFlags(0)); st.current_epoch_participation.append(S.ParticipationFlags(0)); st.inactivity_scores.append(S.Uint64(0))
    ks={bytes(k) for _,k in K}
    ev=[e for e in EV if e['pubkey'] in ks]
    for e in ev: S.process_deposit_request(st,S.DepositRequest(pubkey=S.BLSPubkey(e['pubkey']),withdrawal_credentials=S.Bytes32(e['withdrawal_credentials']),amount=S.Gwei(e['amount']),signature=S.BLSSignature(e['signature']),index=S.Uint64(0)))
    while len(st.pending_deposits): S.process_pending_deposits(st)
    S.process_effective_balance_updates(st); pks=[bytes(x.pubkey) for x in st.validators]
    print('consensus spec, fork',S.fork,':',len(ev),'deposits for the attacker\'s keys')
    for n,pk in K:
        i=pks.index(bytes(pk)); q=st.validators[i]; print('   key funded by',n,': withdrawal address','the attacker\'s' if bytes(q.withdrawal_credentials)==AC else 'NOT the attacker\'s','balance',int(st.balances[i])/1e9,'ETH')
