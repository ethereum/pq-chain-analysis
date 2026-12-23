---
id: sombra-16b3e050-signed-shortcut-lost
format: 2
title: Permit signatures stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder who moves its own account to real code loses permit; approve from the holder still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  name: Sombra
  code: verified
  code_url: https://etherscan.io/address/0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd#code
  copies: 1
  upgradeable: 'no'
  admin: '0x195ff5ced37c8ae247189a47c2c44ab9e2b7f2da'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  file: Sombra.sol
  line: 1110
  has: contract Sombra is
  says: contract line
  for:
  - what
- id: permit
  source: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  file: Sombra.sol
  line: 1549
  has: require(verifyEIP712(target, hashStruct, v, r, s) || verifyPersonalSign(target, hashStruct, v, r, s));
  says: permit requires one of the two verifiers to pass
  for:
  - evidence-1
  - what
- id: ecrec1
  source: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  file: Sombra.sol
  line: 1564
  has: return (signer != address(0) && signer == target);
  says: the EIP-712 verifier accepts only an ecrecover result equal to the owner
  for:
  - evidence-1
  - justification
  - what
- id: ecrec2
  source: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  file: Sombra.sol
  line: 1570
  has: return (signer != address(0) && signer == target);
  says: the personal-sign verifier accepts only an ecrecover result equal to the owner
  for:
  - evidence-1
  - justification
  - what
- id: dl
  source: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  file: Sombra.sol
  line: 1538
  has: require(block.timestamp <= deadline,
  says: permit requires the deadline not to have passed
  for:
  - what
- id: supply
  call: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  fn: totalSupply()(uint256)
  is: 25000000000000000
  says: total supply is above zero
  for:
  - what
- id: valid
  call: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000064ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c561effab91d83f34fc7c407bf8862ce5db84f4bf0772e32ab9372765c92fe9e52f38fe91dcb9a076dbb80bb39336eb500028efb107b90f5b233a15cd4018a3f2'
  is: 0x
  says: a valid signature by a throwaway key is accepted
  for:
  - what
- id: nostub
  call: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  says: a junk signature is refused with no code at the owner
  for:
  - what
- id: stub
  call: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  args:
  - '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  - '0x2222222222222222222222222222222222222222'
  - '100'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  - '0x802448c26078ef6b7401a5e1f92234f89aa88fa1e8319244969f29da3883bb55'
  reverts: true
  override:
    '0x70997970c51812dc3a010c7d01b50e0d17dc79c8':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: the same junk signature is refused when the owner's code answers the ERC-1271 magic value
  for:
  - justification
  - what
- id: approve
  call: '0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '100'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  is: true
  says: approve from the holder is accepted
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x16b3e050, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-97, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: the token''s permit accepts only an ecrecover result equal to the owner,
    approve works; live (supply above 0, a valid signature accepted); refuter agreed, no objections.'
- who: "reader-97"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover==owner (Sombra.sol:1549,1564,1570); stub check shows no ERC-1271 branch; approve works; valid signature accepted and supply>0, so live."
  claims: "f67f22ade427c53d509dda7d26aea9aa2df3b3b1b2dcd2f57c9135e7b9104d2c"
related: []
---

## What happens

The contract accepts a permit only if ECDSA recovers the owner; it has no ERC-1271 branch. A holder whose account takes real code can no longer sign a permit, but approve from the holder still works. The path is live: total supply is above 0 and a valid signature is accepted.

## Evidence

- [permit](https://etherscan.io/address/0x16b3e050e9e2f0ac4f1bea1b3e4fdc43d7f062dd#code) requires the ecrecover result to equal the owner.

## Reviewer notes

### Mechanism

permit: requires one of two verifiers to pass. ecrec1, ecrec2: each verifier compares an ecrecover result with the owner. valid: a signature by a throwaway key is accepted. nostub, stub: the same junk signature is refused with and without an owner whose code answers the magic value. dl: the deadline check. supply: total supply read.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: stub shows an owner answering the magic value is not accepted (ecrec1, ecrec2 show no other branch).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
