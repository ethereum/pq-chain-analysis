---
id: contract-3193d324-rotate-signer-before-migrating
format: 2
title: Withdrawal module signers must replace keys before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the Safe that owns it can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  code: bytecode
  code_url: https://etherscan.io/address/0x3193d3244904c49842e43a603c34bc8dcff844c5#code
  copies: 2
  family: e170cd8fd95f4433fbb60e59a654dc04
  upgradeable: 'no'
  admin: '0x12bfd84c355452f990bdeabc6cfd3f72f7667309'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace a signer with setSignerWeight from the owning Safe before that signer's account moves to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  has: 63f645eedf
  says: the code carries OpenZeppelin ECDSA's ECDSAInvalidSignature error, used where it recovers each signature
  for:
  - evidence-1
  - justification
  - what
- id: weight
  bytecode: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  has: 496e73756666696369656e74207369676e617475726520776569676874
  says: the code reverts with 'Insufficient signature weight' when the recovered signers' weights fall short
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: exec
  bytecode: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  has: 63468721a7
  says: the code calls execTransactionFromModule on a Safe
  for:
  - what
- id: safeconst
  bytecode: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  has: 7f00000000000000000000000012bfd84c355452f990bdeabc6cfd3f72f7667309
  says: the Safe it pays from is a constant in the code
  for:
  - what
- id: thr
  call: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  fn: weightThreshold()(uint256)
  is: '1'
  says: a weight of one is enough
  for:
  - evidence-1
  - what
- id: sw1
  call: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  fn: signerWeights(address)(uint256)
  args:
  - '0x1b8b578f1f22e6ac5fac6cc56e3581a03a640ad6'
  is: '1'
  says: the first signer has weight one
  for:
  - what
- id: sw2
  call: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  fn: signerWeights(address)(uint256)
  args:
  - '0x09c2ac268dcd16c1eb14e42145d43e2769ba5d73'
  is: '1'
  says: the second signer has weight one
  for:
  - what
- id: swlogs
  logs: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  topic: '0xc5dd75fa74554b2528447169b2cd5d4eb80da3e8af7dbb3767e0d4954f0a38d3'
  from: 26257456
  to: 26257470
  count: 2
  says: two signer weights were set at deployment
  for:
  - what
- id: owner
  call: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  fn: owner()(address)
  is: '0x12bfd84c355452f990bdeabc6cfd3f72f7667309'
  says: the Safe owns the contract
  for:
  - action
  - evidence-2
  - justification
- id: setwowner
  call: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  data: '0xb6d5325300000000000000000000000009c2ac268dcd16c1eb14e42145d43e2769ba5d730000000000000000000000000000000000000000000000000000000000000000'
  from: '0x12bfd84c355452f990bdeabc6cfd3f72f7667309'
  is: 0x
  says: the owning Safe can change a signer's weight with setSignerWeight
  for:
  - action
  - evidence-2
  - justification
- id: setwother
  call: '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  data: '0xb6d5325300000000000000000000000009c2ac268dcd16c1eb14e42145d43e2769ba5d730000000000000000000000000000000000000000000000000000000000000000'
  from: '0x1b8b578f1f22e6ac5fac6cc56e3581a03a640ad6'
  reverts_with: Only owner can call
  says: anyone else, a signer included, cannot change signer weights
  for:
  - action
  - evidence-2
- id: module
  call: '0x12bfd84c355452f990bdeabc6cfd3f72f7667309'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0x3193d3244904c49842e43a603c34bc8dcff844c5'
  is: 'false'
  says: the Safe has not enabled this contract as a module
  for:
  - evidence-2
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3193d324, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified withdrawal module for a Safe: a withdrawal (called by an approved operator) needs one
    ECDSA signature from a stored signer of weight 1 (threshold 1), no ERC-1271; the owning Safe, whose two owners
    are the two signers, can replace a signer with setSignerWeight. PQ-17, INFORMATIONAL, dormant: the Safe has
    not enabled this contract as a module at the block. A candidate on bytecode evidence; whose stays open. Kept;
    the refuter agreed on every part and noted only that the card leaves out the operator rule.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ECDSA recovery, 'Insufficient signature weight', threshold 1, both signers weight 1, owner-only setSignerWeight and module not enabled all hold on the node; no 1271 selector (plain or 0b135d3f)"
  claims: "781aad099a5617f7eaa3c32d0e59eb3c43a5ce82d396b90c3f7c502b219cb5e2"
related: []
---

## What happens

This module pays withdrawals from a Safe when a stored signer of weight one signs with ECDSA; two signers are set. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working. The Safe has not enabled it as a module, so no withdrawal runs now.

## Evidence

- [The code](https://etherscan.io/address/0x3193d3244904c49842e43a603c34bc8dcff844c5#code) recovers signatures with ECDSA, has no ERC-1271 path and needs signer weight of one.
- [The owning Safe](https://etherscan.io/address/0x12bfd84c355452f990bdeabc6cfd3f72f7667309) can replace signer weights, and has not enabled this contract as a module.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. Function 0xe12818c4 (callable by addresses in operators) takes a batch of up to 10 withdrawals, checks per-token amount limits (tokenThresholds), marks each withdrawal hash as executed, splits the signatures into 65-byte pieces in strictly increasing signer order, recovers each with OpenZeppelin ECDSA (custom errors 0xf645eedf, 0xfce698f7; STATICCALL to the precompile with all remaining gas), adds signerWeights of the recovered address and reverts with 'Insufficient signature weight' below weightThreshold. It then calls execTransactionFromModule (0x468721a7) on the Safe 0x12bf...7309, a constant in the code, with a delegate call to MultiSendCallOnly 1.3.0 (0x40a2...130d), whose code hash it checks. setWeightThreshold accepts only 1. setSignerWeight, setOperator, setTokenThreshold and transferOwnership are owner-only; the owner is the same Safe (a 2-of-2 Safe 1.4.1 whose owners are the two signers). Two SignerWeightUpdated events at deployment (block 26,257,456) set weight 1 for 0x1b8b...0ad6 and 0x09c2...5d73; both have no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the precompile STATICCALL takes GAS (all remaining gas), so the 6,100-gas price breaks nothing by itself.
- Ruled out: path closed for good: the Safe is not a module enabler now (isModuleEnabled false), but its two live owners can enable the module, so the path is dormant, not closed.
- Ruled out: a fault usable today: withdrawals need an operator and a stored signer, and the Safe has to enable the module; none of this is open to anyone else.
- Ruled out: the copy: the dossier counts 2 addresses with this code but lists none; this card is about this address alone.

### Questions

- Whose money does the Safe pay out through this module: users' withdrawals or the team's own funds? Nothing on chain read here says so, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
