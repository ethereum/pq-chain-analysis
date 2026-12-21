---
id: contract-55d9eaac-fixed-gas-recovery
format: 2
title: Owner's Provable lottery with a fixed 3,000-gas proof check can never draw
status: confirmed
severity: CRITICAL
justification: The gas given to the proof check is a literal; the contract is no proxy and its owner has no setter
  for the check.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  code: decompiled
  code_url: code/0x20a5f2f41c12ebd286f0f52152a7e6800ad8a5327ad17dd8b1acf6261f6ffc85.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 18
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Withdraw the 0.01 ETH fee balance with 0x155dd5ee from the owner account, and redeploy with an all-gas proof
  check before opening rounds.
evidence_level: bytecode
checks:
- id: gas
  bytecode: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  has: 60808360006001610bb8f1
  says: a CALL to address 0x01 with a constant 3,000 (0x0bb8) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-other
  bytecode: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  has: 60015afa
  absent: true
  says: no all-gas STATICCALL to 0x01 elsewhere
  for:
  - evidence-1
  - justification
  - what
- id: ledger
  bytecode: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  has: 7fb956469c5c9b89840d55b43537e66a98dd4811ea0a27224272c2e5622911e8
  says: the code holds Provable's Ledger root public key, the fixed key of the random-number proof
  for:
  - what
- id: cb3
  selector: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  fn: __callback(bytes32,string,bytes)
  says: the contract takes Provable callbacks with a proof
  for:
  - what
- id: oar
  storage: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  slot: '0x0'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: the stored Provable resolver
  for:
  - what
- id: conn
  storage: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  slot: '0x1'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the stored Provable connector
  for:
  - what
- id: no-proxy
  storage: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - justification
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  is: '10000000000000000'
  says: 0.01 ETH held at the block
  for:
  - evidence-2
  - whose
- id: feepool
  storage: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  slot: '0x7'
  is: '0x000000000000000000000000000000000000000000000000002386f26fc10000'
  says: the owner's fee balance for oracle queries is 0.01 ETH, the whole balance
  for:
  - action
  - evidence-2
  - whose
- id: feeview
  call: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  data: '0x4d9b3735'
  is: '0x000000000000000000000000000000000000000000000000002386f26fc10000'
  says: the fee-balance view returns 0.01 ETH
  for:
  - whose
- id: roundtotal
  call: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  data: '0x90835848'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the current round holds no bets
  for:
  - evidence-2
  - whose
- id: addfee-plain
  call: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  data: '0xa26759cb'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot add to the fee balance (0xa26759cb)
  for:
  - whose
- id: bet-plain
  call: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  data: '0xfef5ae43'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: 'the bet function 0xfef5ae43 reverts at the block: no round is open'
  for:
  - evidence-2
  - what
- id: ownerstorage
  storage: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  slot: '0x5'
  is: '0x0000000000000000000000002debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  says: the stored owner
  for:
  - action
  - evidence-2
  - whose
- id: ownercode
  code: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: ownernonce
  nonce: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: 134
  says: the owner has sent transactions
  for:
  - notes
- id: start-owner
  call: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  data: '0xe66dde380000000000000000000000000000000000000000000000000000000000000001'
  from: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: 0x
  says: the owner can open a round with 0xe66dde38
  for:
  - what
- id: start-plain
  call: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  data: '0xe66dde380000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - notes
- id: wd-owner
  call: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  data: '0x155dd5ee000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: 0x
  says: the owner can withdraw the 0.01 ETH fee balance with 0x155dd5ee
  for:
  - action
  - evidence-2
  - whose
- id: wd-plain
  call: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  data: '0x155dd5ee000000000000000000000000000000000000000000000000002386f26fc10000'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
  for:
  - action
  - evidence-2
  - whose
- id: kill-owner
  call: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  data: '0x092a5cce'
  from: '0x2debcc06a6914a0dc75afa5925ef7a1cd7a984ce'
  is: 0x
  says: the owner can call 0x092a5cce, which refunds bets and self-destructs to the owner
  for:
  - notes
- id: kill-plain
  call: '0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e'
  data: '0x092a5cce'
  from: '0x1111111111111111111111111111111111111111'
  reverts: true
  says: another caller cannot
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
- who: r-55d9eaac, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Owner-run Provable lottery: each proof recovers with a fixed 3,000 gas, no update path, so under
    EIP-8151 it can never draw; no round open and no bets; the 0.01 ETH is the owner''s fee balance (withdrawable
    with 0x155dd5ee). Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x3284: the only call to 0x01 is CALL(3000); the SELFDESTRUCT is the owner's refund-and-destruct the card names; node checks hold"
  claims: "c8abc7996c2de0207545bdc5e36a313199ff7638582f4a530685f5925d696505"
related: []
---

## What happens

This lottery picks winners from Provable random numbers whose proofs get a fixed 3,000 gas for ecrecover; under EIP-8151 every proof fails, so no round can finish. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [Runtime code](https://etherscan.io/address/0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e#code) calls precompile 0x01 with a constant 3,000 gas.
- [The contract](https://etherscan.io/address/0x55d9eaac40b58bf19405fac6fbd84cf5e09cc91e#code) is idle at the block: no bets, and its 0.01 ETH is the owner's fee balance, which only the owner can withdraw.

## Reviewer notes

### Mechanism

Unverified. Slot 0 holds the Provable resolver, slot 1 the connector, slot 5 the owner. The owner funds oracle fees (0xa26759cb, owner only, kept in slot 7), opens a round (0xe66dde38), players bet with 0xfef5ae43, and the draw sends a randomDS query. Each callback (0x27dc297e, 0x38bbfa50) requires msg.sender == cbAddress() and then verifies the Ledger proof, whose recoveries all go through one CALL(0x0bb8, 0x01, ...), a constant 3,000 gas; there is no all-gas STATICCALL to 0x01. Under EIP-8151 that call fails and the proof is rejected, so no winner is paid; the decompiled callback re-queries a few times and then gives up (a lead, not checked). The owner can still refund the round's players (0xd53abe1b) or refund and self-destruct (0x092a5cce), and withdraw the fee balance (0x155dd5ee); since EIP-6780 the self-destruct only sends the ETH and leaves the code. At the block the round holds no bets, the bet function reverts, and the whole 0.01 ETH balance equals the fee balance in slot 7. No EIP-1967 slot and no setter for the gas, the proof check or the oracle.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no EIP-1967 slot; the owner's setters change fees, limits and oracle gas prices, not the proof check.
- Ruled out: a direct path past the recovery: the callbacks' only CALLER comparison is against the connector's cbAddress(); the other CALLER comparisons are the owner checks of settings, refunds and withdrawals.
- Ruled out: others' funds: the round holds no bets; the 0.01 ETH is the owner's fee balance.
- Ruled out: which Provable sender answered this contract: the dossier lists no recoveries, so the card keeps the two-known-senders sentence.
- Ruled out: the fixed Ledger key as its own issue: it is checked only inside this fixed-gas recovery; the fixed-signer row is not affected for that reason.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
