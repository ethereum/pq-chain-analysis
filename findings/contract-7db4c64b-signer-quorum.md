---
id: contract-7db4c64b-signer-quorum
format: 2
title: "Paused bridge releases on three of five validators' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Three forged keys sign releases once it is unpaused; the code is fixed, so a new bridge is needed."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x7db4c64b40f162b66c645515db1a8214c23884d1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7e66a5b2f5154835daccd7f0b9cfa278449649d5"
value:
  usd: 58
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Deploy a bridge that checks post-quantum validator signatures instead of unpausing this one."
evidence_level: bytecode
checks:
- id: "three"
  bytecode: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  has: "5b6003811461261957"
  says: "the signature check requires exactly three signatures (else 'Exactly three signatures required')"
  for:
  - what
  - evidence-1
  - justification
- id: "recover"
  bytecode: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  has: "6001600160a01b03811660009081526001602052604090205490915060ff166127365760405162461bcd60e51b815260206004820152600e60248201526d24b73b30b634b21039b4b3b732b960911b"
  says: "each recovered address must be marked in the validator mapping at slot 1, else it reverts 'Invalid signer'"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: "gasall"
  bytecode: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  has: "81039080840390855afa15"
  says: "the recovery STATICCALL is given all remaining gas"
  for:
  - evidence-1
- id: "no1271"
  selector: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  fn: "isValidSignature(bytes32,bytes)"
  absent: true
  says: "no ERC-1271 check in the code"
  for:
  - notes
- id: "validators"
  call: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  fn: "getValidators()(address[])"
  is: ["0x903aa7a6fc37f1947b6e4fc3832139a8d4152149", "0x8a21fedfb1782f446c3b6d3062dd31e3b5392d4c", "0x3fe6ed17fda54607f06e347158317a0bee1b1202", "0x801e74047fdb7de035e81f3bc64e2c51661d5ba0", "0x5a1833a4b204be2bab278886dcc25c2332dfaa63"]
  says: "five validators are stored at the block"
  for:
  - what
  - evidence-3
- id: "setter"
  bytecode: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  has: "5b6123796127a2565b6123816127cf565b610be182"
  says: "function 0xcfed2565 runs the owner check and the paused check, then installs the new validator list"
  for:
  - notes
- id: "owner-sets"
  call: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  from: "0x7e66a5b2f5154835daccd7f0b9cfa278449649d5"
  data: "0xcfed25650000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000002222000000000000000000000000000000000000000000000000000000000000333300000000000000000000000000000000000000000000000000000000000044440000000000000000000000000000000000000000000000000000000000005555"
  is: "0x"
  says: "the owner can replace the five validators at the block"
  for:
  - evidence-2
  - justification
- id: "other-cannot"
  call: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  from: "0x7697e90dd65d865e9bb44b3a8523a8e064de8aef"
  data: "0xcfed25650000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000011110000000000000000000000000000000000000000000000000000000000002222000000000000000000000000000000000000000000000000000000000000333300000000000000000000000000000000000000000000000000000000000044440000000000000000000000000000000000000000000000000000000000005555"
  reverts_with: "0x118cdaa7"
  says: "an account other than the owner (here the guardian Safe) cannot replace validators"
  for:
  - notes
- id: "owner"
  call: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  fn: "owner()(address)"
  is: "0x7e66a5b2f5154835daccd7f0b9cfa278449649d5"
  says: "the owner at the block"
  for:
  - evidence-2
  - justification
  - admin
- id: "timelock-delay"
  call: "0x7e66a5b2f5154835daccd7f0b9cfa278449649d5"
  fn: "getMinDelay()(uint256)"
  is: 172800
  says: "the owner is a timelock with a two-day minimum delay"
  for:
  - evidence-2
- id: "paused"
  call: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  fn: "paused()(bool)"
  is: true
  says: "the contract is paused at the block"
  for:
  - what
  - evidence-2
- id: "unpause"
  call: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  from: "0x7e66a5b2f5154835daccd7f0b9cfa278449649d5"
  data: "0x3f4ba83a"
  is: "0x"
  says: "the owner can unpause the contract at the block"
  for:
  - what
  - evidence-2
- id: "deposit"
  tx: "0x5a01f5c519c337aae87a3acebd91e8a6db2408757460fdd15444dc626a1d49c8"
  to: "0x7db4c64b40f162b66c645515db1a8214c23884d1"
  ok: true
  says: "the one deposit (0xa87f2ac9): 0.0373 ETH, the whole balance"
  for:
  - notes
  - whose
- id: "depositor-signer"
  call: "0x7697e90dd65d865e9bb44b3a8523a8e064de8aef"
  fn: "isOwner(address)(bool)"
  args: ["0x3fe6ed17fda54607f06e347158317a0bee1b1202"]
  is: true
  says: "the depositor is an owner of the Safe 0x7697e90d"
  for:
  - whose
- id: "safe-proposes"
  call: "0x7e66a5b2f5154835daccd7f0b9cfa278449649d5"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x7697e90dd65d865e9bb44b3a8523a8e064de8aef"]
  is: true
  says: "that Safe proposes the calls of the timelock that owns the bridge"
  for:
  - notes
  - whose
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aee0-fc99-72dd-98e2-380e96267349, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks hold: three of five ECDSA validators sign releases, the paused owner can unpause, and the one deposit came from an owner of the Safe that proposes for the owner timelock."
  claims: "20798070c009b12886b5bf0bbbb3268ecf4ebe85b8206a3b80dc006aec84784a"
related:
- contract-7db4c64b-rotate-signer-before-migrating
---

## What happens

This bridge releases deposits on ECDSA signatures from three of its five validators. It is paused at this block, and its owner can unpause it. A quantum attacker who derives three keys could then sign releases to any address.

## Evidence

- [The code](https://etherscan.io/address/0x7db4c64b40f162b66c645515db1a8214c23884d1#code) requires three signatures, recovers each with ecrecover and looks the signer up among its validators.
- The [owner](https://etherscan.io/address/0x7e66a5b2f5154835daccd7f0b9cfa278449649d5), a timelock of two days, can replace validators and unpause the bridge.
- It [stores five validators](https://etherscan.io/address/0x7db4c64b40f162b66c645515db1a8214c23884d1).

## Reviewer notes

### Mechanism

Unverified. 0x03bf93a7 and 0x4685cfa1 pass an array of signatures to one check: exactly three, eth-signed hash, ECDSA.recover, a marked validator, ascending order. 0xcfed2565 installs new validators, for the owner and only while paused. The contract isn't a proxy. Its one deposit of 0.0373 ETH came from an owner of the Safe that proposes for the owner timelock, so its value is the operator's. Rated MEDIUM (exposure rubric, step 3): a new deployment.

### Checks

- eth_getCode at block 26,700,000: 14,110 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x7e66a5b2f5154835daccd7f0b9cfa278449649d5
- Sourcify and Etherscan for 0x7db4c64b40f162b66c645515db1a8214c23884d1: not verified
- value at block 26,700,000: 0.04 ETH + 0 priced tokens = $58
- Ruled out: a contract signer: no isValidSignature selector.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.
- The only transaction to the bridge is the 0.0373 ETH deposit 0x5a01f5c5 at block 26,113,929 (selector 0xa87f2ac9), equal to its balance; its sender 0x3fe6ed17 is an owner of Safe 0x7697e90d, which proposes for the owner timelock 0x7e66a5b2.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: the path is dormant (paused; the two-day timelock owner can unpause and replace validators); MEDIUM proposal kept (step 3: a new deployment); whose is open.
- 2026-12-25: question answered: the one deposit of 0.0373 ETH came from an owner of the Safe that proposes for the owner timelock, so whose is operator; MEDIUM kept (step 3: a new deployment).
