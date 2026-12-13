---
id: mintabletoken-6a5ff3ce-rotate-signer-before-migrating
format: 2
title: Rarible token minting stops if its owner key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting works until the owner's account takes real code; the owner can hand ownership to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6a5ff3ceecae9ceb96e6ac6c76b82af8b39f0eb3'
  name: MintableToken
  code: verified
  code_url: https://etherscan.io/address/0x6a5ff3ceecae9ceb96e6ac6c76b82af8b39f0eb3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf03ba06dd459ae597357b491219fcb573f5fe683'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 40
impact: liveness
action: Transfer ownership to a key that stays an account without real code, with transferOwnership, before moving
  the owner's account to real code.
evidence_level: source
checks:
- id: mint
  source: '0x6a5ff3ceecae9ceb96e6ac6c76b82af8b39f0eb3'
  file: MintableToken.sol
  lines:
  - 1015
  - 1016
  has: ecrecover(keccak256(abi.encodePacked(tokenId)), v, r, s)
  says: mint requires the owner to have signed the token id
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x6a5ff3ceecae9ceb96e6ac6c76b82af8b39f0eb3'
  file: MintableToken.sol
  lines:
  - 63
  - 64
  has: function transferOwnership(address newOwner) public onlyOwner
  says: the owner can hand ownership to a new address
  for:
  - action
  - justification
- id: owner
  call: '0x6a5ff3ceecae9ceb96e6ac6c76b82af8b39f0eb3'
  fn: owner()(address)
  is: '0xf03Ba06Dd459AE597357b491219fCb573f5fe683'
  says: the owner at the block
  for:
  - action
  - justification
  - what
- id: ownercode
  code: '0xf03ba06dd459ae597357b491219fcb573f5fe683'
  is: empty
  says: the owner is an account without code at the block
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
- who: r-6a5ff3ce, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (MintableToken.sol:1015-1016) requires owner() == ecrecover(keccak256(tokenId)); no ERC-1271 or other mint path, transferOwnership exists, owner has no code at the block."
  claims: "c16c55bba00a7fd5a2708aa28976e2a1317d691c4249d7df9e945f2703d40b10"
related: []
---

## What happens

Minting needs a signature of the token id by the owner, checked with ecrecover against the owner. If the owner's account takes real code, ecrecover returns nothing and no one can mint. The owner has no direct mint path.

## Evidence

- [mint](https://etherscan.io/address/0x6a5ff3ceecae9ceb96e6ac6c76b82af8b39f0eb3#code) requires the owner to equal the ecrecover of the signed token id.

## Reviewer notes

### Mechanism

mint (line 1015-1016) recovers the signer of keccak256(tokenId) and requires it to equal owner(). The owner is stored in _owner and changes only through transferOwnership or renounceOwnership (lines 54-64, onlyOwner). There is no ERC-1271 path and no other mint function. The owner is an account without code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct owner mint: mint is the only minting function and it always checks the signature (line 1015-1016).
- Ruled out: PQ-19: the owner has no direct call that does what the signed mint does.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
