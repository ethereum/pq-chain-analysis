---
id: token-fdf86b1b-signed-shortcut-lost
format: 2
title: FUSDT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdf86b1bf1a22b3569b66a5926a84229ce7bd336'
  name: __Token__
  code: verified
  code_url: https://etherscan.io/address/0xfdf86b1bf1a22b3569b66a5926a84229ce7bd336#code
  copies: 4
  family: aba108060c0b5212472c2f9202d79535
  upgradeable: 'no'
  admin: '0xcba8fa691df818fd7d195e875d9f52231abef61b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-fn
  selector: '0xfdf86b1bf1a22b3569b66a5926a84229ce7bd336'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: recover
  source: '0xfdf86b1bf1a22b3569b66a5926a84229ce7bd336'
  file: ETHUSDM.sol
  line: 1431
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: must-match
  source: '0xfdf86b1bf1a22b3569b66a5926a84229ce7bd336'
  file: ETHUSDM.sol
  line: 1432
  has: if (signer != owner_) {
  says: permit reverts unless the recovered address is the owner
  for:
  - evidence-1
- id: approve
  source: '0xfdf86b1bf1a22b3569b66a5926a84229ce7bd336'
  file: ETHUSDM.sol
  lines:
  - 1119
  - 1122
  has: _approve(owner_, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xfdf86b1bf1a22b3569b66a5926a84229ce7bd336'
  has: 1626ba7e
  absent: true
  says: the deployed code holds no ERC-1271 isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fdf86b1b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: re-rated
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ETHUSDM.sol:1431-1432) recovers with ECDSA and requires signer == owner, no ERC-1271; approve (1119) sets the caller's allowance directly: PQ-19 fits."
  claims: "68b51db6532afa3d789e824a748d447e05fe825f99ce1f0475f6a3e71bdf7598"
related: []
---

## What happens

FUSDT lets a holder set an allowance by an ECDSA permit signature or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xfdf86b1bf1a22b3569b66a5926a84229ce7bd336#code) recovers the signer with ECDSA and requires it to equal the owner.
- [approve](https://etherscan.io/address/0xfdf86b1bf1a22b3569b66a5926a84229ce7bd336#code) sets an allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ETHUSDM.sol lines 1395-1436) builds the EIP-712 hash, recovers the signer with ECDSA.recover and reverts unless it equals the owner argument; it never asks the owner's code (no ERC-1271). approve (line 1119) lets the caller set its own allowance. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit fails for that owner; approve is unchanged.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none, and the runtime code holds no isValidSignature selector (1626ba7e, 20c13b0b absent).
- Ruled out: the contract is the 'FUSDT' token by name() at the block; its code size matches the scaffold's read (14,649 bytes). Other addresses with the same code are separate rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
