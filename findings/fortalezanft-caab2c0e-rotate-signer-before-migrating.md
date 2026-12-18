---
id: fortalezanft-caab2c0e-rotate-signer-before-migrating
format: 2
title: NFT minting stops if the owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; an admin can name a new owner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56'
  name: FortalezaNFT
  code: verified
  code_url: https://etherscan.io/address/0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56#code
  copies: 1
  upgradeable: 'no'
  admin: '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Name a new owner with transferOwnership, to an account that keeps its ECDSA key, before the owner account
  takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56'
  file: contracts/Fortaleza1155.sol
  lines:
  - 147
  - 160
  has: owner ==
  says: verifySign requires that ecrecover of the signed hash returns the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56'
  file: contracts/Fortaleza1155.sol
  line: 103
  has: verifySign(_tokenURI, msg.sender, sign);
  says: mint checks the owner's signature before minting
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56'
  file: contracts/Fortaleza1155.sol
  lines:
  - 71
  - 83
  has: owner = newOwner;
  says: transferOwnership, callable by an ADMIN_ROLE holder, stores a new owner and grants it the role
  for:
  - action
  - evidence-2
  - justification
- id: admin
  call: '0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
  is: true
  says: the current owner holds ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56'
  fn: owner()(address)
  is: '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
  says: the stored owner whose signature mint requires
  for:
  - evidence-2
- id: ownercode
  code: '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: ownernonce
  nonce: '0xca3af649da2464c218c23ca5ec6d2ec63c47a4d2'
  is: 10
  says: the owner account has sent 10 transactions
  for:
  - notes
- id: tracker
  storage: '0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56'
  slot: 6
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the token id counter is 1
  for:
  - what
- id: ctor
  source: '0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56'
  file: contracts/Fortaleza1155.sol
  line: 57
  has: _tokenIdTracker.increment();
  says: the constructor sets the counter to 1; each mint increments it
  for:
  - what
- id: exists1
  call: '0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56'
  fn: exists(uint256)(bool)
  args:
  - 1
  is: false
  says: token id 1, the first a mint would create, has no supply
  for:
  - what
- id: erc1155
  source: '0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56'
  file: contracts/Fortaleza1155.sol
  lines:
  - 12
  - 15
  has: ERC1155Burnable,
  says: FortalezaNFT is an ERC-1155 token contract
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
- who: r-caab2c0e, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: FortalezaNFT mint needs the stored owner''s ECDSA signature; the owner (ADMIN_ROLE)
    can transferOwnership. Dormant, nothing minted. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "bf6212c1bb541e509f83b9e7227d75bfad24887a6c25d0ee27d9f7942a568c93"
related: []
---

## What happens

This ERC-1155 contract mints a new token only with a signature by its stored owner, checked with ecrecover. If the owner account takes real code, mint approvals stop verifying; an EIP-7702 delegation keeps working. No token has been minted yet.

## Evidence

- [verifySign](https://etherscan.io/address/0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56#code) requires that ecrecover of the signed message returns the stored owner.
- [transferOwnership](https://etherscan.io/address/0xcaab2c0ef4ccbef29dbd578f477d0bb1c8aedf56#code) lets an admin set a new owner; the current owner holds the admin role.

## Reviewer notes

### Mechanism

mint (lines 93-110) marks the nonce used, then verifySign (lines 139-162) hashes this contract, the caller, the token URI and the nonce, wraps it in the eth_sign prefix and requires ecrecover to return the stored owner (slot 12). There is no other mint path and no ERC-1271 branch. transferOwnership (lines 71-85) is onlyRole(ADMIN_ROLE): it revokes the old owner's role, stores the new owner and grants it the role. At the block the owner is an account without code (nonce 10) that holds ADMIN_ROLE. Because onlyRole checks msg.sender, the owner can still call transferOwnership by a direct call after its account takes real code. The token id counter (slot 6) is 1, its value after the constructor's increment, so mint has never succeeded.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: verifySign compares the ecrecover result with owner only (lines 147-161).
- Ruled out: a direct mint by the owner without a signature: mint always calls verifySign (line 103).
- Ruled out: a fixed gas amount: ecrecover is the Solidity built-in, which forwards the gas it needs.
- Ruled out: other admin holders: getRoleAdmin(ADMIN_ROLE) is the default admin role, which the owner does not hold; whether any other account holds ADMIN_ROLE needs the RoleGranted logs and is not claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
