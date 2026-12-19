---
id: contract-30c5db88-fixed-gas-recovery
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
  address: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  code: decompiled
  code_url: code/0x19dab6434822bfed23b96dc5a73150135f38d2c1fda28a98365f90f1da0f0203.sol
  copies: 180
  family: 8f8e691102c82d666b6650c33f4e0693
  upgradeable: 'no'
  name: null
value:
  usd: 153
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
  bytecode: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  has: 60006001610bb8f1
  says: the runtime code calls address 1 with a literal 3,000 (0x0bb8) gas
  for:
  - evidence-1
  - justification
  - what
- id: s-transfer
  selector: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  fn: transfer(uint256,address[],uint256[],uint256[3],bytes,bytes,bytes)
  says: the wallet has transfer, its cosigner-signed payout
  for:
  - action
  - evidence-2
  - what
- id: s-change
  selector: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  fn: changeAllCosigners(uint256,address[],uint256[3],bytes,bytes,bytes)
  says: the wallet has changeAllCosigners, its cosigner-signed key change
  for:
  - evidence-2
  - what
- id: s-approve
  selector: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  fn: approveDisband()
  says: approveDisband takes no argument, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: s-disband
  selector: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  fn: disbandTo(address)
  says: disbandTo takes only the destination, so it checks no signature
  for:
  - action
  - evidence-2
  - what
- id: no-upgrade
  selector: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo
  for:
  - justification
  - what
- id: no-proxy
  storage: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - what
- id: owner
  storage: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  slot: '0x2'
  is: '0x000000000000000000000000eb2304d0af45579a06dc3324d63a5f70dbed3915'
  says: the wallet's owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0xeb2304d0af45579a06dc3324d63a5f70dbed3915'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: ownernonce
  nonce: '0xeb2304d0af45579a06dc3324d63a5f70dbed3915'
  is: 2
  says: the owner has sent 2 transactions
  for:
  - notes
- id: ncos
  storage: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  slot: '0x3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000008'
  says: the wallet stores 8 cosigners
  for:
  - action
  - what
- id: nappr
  storage: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  slot: '0x4'
  is: 0
  says: no cosigner has approved a disband yet
  for:
  - what
- id: cos0
  code: '0xe5d404bbab6a2a9122a901f2905ef2b495652ae8'
  is: empty
  says: the first stored cosigner is an account with no code
  for:
  - notes
- id: appr-ok
  call: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  data: '0x3bf2b4cd'
  from: '0xe5d404bbab6a2a9122a901f2905ef2b495652ae8'
  is: 0x
  says: a cosigner's direct approveDisband call succeeds
  for:
  - action
  - what
- id: disband-needs
  call: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  fn: disbandTo(address)
  args:
  - '0xeb2304d0af45579a06dc3324d63a5f70dbed3915'
  from: '0xeb2304d0af45579a06dc3324d63a5f70dbed3915'
  reverts: true
  says: the owner's disbandTo reverts while fewer than three cosigners have approved
  for:
  - action
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  is: '84874233697484674'
  says: 'ETH held at the block: 0.0849 ETH'
  for:
  - what
- id: opnum
  storage: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the wallet's operation counter at the block
  for:
  - notes
- id: no-tr2
  selector: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  fn: transfer2(uint256,address[],uint256[],bytes,bytes,bytes,bytes)
  absent: true
  says: this older code has no transfer2
  for:
  - what
- id: onecall
  bytecode: '0x30c5db885b7f209c4b6833606d3935c0ae6db768'
  has: 60208160808360006001610bb8f1
  says: 'the single call to the precompile: 32-byte output, 128-byte input, address 1, 3,000 gas'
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
- contract-4225d04e-fixed-gas-recovery
---

## What happens

This unverified Teambrella-style wallet pays out and changes cosigners only on cosigner signatures recovered with 3,000 gas. Under EIP-8151 every recovery fails, so both revert. Its 0.0849 ETH can still leave: three of eight cosigners approve a disband by direct call, then the owner sends it.

## Evidence

- [Bytecode](https://etherscan.io/address/0x30c5db885b7f209c4b6833606d3935c0ae6db768#code) calls address 1 at a single site with a literal 3,000 gas (0x0bb8).
- [Bytecode](https://etherscan.io/address/0x30c5db885b7f209c4b6833606d3935c0ae6db768#code) has transfer and changeAllCosigners, which take cosigner signatures, beside approveDisband and disbandTo, which take none.

## Reviewer notes

### Mechanism

The same code family as 0x4225d04ea2e2235e6dd15062d004a0cc769b6ad0 (the same code), whose reviewed card (contract-4225d04e-fixed-gas-recovery) gives the path through the code and the judgment.

### Checks

- Every other check of that card was asked here at block 26,438,999 and gave the card's result: those on the card's address of this address, the values it read from its contract (owner, bal) from this one, the others unchanged.
- Header facts read at this address by tools/new_finding.py; not read here: activity.

### History

- 2026-12-09: Written by script from the reviewed card of the same code (contract-4225d04e-fixed-gas-recovery), by tools/copies.py; no reader has read this address.
