---
id: gusdbridge-715670c1-rotate-signer-before-migrating
format: 2
title: Bridge claims stop if its signer key's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account moves to real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x715670c10af646e841b32bff5f87978f0ab24e65'
  name: GusdBridge
  code: verified
  code_url: https://etherscan.io/address/0x715670c10af646e841b32bff5f87978f0ab24e65#code
  copies: 1
  upgradeable: 'no'
  admin: '0x493de36c0a35fb03f039d7535db539302fd03bd5'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x715670c10af646e841b32bff5f87978f0ab24e65'
  file: GusdBridge.sol
  line: 196
  has: address signer = ecrecover(hash, v, r, s);
  says: the signature is recovered with plain ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x715670c10af646e841b32bff5f87978f0ab24e65'
  file: GusdBridge.sol
  lines:
  - 273
  - 274
  has: 'require(signer == src, " claim: unauthorized");'
  says: claim requires the recovered address to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x715670c10af646e841b32bff5f87978f0ab24e65'
  file: GusdBridge.sol
  line: 275
  has: token.transfer(_user,amount);
  says: a valid claim transfers the token to the user
  for:
  - what
  - whose
- id: deposit
  source: '0x715670c10af646e841b32bff5f87978f0ab24e65'
  file: GusdBridge.sol
  lines:
  - 259
  - 262
  has: users[msg.sender] += _amount;
  says: users deposit their own tokens into the bridge
  for:
  - whose
- id: setter
  source: '0x715670c10af646e841b32bff5f87978f0ab24e65'
  file: GusdBridge.sol
  lines:
  - 301
  - 302
  has: signer = _signer;
  says: setSigner, owner only, replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: failsafe
  source: '0x715670c10af646e841b32bff5f87978f0ab24e65'
  file: GusdBridge.sol
  lines:
  - 306
  - 308
  has: token.transfer(user,amount);
  says: failsafe, owner only, transfers tokens without a signature
  for:
  - what
- id: owner
  call: '0x715670c10af646e841b32bff5f87978f0ab24e65'
  fn: owner()(address)
  is: '0x493de36c0a35fb03f039d7535db539302fd03bd5'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x493de36c0a35fb03f039d7535db539302fd03bd5'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x715670c10af646e841b32bff5f87978f0ab24e65'
  fn: signer()(address)
  is: '0x59411306fc453b7143a4a32311e364acea644c1e'
  says: the stored signer at the block
  for:
  - what
- id: signercode
  code: '0x59411306fc453b7143a4a32311e364acea644c1e'
  is: empty
  says: the signer's account has no code today
  for:
  - what
- id: unlocked
  call: '0x715670c10af646e841b32bff5f87978f0ab24e65'
  fn: lockStatus()(bool)
  is: false
  says: claims are not locked at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-715670c1, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-112, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL (PQ-17): GusdBridge claim pays only on an ECDSA signature from the
    one stored signer, no ERC-1271 branch, no fixed gas; the owner (keyless, nonce 6) can setSigner first, and failsafe
    moves tokens without a signature. Signer nonce 0, presumed live. The refuter agrees; no correction.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: the signed path recovers with ECDSA and compares with the stated stored signer, no ERC-1271 path exists, the owner or admin can replace the key as the calls at the block show, and no other card covers this address."
  claims: "611b49f85d349fd88d211c8bf36b814bb0f1d7d3fac882ada5695a93e40e7517"
related: []
---

## What happens

This bridge pays tokens to a user when a claim carries an ECDSA signature from one stored signer key. If that key's account moves to real code, claims stop; an EIP-7702 delegation keeps working. The owner can replace the signer, and can send tokens out without a signature.

## Evidence

- [claim](https://etherscan.io/address/0x715670c10af646e841b32bff5f87978f0ab24e65#code) recovers the signature with ECDSA and requires it to come from the stored signer.
- [setSigner](https://etherscan.io/address/0x715670c10af646e841b32bff5f87978f0ab24e65#code) lets the owner, an account without code, replace the signer.

## Reviewer notes

### Mechanism

claim (lines 266-279) hashes receiver, amount and time, refuses a used hash, recovers the signer of the eth-signed hash with ECDSA.recover (line 196, plain ecrecover, reverting on address zero) and requires it to equal the stored signer (line 274), then transfers the token to the user. The stored signer is set in the constructor and replaced by setSigner (lines 301-304, onlyOwner). failsafe (lines 306-310, onlyOwner) transfers any token without a signature. At the block: signer 0x59411306fc453b7143a4a32311e364acea644c1e has no code and nonce 0 (never sent a transaction; presumed live); owner 0x493de36c0a35fb03f039d7535db539302fd03bd5 has no code and nonce 6; lockStatus is false, so claim is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: claim compares the ecrecover result only (lines 273-274).
- Ruled out: a closed path: lockStatus is false at the block and a live owner can change it.
- Ruled out: an upgrade path: no proxy slots or delegatecall (tool facts); the signer is replaced by setSigner instead.
- Ruled out: a rated issue: ECDSA.recover calls ecrecover with all gas (line 196), and the signature is not checked later against a party that already acted on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
