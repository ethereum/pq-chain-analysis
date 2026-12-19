---
id: etherflip-ffc08dd8-fixed-gas-recovery
format: 2
title: EtherFlip's fixed 3,000-gas recovery stops every flip from paying for good
status: confirmed
severity: CRITICAL
justification: The 3,000 gas is fixed in code, with no proxy and no setting that changes the proof type.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  name: EtherFlip
  code: verified
  code_url: https://etherscan.io/address/0xffc08dd84a66775e6236e0a80ee2f340e0042f8c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
value:
  usd: 44
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Stop bets with updateMaxBet(0), then top up and refund unpaid bets with refundTransfer: the balance is
  below one unpaid 0.05 ETH bet.'
evidence_level: source
checks:
- id: gas
  source: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  file: EtherFlip.sol
  line: 984
  has: ret := call(3000, 1, 0, size, 128, size, 32)
  says: the precompile gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: ver
  source: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  file: EtherFlip.sol
  line: 821
  has: if (address(sha3(pubkey)) == signer) return true;
  says: a proof signature counts only when the recovery returns the expected key
  for:
  - what
- id: key
  source: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  file: EtherFlip.sol
  line: 858
  has: sigok = verifySig(sha256(tosign3), sig3, LEDGERKEY);
  says: the fixed Ledger key is checked through the same recovery call
  for:
  - notes
- id: cb
  source: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  file: EtherFlip.sol
  line: 1095
  has: function __callback(bytes32 _queryId, string _result, bytes _proof) oraclize_randomDS_proofVerify(_queryId,
    _result, _proof) oraclizeAction {
  says: the oracle callback pays each flip, behind the proof check
  for:
  - evidence-2
  - what
- id: throw
  source: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  file: EtherFlip.sol
  line: 868
  has: if (proofVerified == false) throw;
  says: a failed Ledger proof reverts the callback
  for:
  - evidence-2
  - what
- id: bet
  source: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  file: EtherFlip.sol
  lines:
  - 1081
  - 1093
  has: playerAmount[queryId] = msg.value;
  says: the fallback takes bets between minBet and maxBet and books them per query
  for:
  - what
- id: setproof
  source: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  file: EtherFlip.sol
  lines:
  - 1078
  - 1086
  has: oraclize_setProof(proofType_Ledger);
  says: the proof type is always set to Ledger, in the constructor and on each bet
  for:
  - justification
- id: xfer
  source: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  file: EtherFlip.sol
  lines:
  - 1148
  - 1150
  has: if(!outboundAddress.send(amount)) throw;
  says: the owner can send ETH out without a signature
  for:
  - what
- id: refund
  source: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  file: EtherFlip.sol
  lines:
  - 1152
  - 1154
  has: outboundAddress.transfer(amount);
  says: the owner can refund a player
  for:
  - action
- id: setmax
  source: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  file: EtherFlip.sol
  lines:
  - 1120
  - 1122
  has: maxBet = updatedMaxBet * 1 wei;
  says: the owner sets maxBet
  for:
  - action
- id: owner
  call: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  fn: owner()(address)
  is: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  says: the owner
  for:
  - action
- id: ownercode
  code: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: ownernonce
  nonce: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: 228
  says: the owner has sent transactions
  for:
  - action
- id: withdraw
  call: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  fn: ownerTransferEther(address,uint256)()
  args:
  - '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  - '24181216097164450'
  from: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: ''
  says: a simulated withdrawal of the whole balance by the owner succeeds
  for:
  - what
- id: withdrawx
  call: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  fn: ownerTransferEther(address,uint256)()
  args:
  - '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  - '24181216097164450'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - what
- id: stop
  call: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  fn: updateMaxBet(uint256)()
  args:
  - '0'
  from: '0x165c74e3954817d007a2038bac8eaaed87c982fa'
  is: ''
  says: a simulated updateMaxBet(0) from the owner succeeds
  for:
  - action
- id: maxb
  call: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  fn: maxBet()(uint256)
  is: '10000000000000000'
  says: bets of 0.01 ETH are accepted at the block
  for:
  - notes
- id: minb
  call: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  fn: minBet()(uint256)
  is: '10000000000000000'
  says: the minimum bet is 0.01 ETH
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  is: '24181216097164450'
  says: ETH held at the block
  for:
  - action
  - whose
- id: no-proxy
  storage: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: snonce
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: the first known sender's transaction count at the block
  for:
  - what
- id: snonce12m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 12000000
  says: the same count at block 12,000,000
  for:
  - what
- id: s2nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: the second known sender's transaction count at the block
  for:
  - what
- id: s2nonce13m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63418
  at: 13000000
  says: the second sender's count at block 13,000,000 (2021-08-10)
  for:
  - what
- id: s2nonce14m
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  at: 14000000
  says: 'unchanged since block 14,000,000 (2022-01-13): silent since early 2022'
  for:
  - what
- id: unpaid-amt
  storage: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  slot: '0xf990faf1ea9be6c265bcc8f4e1fe80ea538213262818bb0ce5252647423a37c2'
  is: '0x00000000000000000000000000000000000000000000000000b1a2bc2ec50000'
  says: playerAmount for one never-paid query is 0.05 ETH, more than the whole contract balance
  for:
  - action
  - whose
- id: unpaid-player
  storage: '0xffc08dd84a66775e6236e0a80ee2f340e0042f8c'
  slot: '0x28d0ad8a84a651b7339731724e53a45f215e22987b424bb99de79ae81b745871'
  is: '0x000000000000000000000000693fc5aa7e607f705eb4d60a93a736e630401f05'
  says: that unpaid query's player is 0x693f...01f05, not the owner
  for:
  - action
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-ffc08dd8-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: EtherFlip: the proof check gives ecrecover a fixed 3,000 gas and every bet resets the proof type
    to Ledger, so every flip callback reverts under EIP-8151; Provable dormant. An unpaid 0.05 ETH bet exceeds the
    0.024181 ETH held; the owner must top up, then refund with refundTransfer: liveness, whose mixed. Re-rated MEDIUM
    to CRITICAL by the PQ-14 rule. The first refuter''s objection was applied by the author; a second round agreed.'
related: []
---

## What happens

EtherFlip pays flips in an Oraclize callback whose proof check gives ecrecover a fixed 3,000 gas; under EIP-8151 every callback reverts. The owner can still send ETH out. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [safer_ecrecover](https://etherscan.io/address/0xffc08dd84a66775e6236e0a80ee2f340e0042f8c#code) calls the precompile with a fixed 3,000 gas.
- [__callback](https://etherscan.io/address/0xffc08dd84a66775e6236e0a80ee2f340e0042f8c#code) reverts when the Ledger proof fails; only a passed proof pays a flip.

## Reviewer notes

### Mechanism

The fallback takes a bet between minBet and maxBet (both 0.01 ETH at the block), sets the Ledger proof type and sends a Provable random query. __callback (line 1095) runs the oraclize_randomDS_proofVerify modifier; the Ledger proof's signatures go through verifySig (line 821 compares the recovered address with the key), which calls safer_ecrecover: call(3000, 1, ...) at line 984. Under EIP-8151 a recovery costs up to 6,100 gas, the call fails, the proof does not verify and the modifier throws (line 868), so no flip is ever paid and the bet stays in the contract. The proof type is set to Ledger in the constructor and on every bet (lines 1078, 1086); the contract is not a proxy. The owner, an account with no code that has sent transactions, can withdraw the balance with ownerTransferEther (simulated) or refund players with refundTransfer, without a signature, and can stop bets with updateMaxBet. Storage still books an unpaid 0.05 ETH bet of player 0x693f...1f05, more than the 0.024181 ETH held, so refunds need the owner to top up.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: no proxy, the gas is a literal in safer_ecrecover, and every bet resets the proof type to Ledger.
- Ruled out: locked funds: the owner can withdraw the whole balance with ownerTransferEther (simulated) or refund with refundTransfer, without a signature; the balance alone does not cover the unpaid bets.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
