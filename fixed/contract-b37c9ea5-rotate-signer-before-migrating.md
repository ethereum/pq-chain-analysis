---
id: contract-b37c9ea5-rotate-signer-before-migrating
format: 2
title: 'NFT sale signer key: rotate it before that account takes real code'
status: candidate
severity: INFORMATIONAL
justification: The signer stays usable until its account takes real code; the owner can rotate it first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  label: Bentonville Film Festival 2022
  code: bytecode
  code_url: https://etherscan.io/address/0xb37c9ea5d300f84753a306432a4b47de0016cabf#code
  copies: 1
  admin: '0x5179716f40c8808eee0eff45433ee6bb9f1569ba'
value:
  usd: 1471
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifySigner before the signer's account takes real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  fn: verifySigner()(address)
  is: '0x9441aC38201d9249AE2568b5fa4dDDD8f6850df7'
  says: the stored signer key
  for:
  - evidence-1
  - justification
  - what
- id: signercode
  code: '0x9441ac38201d9249ae2568b5fa4dddd8f6850df7'
  is: empty
  says: the signer has no code at the block
  for:
  - evidence-1
- id: badsig
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  fn: shop(uint256,bytes)()
  args:
  - 1
  - '0x7b07ce12d1e84d0af5941f23ed770e113b10f94a0334f3fd84d197f0f0115d017df3c2a88663c975980d78151a506cabf8cf90a32abab82dcb4e6849f8b20f391b'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: invalid_signature
  says: a well-formed signature that does not come from the stored signer is rejected
  for:
  - evidence-1
  - justification
  - what
- id: sigtext
  bytecode: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  has: 696e76616c69645f7369676e6174757265
  says: the code holds the invalid_signature revert
  for:
  - evidence-1
- id: rotate
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  fn: setVerifySigner(address)()
  args:
  - '0x5179716F40C8808eeE0EFf45433Ee6BB9f1569bA'
  from: '0x5179716F40C8808eeE0EFf45433Ee6BB9f1569bA'
  is: []
  says: the owner can replace the signer
  for:
  - action
  - justification
  - what
- id: rotate-other
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  fn: setVerifySigner(address)()
  args:
  - '0x5179716F40C8808eeE0EFf45433Ee6BB9f1569bA'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: only the owner can replace the signer
  for:
  - notes
- id: owner
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  fn: owner()(address)
  is: '0x5179716F40C8808eeE0EFf45433Ee6BB9f1569bA'
  says: the owner at the block
  for:
  - action
  - justification
  - whose
- id: ownercode
  code: '0x5179716f40c8808eee0eff45433ee6bb9f1569ba'
  is: empty
  says: the owner is a live account without code
  for:
  - notes
- id: public
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  fn: isPublic()(bool)
  is: true
  says: the public sale is on at the block
  for:
  - what
- id: pubopen
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  fn: shop(uint256)()
  args:
  - 1
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: incorrect_funds
  says: the unsigned mint passes the closed and public guards and only asks for the price
  for:
  - what
- id: pubset
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  data: '0xfdab3b3f0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Ownable: caller is not the owner'
  says: the isPublic setter is owner-only
  for:
  - what
- id: pubset-owner
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  data: '0xfdab3b3f0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5179716F40C8808eeE0EFf45433Ee6BB9f1569bA'
  is: 0x
  says: the owner can switch the public sale off
  for:
  - notes
- id: withdrawer
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  fn: withdrawalAddress()(address)
  is: '0x5179716F40C8808eeE0EFf45433Ee6BB9f1569bA'
  says: the sale's ETH goes out only to the owner's chosen recipient
  for:
  - whose
- id: no1271
  selector: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 entry
  for:
  - notes
- id: name
  call: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  fn: name()(string)
  is: Bentonville Film Festival 2022
  says: the collection's on-chain name
  for:
  - notes
- id: same-price-signed
  bytecode: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  has: 3482600f54
  says: the signed shop compares msg.value with the price in slot 0x0f
  for:
  - notes
- id: same-price-public
  bytecode: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  has: 3481600f54
  says: the public shop compares msg.value with the same slot 0x0f
  for:
  - notes
- id: same-counter
  bytecode: '0xb37c9ea5d300f84753a306432a4b47de0016cabf'
  has: '33600090815260126020'
  says: both paths add to the caller's counter in mapping slot 0x12
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b37c9ea5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: reopened: the public sale that makes the signed path redundant is an owner-settable flag (0xfdab3b3f);
    switched off, the signed shop is the only mint path, so keep the PQ-17 notice and state that the public sale
    is open at the block (the card was edited after this answer)'
- who: reader-31, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NFT sale (unverified). The signed shop(uint256,bytes) mints to a buyer with the stored signer''s
    signature, and the public shop(uint256) does the same on the same terms (price slot 0x0f, cap, per-buyer counter).
    The public sale is on at the block, but the owner, a live EOA, can switch it off with 0xfdab3b3f, leaving the
    signed shop as the only mint. The owner can also replace the signer. Re-rated LOW -> INFORMATIONAL PQ-17, liveness,
    per the lead''s ruling on #874 (a signed path a live owner can make the only way is not redundant for good).
    Candidate on bytecode evidence. History: the author filed PQ-17; the first refuter argued removal; the reader
    rewrote the card as a removal; the second refuter objected under ''reopened''; the lead ruled; the reader restored
    the PQ-17 card with both refuters'' checks.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: shop(uint256,bytes) checks the stored verifySigner (invalid_signature probe); the owner-only setVerifySigner and isPublic setter: eth_calls at the block"
  claims: "51141a790a677c09e8d0a3572c99471bd52e8feafa82007a4e96f3fe93d6a642"
related: []
---

## What happens

This NFT sale mints to a buyer who sends the price, either openly while the public sale is on, or with a signature from one stored signer key. The public sale is open at the block, but the owner can switch it off; signed mints then stop if the signer's account takes real code.

## Evidence

- [Bytecode](https://etherscan.io/address/0xb37c9ea5d300f84753a306432a4b47de0016cabf#code): shop(uint256,bytes) rejects a wrong signature with invalid_signature; verifySigner() is an account with no code.

## Reviewer notes

### Mechanism

Unverified code (heimdall decompile plus eth_call probes). shop(uint256,bytes) (0xd8701554) requires isClosed false, then recovers the signature over the eth-signed keccak of key() ('BFF2022'), group() ('init') and msg.sender, and requires the recovered address to equal verifySigner (slot 16, bytes 2-21), else reverts invalid_signature. With a state override that set verifySigner to a test key and isPublic false, a signature by that key over that digest minted, the same signature from another sender reverted, and with the real signer it reverted: so the comparison is with the stored key, not the caller. setVerifySigner (0xe0d11a47) is onlyOwner; the owner is an account with no code. shop(uint256) (0xda69c083) mints without a signature when isPublic is true; the owner sets isPublic with 0xfdab3b3f. The signer 0x9441ac38... has nonce 0: it only signs off-chain. Ruling (the lead, #874): the public shop(uint256) mints on the same terms at the block (same price slot 0x0f, cap and per-buyer counter), but the owner, a live EOA, can switch it off with 0xfdab3b3f, leaving the signed shop as the only mint; a path a live owner can make the only way is not redundant for good, so the PQ-17 notice stays and states that the public sale is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct path: shop(uint256) mints without a signature while isPublic is true (it is at the block), but the owner can turn isPublic off, so the signed path can be needed again.
- Ruled out: an ERC-1271 path: the bytecode holds no isValidSignature selector (0x1626ba7e).
- Ruled out: the ETH held: withdraw(address,uint256) is a 2,300-gas transfer, but only withdrawalAddress (the owner) calls it with no signature and picks the recipient, so nothing is locked by a signature.
- Ruled out: a fixed gas amount for the recovery: none found; the code forwards gas to the precompile.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
