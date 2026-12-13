---
id: contract-81e5a46e-rotate-signer-before-migrating
format: 2
title: Safe withdrawal module stops accepting a signer whose account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its account to real code; the Safe that owns the module can replace
  that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  code: bytecode
  code_url: https://etherscan.io/address/0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3#code
  copies: 2
  family: 9d9cc3c7bdd11adb40620e8fc205d0ee
  upgradeable: 'no'
  admin: '0x12bfd84c355452f990bdeabc6cfd3f72f7667309'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Have the Safe call setSignerWeight to add a new ECDSA signer and drop the old one before moving a signer's
  account to real code.
evidence_level: bytecode
checks:
- id: ecdsa
  bytecode: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code makes a staticcall to the ecrecover precompile (address 1) forwarding all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: weightstr
  bytecode: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  has: 496e73756666696369656e74207369676e617475726520776569676874
  says: the code reverts with 'Insufficient signature weight' when the recovered signers' weight is too low
  for:
  - what
- id: no1271
  bytecode: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  has: 20c13b0b
  absent: true
  says: nor through the legacy isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: w1
  call: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  fn: signerWeights(address)(uint256)
  args:
  - '0x1b8b578f1f22e6ac5fac6cc56e3581a03a640ad6'
  is: 1
  says: signer 0x1b8b...0ad6 holds weight 1
  for:
  - evidence-2
  - what
- id: w2
  call: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  fn: signerWeights(address)(uint256)
  args:
  - '0x09c2ac268dcd16c1eb14e42145d43e2769ba5d73'
  is: 1
  says: signer 0x09c2...5d73 holds weight 1
  for:
  - evidence-2
  - what
- id: thr
  call: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  fn: weightThreshold()(uint256)
  is: 1
  says: a weight of 1, one signature, is enough
  for:
  - what
- id: op1
  call: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  fn: operators(address)(bool)
  args:
  - '0x1b8b578f1f22e6ac5fac6cc56e3581a03a640ad6'
  is: true
  says: 0x1b8b...0ad6 is an operator that can submit withdrawals
  for:
  - what
- id: owner
  call: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  fn: owner()(address)
  is: '0x12bfd84c355452f990bdeabc6cfd3f72f7667309'
  says: the module's owner is the Safe 0x12bf...7309
  for:
  - action
  - evidence-2
  - justification
- id: module
  call: '0x12bfd84c355452f990bdeabc6cfd3f72f7667309'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  is: true
  says: the Safe has this module enabled, so the module can move the Safe's funds
  for:
  - evidence-2
  - what
- id: safe-owners
  call: '0x12bfd84c355452f990bdeabc6cfd3f72f7667309'
  fn: getOwners()(address[])
  is:
  - '0x1b8b578f1f22e6ac5fac6cc56e3581a03a640ad6'
  - '0x09c2ac268dcd16c1eb14e42145d43e2769ba5d73'
  says: the Safe's owners are the module's two signers
  for:
  - evidence-2
- id: sel-setter
  selector: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  fn: setSignerWeight(address,uint256)
  says: the code has setSignerWeight
  for:
  - action
  - evidence-3
- id: setter-safe
  call: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  data: '0xb6d5325300000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x12bfd84c355452f990bdeabc6cfd3f72f7667309'
  is: 0x
  says: called by the Safe, setSignerWeight to a new address succeeds
  for:
  - action
  - evidence-3
  - justification
- id: setter-other
  call: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  data: '0xb6d5325300000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x1b8b578f1f22e6ac5fac6cc56e3581a03a640ad6'
  reverts_with: Only owner can call
  says: called by anyone else, even a signer, setSignerWeight reverts
  for:
  - action
  - evidence-3
  - justification
- id: logs-signers
  logs: '0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3'
  topic: '0xc5dd75fa74554b2528447169b2cd5d4eb80da3e8af7dbb3767e0d4954f0a38d3'
  from: 26330200
  to: 26330348
  count: 2
  has: 09c2ac268dcd16c1eb14e42145d43e2769ba5d73
  says: two SignerWeightUpdated events set the signers when the module was set up
  for:
  - what
- id: code1
  code: '0x1b8b578f1f22e6ac5fac6cc56e3581a03a640ad6'
  is: empty
  says: signer 0x1b8b...0ad6 has no code at the block
  for:
  - what
- id: code2
  code: '0x09c2ac268dcd16c1eb14e42145d43e2769ba5d73'
  is: empty
  says: signer 0x09c2...5d73 has no code at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-81e5a46e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified Safe withdrawal module: withdrawals need ECDSA signatures of weighted signers (two at
    weight 1, threshold 1); the owning Safe replaces them with setSignerWeight; INFORMATIONAL PQ-17, candidate.
    Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers with ecrecover, no ERC-1271; two weight-1 signers, threshold 1; setSignerWeight succeeds from the owning Safe and reverts for others"
  claims: "28be98c15e530531083e9c5d841cc4bb0e28b8ae7456130f4eadb770e685f54a"
related: []
---

## What happens

This module lets an operator withdraw tokens from a Safe when signers with enough weight sign with ECDSA. Two signers hold weight 1 each, and one signature suffices. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [The module's code](https://etherscan.io/address/0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3#code) recovers each signature with the ecrecover precompile and has no ERC-1271 path.
- [The Safe](https://etherscan.io/address/0x12bfd84c355452f990bdeabc6cfd3f72f7667309) owns the module and has it enabled; its two owners are the module's two signers.
- [setSignerWeight](https://etherscan.io/address/0x81e5a46e60d5bc92b2f98f13a31793a51cdc56c3#code) changes a signer's weight when the Safe calls it and reverts for anyone else.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode and a decompiler. The withdrawal function (selector 0xe12818c4) is callable only by an operator, takes a batch of at most 50 withdrawals, each with a deadline, a recipient that is neither the module nor the Safe, and an amount under a per-token threshold. It requires signatures of 65 bytes ordered by signer address, recovers each with a staticcall to the ecrecover precompile that forwards all gas (OpenZeppelin ECDSA), adds signerWeights of each recovered address, and reverts with 'Insufficient signature weight' below weightThreshold (1 at the block). It then has the Safe delegatecall MultiSendCallOnly through execTransactionFromModuleReturnData. setSignerWeight, setOperator, setTokenThreshold, setWeightThreshold and transferOwnership are owner-only; the owner is the Safe 0x12bf...7309 (Safe 1.4.1, 2 of 2 owners: the same two keys). The two SignerWeightUpdated events at creation set weight 1 for 0x1b8b...0ad6 and 0x09c2...5d73; both are accounts without code at the block. If one signer's account takes real code, the other alone still meets the threshold; if both do, the module stops, and the Safe still moves funds by its own path.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the staticcall passes GAS (all remaining gas), so EIP-8151 pricing does not break it by itself.
- Ruled out: the family's replay 0x563c1092... is a call to the other address of this code family (0xeb58d2e0...), not this one; it succeeds under EIP-8151.
- Ruled out: funds locked: the module holds nothing (value 0); the Safe that owns the funds keeps its own owner path (Safe 1.4.1 accepts on-chain approveHash), so this is liveness of the module only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
