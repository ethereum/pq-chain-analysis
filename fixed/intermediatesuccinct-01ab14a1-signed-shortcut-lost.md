---
id: intermediatesuccinct-01ab14a1-signed-shortcut-lost
format: 2
title: iPROVE permit and signed delegation stop for holders with real code
status: candidate
severity: INFORMATIONAL
justification: 'Only the signed shortcut is lost: approve and delegate by a direct call still work, so nothing is
  locked.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  name: IntermediateSuccinct
  code: verified
  code_url: https://etherscan.io/address/0x01ab14a18b71ade2990a8127fe53de0df05d5be4#code
  copies: 2
  family: f07745cd252409f6533c3528b47fa8bb
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that move to real code to use approve and delegate directly instead of signed permits and delegations.
evidence_level: source
checks:
- id: permit-recover
  source: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  file: IntermediateSuccinct.sol
  line: 5689
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-owner
  source: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  file: IntermediateSuccinct.sol
  line: 5690
  has: if (signer != owner) {
  says: the recovered signer must be the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  file: IntermediateSuccinct.sol
  line: 5681
  has: if (block.timestamp > deadline) {
  says: permit is refused after its deadline
  for:
  - what
- id: permit-nonce
  source: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  file: IntermediateSuccinct.sol
  line: 5685
  has: _useNonce(owner)
  says: each permit uses the owner's next nonce
  for:
  - what
- id: approve-twin
  source: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  file: IntermediateSuccinct.sol
  lines:
  - 4183
  - 4185
  has: address owner = _msgSender();
  says: approve sets the caller's allowance by a direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-recover
  source: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  file: IntermediateSuccinct.sol
  line: 5864
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: delegate-expiry
  source: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  file: IntermediateSuccinct.sol
  line: 5854
  has: if (block.timestamp > expiry) {
  says: a signed delegation is refused after its expiry
  for:
  - what
- id: delegate-nonce
  source: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  file: IntermediateSuccinct.sol
  line: 5863
  has: _useCheckedNonce(signer, nonce);
  says: a signed delegation must carry the signer's next nonce
  for:
  - what
- id: delegate-twin
  source: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  file: IntermediateSuccinct.sol
  lines:
  - 5838
  - 5840
  has: address account = _msgSender();
  says: delegate delegates the caller's votes by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: update-gate
  source: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  file: IntermediateSuccinct.sol
  lines:
  - 6094
  - 6095
  has: bool isStakeOrUnstake = msg.sender == staking
  says: shares move only when the staking contract or one of its provers moves them
  for:
  - what
- id: staking-uses-this
  call: '0x0917cff43907822597ccc141ae23d80a630d79ee'
  fn: iProve()(address)
  is: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  says: the staking contract uses this address as its iPROVE
  for:
  - what
- id: this-staking
  call: '0x01ab14a18b71ade2990a8127fe53de0df05d5be4'
  fn: staking()(address)
  is: '0x0917cff43907822597ccc141ae23d80a630d79ee'
  says: the staking contract this token trusts
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-01ab14a1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/title: every iPROVE holder (staking proxy, registry-deployed prover vaults) already has
    code, so no holder can sign today; the signed path is dormant and the card must say so (reopens only if staking''s
    owner upgrades it to send iPROVE to keyed accounts); what-1: the vApp also moves iPROVE (mints rewards straight
    to a prover), not only staking and provers (the card was edited after this answer)'
- who: reader-116, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: iPROVE: the staking proxy''s iProve() returns this address, so it is the token in use. permit
    and delegateBySig recover with ECDSA only; approve and delegate are the direct twins. PQ-19 migration notice,
    INFORMATIONAL (was LOW), impact liveness. The refuter objected that every holder is the staking contract or
    a prover (both may have code) and that the vApp also moves shares; reader corrections: What happens now names
    the vApp and drops "live", and whether any holder can sign today is a question, so the card is a candidate.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA (5689-5690, 5857), approve and delegate are twins; staking names this token; who can sign is left an open question"
  claims: "973c1fac328262b23ad75dee5581dc7a169f723ec623ef0b19b97bd8b0243dce"
related: []
---

## What happens

iPROVE is a staking receipt token; only staking, its provers and the vApp's prover rewards move it. Permit and vote delegation take a holder's ECDSA signature, guarded by a deadline and a nonce. A holder whose account takes real code loses both; approve, delegate and an EIP-7702 delegation stay.

## Evidence

- [permit](https://etherscan.io/address/0x01ab14a18b71ade2990a8127fe53de0df05d5be4#code) recovers the signer with ECDSA and requires it to be the owner; approve sets the allowance by a direct call.
- [delegateBySig](https://etherscan.io/address/0x01ab14a18b71ade2990a8127fe53de0df05d5be4#code) delegates the recovered signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

permit (lines 5672-5695) checks the deadline (5681), uses the owner's nonce (5685), recovers the signer with ECDSA (5689), requires it to equal the owner argument (5690) and sets the allowance (5694); approve (4183-4187) does the same for the caller. delegateBySig (5846-5865) checks the expiry (5854), recovers the signer (5857), checks its nonce (5863) and delegates its votes (5864); delegate (5838-5841) does it for the caller. Both reach ecrecover through ECDSA.tryRecover (178). No pause, window or cap guards either path, so neither is closed by a setting. _update (6089-6111) lets shares move only when the staking contract or one of its provers moves them, or the vApp mints to a prover. The staking contract this token trusts (staking(), set only in the constructor at 6055) names this address as its iProve.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an unused copy: the staking contract's iProve() returns this address at the block.
- Ruled out: an ERC-1271 path for signers with real code: the source has no isValidSignature and no SignatureChecker.
- Ruled out: a guard that closes the signed paths: only deadline or expiry and the nonce guard them (5681, 5685, 5854, 5863); nothing a setter changes.
- Ruled out: a fixed gas amount: ECDSA.tryRecover calls ecrecover with all gas (line 178).

### Questions

- Whether any iPROVE holder can sign today: shares go only to the staking contract and to its provers (_update, lines 6089-6111), and this card does not read whether every prover is a contract. If every holder has code, both signed paths are dormant until the staking owner changes who can hold iPROVE.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
