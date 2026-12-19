---
id: contract-a7131541-fixed-gas-recovery
format: 2
title: A Teambrella-style wallet's fixed-gas recovery stops payouts after EIP-8151
status: candidate
severity: CRITICAL
justification: The runtime code calls the precompile with a literal 3,000 gas, and the wallet has no proxy or upgrade
  path.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa713154186c6c6d351ac653fe9c048724043339e'
  code: decompiled
  code_url: code/0x05552c3852a4b6cca3e1f3113cacd24b5f2bc23844a4d533379f7a26e4ea93ad.sol
  copies: 84
  family: 2804e3b9ef22ec4c7e0fd883066d94c4
  upgradeable: 'no'
  name: null
value:
  usd: 0
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: Pay out with transfer before EIP-8151; afterwards only a disband (three cosigners approve, the owner calls
  disbandTo) moves the ETH.
evidence_level: bytecode
checks:
- id: gasbytes
  bytecode: '0xa713154186c6c6d351ac653fe9c048724043339e'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: s-transfer
  selector: '0xa713154186c6c6d351ac653fe9c048724043339e'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: the wallet has transfer, its cosigner-signed payout
  for:
  - action
  - evidence-2
  - what
- id: s-change
  selector: '0xa713154186c6c6d351ac653fe9c048724043339e'
  fn: changeAllCosigners(uint256,address[],uint256[3],bytes,bytes,bytes)
  says: the wallet has changeAllCosigners, its cosigner-signed key change
  for:
  - evidence-2
  - what
- id: s-approve
  selector: '0xa713154186c6c6d351ac653fe9c048724043339e'
  fn: approveDisband()
  says: approveDisband takes no argument, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: s-disband
  selector: '0xa713154186c6c6d351ac653fe9c048724043339e'
  fn: disbandTo(address)
  says: disbandTo takes only the destination, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0xa713154186c6c6d351ac653fe9c048724043339e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0xa713154186c6c6d351ac653fe9c048724043339e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0xa713154186c6c6d351ac653fe9c048724043339e'
  slot: '0x2'
  is: '0x000000000000000000000000c9cc23392df7ddf6f2802dbf3231168f5472db13'
  says: the wallet's owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0xc9cc23392df7ddf6f2802dbf3231168f5472db13'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ncos
  storage: '0xa713154186c6c6d351ac653fe9c048724043339e'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0xa713154186c6c6d351ac653fe9c048724043339e'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: appr-ok
  call: '0xa713154186c6c6d351ac653fe9c048724043339e'
  data: '0x3bf2b4cd'
  from: '0xff8ce3af944da618fbbaf54b08cb01c30dbade3e'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - action
  - what
- id: disband-needs
  call: '0xa713154186c6c6d351ac653fe9c048724043339e'
  fn: disbandTo(address)
  args:
  - '0xc9cc23392df7ddf6f2802dbf3231168f5472db13'
  from: '0xc9cc23392df7ddf6f2802dbf3231168f5472db13'
  reverts: true
  says: the owner's disbandTo reverts while too few cosigners have approved
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa713154186c6c6d351ac653fe9c048724043339e'
  is: '2000000000'
  says: 'ETH held at the block: 0.000000002 ETH'
  for:
  - what
- id: no-tr2
  selector: '0xa713154186c6c6d351ac653fe9c048724043339e'
  fn: transfer2(uint256,address[],uint256[],bytes,bytes,bytes,bytes)
  absent: true
  says: this older code has no transfer2
  for:
  - what
- id: onecall
  bytecode: '0xa713154186c6c6d351ac653fe9c048724043339e'
  has: 60208160808360006001610bb8f1
  says: 'the call to the precompile: 32-byte output, 128-byte input, address 1, 3,000 gas'
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews: []
related:
- contract-ce5b4d48-fixed-gas-recovery
---

## What happens

This unverified Teambrella-style wallet pays out and changes cosigners only on cosigner signatures recovered with 3,000 gas. Under EIP-8151 every recovery fails, so both revert. Its 0.000000002 ETH can still leave: three of eight cosigners approve a disband by direct call, then the owner sends it.

## Evidence

- [Bytecode](https://etherscan.io/address/0xa713154186c6c6d351ac653fe9c048724043339e#code) calls address 1 at a single site with a literal 3,000 gas (0x0bb8).
- [Bytecode](https://etherscan.io/address/0xa713154186c6c6d351ac653fe9c048724043339e#code) has transfer and changeAllCosigners, which take cosigner signatures, beside approveDisband and disbandTo, which take none.

## Reviewer notes

### Mechanism

The same code family as 0xce5b4d4883d3886b38853d4942984a1a6870392b (the same code), whose reviewed card (contract-ce5b4d48-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner, bal) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.
- Left out here: check opnum and what rests on it (notes), because it gives FAIL: 0x0000000000000000000000000000000000000000000000000000000000000005.
- Left out here: check ownernonce and what rests on it (notes), because it gives FAIL: 7.
- Left out with those parts: check cos0.
- Left out with those parts: check no-resc.

### History

- 2026-12-09: Written by script from the reviewed card of the same code (contract-ce5b4d48-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
