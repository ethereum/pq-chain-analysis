---
id: proverset-323fd968-rotate-signer-before-migrating
format: 2
title: Prover set refuses a prover's signatures once that account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a prover moves its account to real code; the admin can enable another prover key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x323fd968c4ab8b9d09bdbfba73528ff46517337c'
  name: ProverSet
  project: taiko
  code: verified
  code_url: https://etherscan.io/address/0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24#code
  proxy_of: '0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24'
  copies: 7
  family: 7c5d1b6766e2138320ae31ec537a0745
  upgradeable: 'yes'
  admin: '0xe279e51a840857233960e636fd725fb229e23576'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Enable a new prover key with enableProver, and disable the old one, before moving a prover's account to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24'
  file: contracts/layer1/provers/ProverSet.sol
  line: 172
  has: ECDSA.tryRecover(_hash, _signature);
  says: isValidSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24'
  file: contracts/layer1/provers/ProverSet.sol
  lines:
  - 173
  - 174
  has: isProver[recovered]
  says: the magic value is returned only when the recovered address is an enabled prover
  for:
  - evidence-1
  - what
- id: enable
  source: '0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24'
  file: contracts/layer1/provers/ProverSet.sol
  lines:
  - 75
  - 77
  has: isProver[_prover] = _isProver;
  says: enableProver adds or removes a prover key
  for:
  - action
  - evidence-2
  - justification
- id: authorized
  source: '0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24'
  file: contracts/layer1/provers/ProverSet.sol
  line: 38
  has: msg.sender == admin
  says: the admin may call enableProver
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0x323fd968c4ab8b9d09bdbfba73528ff46517337c'
  fn: admin()(address)
  is: '0xe279e51a840857233960e636fd725fb229e23576'
  says: the admin at the block
  for:
  - action
  - evidence-2
  - justification
- id: eoa
  code: '0xe279e51a840857233960e636fd725fb229e23576'
  is: empty
  says: the admin account has no code
  for:
  - action
  - what
- id: adminnonce
  nonce: '0xe279e51a840857233960e636fd725fb229e23576'
  is: 1063
  says: the admin key has sent 1,063 transactions
  for:
  - what
- id: adminprover
  call: '0x323fd968c4ab8b9d09bdbfba73528ff46517337c'
  fn: isProver(address)(bool)
  args:
  - '0xe279e51a840857233960e636fd725fb229e23576'
  is: true
  says: the admin is itself an enabled prover
  for:
  - notes
- id: owner
  call: '0x323fd968c4ab8b9d09bdbfba73528ff46517337c'
  fn: owner()(address)
  is: '0xe279e51a840857233960e636fd725fb229e23576'
  says: the owner, who can upgrade, is the same account
  for:
  - what
- id: paused
  call: '0x323fd968c4ab8b9d09bdbfba73528ff46517337c'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: team
  source: '0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24'
  file: contracts/layer1/provers/ProverSet.sol
  line: 20
  has: security@taiko.xyz
  says: the verified source names Taiko's security contact
  for:
  - project
  - what
- id: taiko
  call: '0x323fd968c4ab8b9d09bdbfba73528ff46517337c'
  fn: resolve(bytes32,bool)(address)
  args:
  - '0x7461696b6f000000000000000000000000000000000000000000000000000000'
  - true
  is: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  says: the contract relays to this Taiko inbox
  for:
  - what
- id: inboximpl
  storage: '0x06a9ab27c7e2255df1815e6cc0168d7755feb19a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000038dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  says: the inbox runs this implementation
  for:
  - what
- id: noproposev2
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proposeBlockV2(bytes,bytes)
  absent: true
  says: the inbox has no proposeBlockV2
  for:
  - what
- id: noproposesv2
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proposeBlocksV2(bytes[],bytes[])
  absent: true
  says: the inbox has no proposeBlocksV2
  for:
  - what
- id: noprove
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proveBlock(uint64,bytes)
  absent: true
  says: the inbox has no proveBlock
  for:
  - what
- id: noproves
  selector: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  fn: proveBlocks(uint64[],bytes[],bytes)
  absent: true
  says: the inbox has no proveBlocks
  for:
  - what
- id: no1271
  bytecode: '0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187'
  has: 1626ba7e
  absent: true
  says: the inbox code holds no ERC-1271 selector or magic value
  for:
  - what
- id: relaydead
  call: '0x323fd968c4ab8b9d09bdbfba73528ff46517337c'
  fn: proveBlock(uint64,bytes)()
  args:
  - 1
  - 0x
  from: '0xe279e51a840857233960e636fd725fb229e23576'
  reverts: true
  says: an enabled prover's relay to the inbox reverts
  for:
  - what
- id: upgradeauth
  source: '0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24'
  file: contracts/shared/common/EssentialContract.sol
  line: 149
  has: function _authorizeUpgrade(address) internal virtual override onlyOwner { }
  says: the owner may upgrade the implementation
  for:
  - what
- id: upgradeok
  call: '0x323fd968c4ab8b9d09bdbfba73528ff46517337c'
  fn: upgradeTo(address)()
  args:
  - '0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24'
  from: '0xe279e51a840857233960e636fd725fb229e23576'
  is: []
  says: an upgrade called by the owner succeeds at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-323fd968, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the prover set is dormant: the Taiko inbox it resolves no longer has proposeBlockV2 or
    proveBlock (an enabled prover''s relay reverts) and never calls ERC-1271, so nothing known asks for these signatures;
    the card should state the dormancy and that the owner could restart it by an upgrade (the card was edited after
    this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: Taiko ProverSet ERC-1271 accepts an enabled prover''s ECDSA signature;
    admin can enableProver. Corrected after a refuter: the card now says it is dormant (inbox lacks its relay functions)
    and the owner could restart it by upgrade. LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "d023180a21793ba6388373205c0a05ec3a6b48b569ef112d0b0dbe7bf5109aef"
related: []
---

## What happens

This Taiko prover contract accepts ECDSA signatures from enabled provers. It is dormant: its inbox lacks the relayed calls and asks it for no signatures. Its owner, a live account without code, could restart it by upgrade. A prover with real code would then fail; 7702 delegations still work.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24#code) recovers the signature with ECDSA and accepts it only if the signer is an enabled prover.
- [enableProver](https://etherscan.io/address/0x59b05b700b2c339ae9e2bf3a79dc41f2c007fe24#code) lets the [admin](https://etherscan.io/address/0xe279e51a840857233960e636fd725fb229e23576) add or remove prover keys.

## Reviewer notes

### Mechanism

The proxy runs ProverSet. isValidSignature (lines 164-176) calls ECDSA.tryRecover on the hash and signature and returns the ERC-1271 magic value only when the recovered address is in the isProver mapping; it never asks a signer with code. enableProver (lines 75-80), behind onlyAuthorized (lines 36-41: msg.sender is admin, or the admin's recipient()), sets or clears a prover. At block 26,438,999 admin() and owner() are both 0xe279e51a840857233960e636fd725fb229e23576, an account with no code and nonce 1063, which is itself an enabled prover; the contract is not paused. It resolves the inbox 0x06a9ab27c7e2255df1815e6cc0168d7755feb19a, whose implementation 0x38dd73fed93f8051e7a0ddd6fb3b9e7c25668187 has none of proposeBlockV2, proposeBlocksV2, proveBlock, proveBlocks or lastProposedIn, so every relay reverts, and holds no 0x1626ba7e, so the inbox does not ask this contract to check a signature. The owner can also upgrade the implementation (_authorizeUpgrade is onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for provers with code: isValidSignature only recovers with ECDSA (lines 172-175).
- Ruled out: the relay functions (proposeBlockV2, proposeBlocksV2, proveBlock, proveBlocks) check msg.sender against isProver, not a signature, so a prover with real code keeps calling them; what it loses is signing for the contract.
- Ruled out: a pause: isValidSignature is a view with no pause guard, and paused() is false at the block.
- Ruled out: an unset or dead admin: admin() is an account without code with 1,063 transactions sent.
- Ruled out: another contract asking isValidSignature: none is known; only the inbox it resolves was read.
- Ruled out: funds at stake: no ETH, no TAIKO balance and no bond deposited in the inbox at the block; other tokens were not listed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
