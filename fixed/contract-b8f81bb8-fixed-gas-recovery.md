---
id: contract-b8f81bb8-fixed-gas-recovery
format: 2
title: Oraclize random-number service's fixed-gas recovery stops every callback
status: candidate
severity: LOW
justification: The gas is fixed in code with no proxy, but the game's owner can switch its random-number contract.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  code: decompiled
  code_url: code/0x93d3900bc05d1a897c54221dd9bdf314adc6f2287a94af6b9b9a3fd78749c53e.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x2ed89ad3f8d914a2a886fd454d436af88fb7b53a'
value:
  usd: 86
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before EIP-8151 is live, call 0x9b4ecae4 on the game from its owner to point it at a random-number contract
  that gives ecrecover all gas.
evidence_level: bytecode
checks:
- id: gasbc
  bytecode: '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  has: 60006001610bb8f1
  says: the code calls precompile 0x01 with a constant 3,000 gas (PUSH2 0x0bb8, CALL)
  for:
  - evidence-1
  - justification
  - what
- id: proofreq
  bytecode: '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  has: 60ff1614151561082c57
  says: the callback continues only when the proof check returns zero
  for:
  - evidence-1
  - what
- id: proofmsg
  bytecode: '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  has: 50726f6f66204e4f5420736174697366696564
  says: otherwise it reverts with 'Proof NOT satisfied'
  for:
  - evidence-1
  - what
- id: ledger
  bytecode: '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the Ledger key is a constant in the code
  for:
  - what
- id: main
  storage: '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  slot: '0x8'
  is: '0x000000000000000000000000d05addbb1cbb76f1d4e1b45b7189eb9e3ef205d1'
  says: the contract allowed to request numbers is the game 0xd05a...05d1
  for:
  - what
- id: mainrand
  call: '0xd05addbb1cbb76f1d4e1b45b7189eb9e3ef205d1'
  data: '0x29db43fe'
  is: '0x000000000000000000000000b8f81bb88eebcd17155b98e2ae47327b1705496e'
  says: the game points at this contract for random numbers
  for:
  - what
- id: randslot
  storage: '0xd05addbb1cbb76f1d4e1b45b7189eb9e3ef205d1'
  slot: '0x1396'
  is: '0x000000000000000000000000b8f81bb88eebcd17155b98e2ae47327b1705496e'
  says: the game stores this contract in slot 0x1396
  for:
  - evidence-2
- id: setslot
  bytecode: '0xd05addbb1cbb76f1d4e1b45b7189eb9e3ef205d1'
  has: 5b8061139660006101000a8154
  says: the owner branch of 0x9b4ecae4 writes the random contract slot 0x1396
  for:
  - action
  - evidence-2
  - justification
- id: setrand
  call: '0xd05addbb1cbb76f1d4e1b45b7189eb9e3ef205d1'
  data: '0x9b4ecae4000000000000000000000000000000000000000000000000000000000000abcd'
  from: '0x2ed89ad3f8d914a2a886fd454d436af88fb7b53a'
  is: 0x
  says: a simulated 0x9b4ecae4 from the game's owner succeeds
  for:
  - action
  - evidence-2
  - justification
- id: setrandx
  call: '0xd05addbb1cbb76f1d4e1b45b7189eb9e3ef205d1'
  data: '0x9b4ecae4000000000000000000000000000000000000000000000000000000000000abcd'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: sender not the owner
  says: anyone else is refused
  for:
  - action
  - evidence-2
  - justification
- id: mowner
  storage: '0xd05addbb1cbb76f1d4e1b45b7189eb9e3ef205d1'
  slot: '0x1392'
  is: '0x0000000000000000000000002ed89ad3f8d914a2a886fd454d436af88fb7b53a'
  says: the game's owner is 0x2ed8...b53a
  for:
  - action
  - justification
- id: rowner
  storage: '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  slot: '0x7'
  is: '0x0000000000000000000000002ed89ad3f8d914a2a886fd454d436af88fb7b53a'
  says: this contract's owner is the same account
  for:
  - whose
- id: ownercode
  code: '0x2ed89ad3f8d914a2a886fd454d436af88fb7b53a'
  is: empty
  says: the owner is an account with no code
  for:
  - justification
- id: ownernonce
  nonce: '0x2ed89ad3f8d914a2a886fd454d436af88fb7b53a'
  is: 7
  says: the owner has sent transactions
  for:
  - justification
- id: wd
  call: '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  data: '0x3ccfd60b'
  from: '0x2ed89ad3f8d914a2a886fd454d436af88fb7b53a'
  is: 0x
  says: a simulated withdrawal (0x3ccfd60b) by the owner succeeds
  for:
  - whose
- id: wdx
  call: '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  data: '0x3ccfd60b'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: sender is not the owner
  says: anyone else is refused
  for:
  - whose
- id: no-proxy
  storage: '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb8f81bb88eebcd17155b98e2ae47327b1705496e'
  is: '47500000000000000'
  says: ETH held at the block
  for:
  - notes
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
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b8f81bb8, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Unverified random-number contract: every callback reverts under EIP-8151 (fixed 3,000-gas recovery);
    the game 0xd05a... using it can be repointed to another random-number contract by its live owner with 0x9b4ecae4:
    an update path, LOW by the PQ-14 rule; only the owner withdraws (whose operator). Re-rated MEDIUM to LOW. Refuter
    agreed.'
related: []
---

## What happens

This contract serves Oraclize random numbers to the game at 0xd05a...05d1; its Ledger proof check gives ecrecover a fixed 3,000 gas, so under EIP-8151 every callback reverts. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Its bytecode](https://etherscan.io/address/0xb8f81bb88eebcd17155b98e2ae47327b1705496e#code) calls precompile 0x01 with a constant 3,000 gas and reverts when the proof fails.
- [The game](https://etherscan.io/address/0xd05addbb1cbb76f1d4e1b45b7189eb9e3ef205d1#code) lets its owner replace the random-number contract.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompilation. choose (0xa8babdd5) accepts requests only from mainContractAddress (slot 8, the game 0xd05a...05d1) and sends a Provable random query. The callbacks (0x27dc297e, 0x38bbfa50) check the Provable sender, then require the proof check to return zero, else revert 'Proof NOT satisfied' (offset 0x7b4). The Ledger proof's recoveries go through one CALL to 0x01 with PUSH2 0x0bb8 (3,000 gas, offset 0x4331). Under EIP-8151 that call fails, the proof fails and every callback reverts. No proxy and no setter changes the gas; 0xcc14bb48 sets only delay, byte count and callback gas. The game 0xd05a...05d1 holds this contract in slot 0x1396; its 0x9b4ecae4 (owner check against slot 0x1392 at offset 0x2748, jump to 0x280e, a JUMPDEST) writes a new address there, and its owner is an account with no code that has sent transactions, so the game can switch to a source without the fixed gas. The balance leaves through 0x3ccfd60b (owner only, a 2,300-gas transfer) or selfdestruct (0x41c0e1b5), which since EIP-6780 sends the ETH but keeps the code. The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: locked funds: the owner can withdraw the balance with 0x3ccfd60b (simulated) without a signature.
- Ruled out: the fixed Ledger key (row fixed-signer on this address): it is checked through the same fixed-gas call, so it is covered by this card.
- Ruled out: The callback path is dormant, not closed for good: the connector's admin can register a callback sender again.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
