---
id: retrorollers-38ff7532-rotate-signer-before-migrating
format: 2
title: High scores stop if the score signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the score signer moves to real code; the owner can set a new signer, and none is set
  now.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38ff753291ba97904a41706b11031c9c541f7386'
  name: RetroRollers
  code: verified
  code_url: https://etherscan.io/address/0x38ff753291ba97904a41706b11031c9c541f7386#code
  copies: 1
  upgradeable: 'no'
  admin: '0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new score signer with setScoreSignerAddress before the signer's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x38ff753291ba97904a41706b11031c9c541f7386'
  file: contracts/Scorekeeper.sol
  line: 92
  has: address signer = ecrecover(digest, v, r, s);
  says: the score signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x38ff753291ba97904a41706b11031c9c541f7386'
  file: contracts/Scorekeeper.sol
  lines:
  - 94
  - 95
  has: require(signer == scoreSigner, "InvalidSignature");
  says: the recovered address must equal the stored scoreSigner and be non-zero
  for:
  - evidence-1
  - justification
  - what
- id: holder
  source: '0x38ff753291ba97904a41706b11031c9c541f7386'
  file: contracts/RetroRollers.sol
  line: 347
  has: require(ownerOf(record.rollerId) == msg.sender, "NotOwner");
  says: only the Roller's holder can record its score
  for:
  - what
- id: setter
  source: '0x38ff753291ba97904a41706b11031c9c541f7386'
  file: contracts/RetroRollers.sol
  lines:
  - 282
  - 283
  has: scoreSigner = _scoreSigner;
  says: setScoreSignerAddress replaces the stored score signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: operator
  source: '0x38ff753291ba97904a41706b11031c9c541f7386'
  file: contracts/RetroRollers.sol
  line: 86
  has: if(!(hasRole(OPERATOR_ROLE, msg.sender)||owner()==msg.sender)) revert CallerIsNotOperator();
  says: onlyOperator admits the owner and holders of OPERATOR_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x38ff753291ba97904a41706b11031c9c541f7386'
  fn: owner()(address)
  is: '0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownereoa
  code: '0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d'
  is: empty
  says: the owner is an account without code
  for:
  - action
- id: ownernonce
  nonce: '0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d'
  min: 28
  says: the owner has sent transactions
  for:
  - action
- id: signer
  call: '0x38ff753291ba97904a41706b11031c9c541f7386'
  fn: scoreSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no score signer is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: rolltoken
  call: '0x38ff753291ba97904a41706b11031c9c541f7386'
  fn: rollToken()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no roll token is set at the block
  for:
  - what
- id: supply
  call: '0x38ff753291ba97904a41706b11031c9c541f7386'
  fn: totalSupply()(uint256)
  is: '0'
  says: no Roller has been minted
  for:
  - what
- id: attempt
  call: '0x38ff753291ba97904a41706b11031c9c541f7386'
  data: '0x7d6dc627000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000053dd6e48a503275b9e6c16c272ee96bbd5aee6d'
  from: '0x053dd6e48a503275b9e6c16c272ee96bbd5aee6d'
  reverts_with: NotOwner
  says: recording a score for Roller 1 reverts NotOwner at the block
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
- who: r-38ff7532, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (operator role holders not established): RetroRollers high scores need
    the stored scoreSigner''s ECDSA signature; owner or operator can setScoreSignerAddress. Dormant. LOW -> INFORMATIONAL.
    Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "e5cdd66d25aad1aace9e73ed390b3ac9b2fc544e5edf7ad87f64952c7ac28e61"
related: []
---

## What happens

A Roller's holder records a high score only with an ECDSA signature from the stored score signer. A signer whose account has real code stops counting; an EIP-7702 delegation keeps working. Today no signer or game token is set and no Roller exists, so no score can be recorded; the owner can set them.

## Evidence

- [recordHighScore](https://etherscan.io/address/0x38ff753291ba97904a41706b11031c9c541f7386#code) recovers the signer with ecrecover and requires it to equal the stored scoreSigner.
- [setScoreSignerAddress](https://etherscan.io/address/0x38ff753291ba97904a41706b11031c9c541f7386#code) lets the owner or an operator replace the signer; at the block the signer is unset.

## Reviewer notes

### Mechanism

RetroRollers.recordHighScore (RetroRollers.sol line 346-349) requires the caller to own the Roller, then Scorekeeper.recordHighScore (lines 80-101) pulls rollScorePrice of the roll token from the caller, builds an EIP-712 digest, recovers it with ecrecover (line 92) and requires the result to equal scoreSigner and be non-zero (lines 94-95), and requires record.wallet to be the caller. setScoreSignerAddress (lines 282-284) is onlyOperator, which admits OPERATOR_ROLE holders and owner() (line 86). At block 26,438,999 scoreSigner and rollToken are the zero address, totalSupply is 0 and mintActive is false; a call of recordHighScore from the owner reverts NotOwner. The owner is an account without code with nonce 28, so it can set a signer, a roll token and mint (ownerMint) again: the path is dormant, not closed for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: Scorekeeper has none, only ecrecover (lines 80-101).
- Ruled out: not-affected because the key is unset: the live owner can set scoreSigner again with setScoreSignerAddress, so the path is not closed for good.
- Ruled out: a direct path without a signature: no other function writes scores (saveScore is internal and only recordHighScore calls it).
- Ruled out: a rated issue: no gas amount is fixed for the recovery (a Solidity ecrecover forwards all gas), and no other party holds a signature that is checked later; nothing breaks unless the signer migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
