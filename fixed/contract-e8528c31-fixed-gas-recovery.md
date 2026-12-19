---
id: contract-e8528c31-fixed-gas-recovery
format: 2
title: Random-number contract rejects every oracle proof once EIP-8151 is live
status: candidate
severity: CRITICAL
justification: 'No update path: the fixed gas makes the proof check fail for good under EIP-8151, whatever the contract
  holds then.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  code: decompiled
  code_url: code/0xb519de2d2cdd6dd27c7a92d3534ab64b57652b8f19ae11fce4d3d90d27dce42d.sol
  copies: 1
  upgradeable: 'no'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Move randomness requests to a new contract whose proof check gives the signature precompile enough gas;
  this one cannot change.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  has: 6001610bb8f1
  says: the deployed code calls the signature precompile at address 1 with a constant 3,000 (0x0bb8) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: connector
  bytecode: '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  has: 736f28b146804dba2d6f944c03528a8fdbc673df2c
  says: the code holds the Provable connector 0x6f28...df2c as a constant
  for:
  - what
- id: cb-sel
  selector: '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  fn: __callback(bytes32,string,bytes)
  says: the contract has the Provable proof callback
  for:
  - what
- id: update-sel
  selector: '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  fn: update()
  says: the contract has update(), which sends a random query
  for:
  - what
- id: answered
  logs: '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  topic: '0x88ba43bea5909be5fe990658de4d56cbd49145c551890d6b3fa443841e2702b8'
  from: 3809476
  to: 3809476
  count: 1
  says: in the block of the 2017 callback from sender 0x95bc...9631, the contract emitted newRandomNumber(bytes), so
    the callback ran to completion
  for:
  - evidence-2
  - what
- id: s-reg
  call: '0x6f28b146804dba2d6f944c03528a8fdbc673df2c'
  fn: cbAddress()(address)
  from: '0x95bc441962dff675075aeddd19655554ab2c9631'
  at: 3809476
  is: '0x95bc441962dff675075aeddd19655554ab2c9631'
  says: the connector registered 0x95bc...9631 as a callback sender then
  for:
  - evidence-2
  - what
- id: s-unreg
  call: '0x6f28b146804dba2d6f944c03528a8fdbc673df2c'
  fn: cbAddress()(address)
  from: '0x95bc441962dff675075aeddd19655554ab2c9631'
  is: '0x0000000000000000000000000000000000000000'
  says: it is not registered at the block
  for:
  - what
- id: s-idle
  nonce: '0x95bc441962dff675075aeddd19655554ab2c9631'
  is: 20
  at: 14000000
  says: that sender had sent 20 transactions by block 14,000,000
  for:
  - what
- id: s-idle-now
  nonce: '0x95bc441962dff675075aeddd19655554ab2c9631'
  is: 20
  says: it has sent none since
  for:
  - what
- id: s1-reg
  call: '0x6f28b146804dba2d6f944c03528a8fdbc673df2c'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  says: the connector still registers sender 0x2658...2d51 at the block
  for:
  - what
- id: connadmin
  storage: '0x6f28b146804dba2d6f944c03528a8fdbc673df2c'
  slot: '0x2'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code
  for:
  - what
- id: addcb
  selector: '0x6f28b146804dba2d6f944c03528a8fdbc673df2c'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
- id: no-proxy
  storage: '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - evidence-3
  - justification
- id: no-owner
  selector: '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - action
  - evidence-3
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  is: 2270070308044800
  says: the contract holds 0.00227 ETH
  for:
  - notes
- id: price
  call: '0x6f28b146804dba2d6f944c03528a8fdbc673df2c'
  fn: getPrice(string,uint256)(uint256)
  args:
  - random
  - 200000
  from: '0xe8528c3139b571c8a306c08c4a6861d47622b968'
  is: 4166357104315650
  says: one random query with 200,000 callback gas costs this contract 0.00417 ETH
  for:
  - notes
- id: s1-n6m
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 583906
  at: 6000000
  says: 0x2658...2d51 was still sending at block 6,000,000 (July 2018)
  for:
  - what
- id: s1-n6500k
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  at: 6500000
  says: it had sent its last transaction by block 6,500,000 (October 2018)
  for:
  - what
- id: s1-now
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: it has sent nothing since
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
- who: r-e8528c31-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified random-number contract: the oracle proof recovers with a fixed 3,000 gas, no owner
    or upgrade; its hard-coded older Oraclize connector 0x6f28...df2c still lists sender 0x2658...2d51, silent since
    2018; the sender that answered it in 2017 is no longer listed; the connector''s admin can register a sender
    (dormant). Re-rated MEDIUM to CRITICAL by the PQ-14 rule (candidate). The first refuter''s objection (the date)
    was applied; a second round agreed.'
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytes 6001610bb8f1 are its only call to 0x01, a literal 3,000 gas; no proxy, owner or upgrade selector; the 2017 callback emitted newRandomNumber(bytes) (logs check)."
  claims: "6bf2992a2033b7681a75353dd68829bdcdbd2c5414c5175bd542c66cd1a8364d"
related: []
---

## What happens

It takes Provable random numbers with a signed proof, checked by giving the signature precompile a fixed 3,000 gas, so EIP-8151 fails every proof. Its 2017 callback sender is deregistered; the one its connector still registers is silent since 2018, and the connector's admin can register one.

## Evidence

- The [deployed code](https://etherscan.io/address/0xe8528c3139b571c8a306c08c4a6861d47622b968#code) calls address 1 with a constant 3,000 gas, its only signature recovery.
- A [2017 callback](https://etherscan.io/tx/0x340f3ba8b6227816e69a22b379b4a297724380507869097b1138eb3b4fd5daa4) with a proof from sender 0x95bc...9631 went through.
- The [contract](https://etherscan.io/address/0xe8528c3139b571c8a306c08c4a6861d47622b968#code) has no owner and no upgrade function, so its code cannot change.

## Reviewer notes

### Mechanism

Unverified code with three functions: update() (payable) sends a Provable 'random' query with a Ledger proof to the connector 0x6f28...df2c, a constant in the code (no resolver lookup), with 200,000 callback gas, paid from the contract's balance. __callback(bytes32,string,bytes) compares CALLER with the connector's cbAddress() (offset 0x2ad, via the subroutine at 0x996 that calls 0xc281d19e on the connector), then verifies the proof. The proof check's signature verification calls address 1 with a constant gas of 0x0bb8 (offset 0x15e9, PUSH2 0x0bb8 CALL); it is the only call to address 1 in the code. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the call fails for every signature and the recovered address can never match the key in the proof. The sender that answered the 2017 callbacks, 0x95bc...9631, was registered at block 3,809,476 and is not today; the connector's registered sender 0x2658...2d51 has sent nothing since 2018 (nonce 584,553 already at block 6,500,000). The path is dormant, not closed for good: the connector's admin 0xa35f...61cb (no code) can register a sender with addCbAddress.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path: no EIP-1967 implementation, no upgradeTo and no owner() selector.
- Ruled out: funds locked: the code has no withdraw function; its 0.00227 ETH only pays query fees, before and after the change, and is below one query's price (0.00417 ETH).
- Ruled out: a second recovery path: the disassembly shows one call to address 1, the 3,000-gas one.
- Ruled out: a separate fixed-signer issue: the oracle keys are checked only inside this recovery; that row is not affected on its own.

### Questions

- Does a failed proof make __callback revert or return without emitting? Read from the bytecode only in part; the card does not depend on it.
- Whose is the 0.00227 ETH? No check shows who funded it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: the 2017 callback is backed by its log instead of its receipt status, which a pre-Byzantium receipt lacks (issue #225).
