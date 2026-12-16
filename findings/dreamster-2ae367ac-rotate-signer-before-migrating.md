---
id: dreamster-2ae367ac-rotate-signer-before-migrating
format: 2
title: Dreamster NFT owner must rotate its minting key before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the owner account takes real code; the owner can first hand the role to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00'
  name: Dreamster
  code: verified
  code_url: https://etherscan.io/address/0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00#code
  copies: 2
  family: f71e69b54920ac3c2c18a337106900f8
  upgradeable: 'no'
  admin: '0x0cb6e601d47d4c1091602a95c14d937aceaa45ca'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move ownership to a new key with transferOwnership before the owner account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00'
  file: contracts/Dreamster721.sol
  lines:
  - 164
  - 177
  has: owner ==
  says: verifySign requires ecrecover of the signed hash to equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: mint-sign
  source: '0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00'
  file: contracts/Dreamster721.sol
  line: 87
  has: verifySign(_tokenURI, msg.sender, sign);
  says: mint checks the owner's signature for the caller before minting
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00'
  file: contracts/Dreamster721.sol
  lines:
  - 54
  - 66
  has: owner = newOwner;
  says: transferOwnership, gated by ADMIN_ROLE, replaces the owner and moves ADMIN_ROLE to it
  for:
  - action
  - evidence-2
  - justification
- id: operator-mint
  source: '0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00'
  file: contracts/Dreamster721.sol
  lines:
  - 96
  - 106
  has: onlyRole("OPERATOR_ROLE")
  says: mintAndTransfer mints without a signature for the holder of OPERATOR_ROLE
  for:
  - what
- id: owner
  call: '0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00'
  fn: owner()(address)
  is: '0x0cb6e601d47d4c1091602a95c14d937aceaa45ca'
  says: the stored owner whose signature mint accepts
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-admin
  call: '0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e5f524f4c4500000000000000000000000000000000000000000000'
  - '0x0cb6e601d47d4c1091602a95c14d937aceaa45ca'
  is: true
  says: the owner holds ADMIN_ROLE, so it can call transferOwnership
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x0cb6e601d47d4c1091602a95c14d937aceaa45ca'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
- id: operator
  call: '0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00'
  fn: operator()(address)
  is: '0x30888dee0bdcda8b989fc7662606d3cf71b66709'
  says: the stored operator
  for:
  - what
- id: operator-role
  call: '0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4f50455241544f525f524f4c4500000000000000000000000000000000000000'
  - '0x30888dee0bdcda8b989fc7662606d3cf71b66709'
  is: true
  says: the operator holds OPERATOR_ROLE
  for:
  - what
- id: operator-code
  code: '0x30888dee0bdcda8b989fc7662606d3cf71b66709'
  is: contract
  says: the operator is a contract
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
- who: r-2ae367ac, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: Dreamster mint accepts only an ECDSA signature by the stored owner; the owner,
    an account with no code holding ADMIN_ROLE, can move to a new key with transferOwnership; the operator''s signature-free
    mint stays open; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifySign (Dreamster721.sol:164-177) requires ecrecover to equal the stored owner; transferOwnership (54-68) lets the owner, holding ADMIN_ROLE with no code at the block, rotate it."
  claims: "eade71bbc214956f00957f53796c3d6c3639af6582ed3f075227c9e3f2af7c82"
related: []
---

## What happens

Dreamster NFT lets a caller mint a token when the stored owner key signs for it, checked with ECDSA. If the owner account takes real code, these signatures stop counting; an EIP-7702 delegation keeps working. The operator contract can still mint without a signature.

## Evidence

- [mint](https://etherscan.io/address/0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00#code) requires the signature to recover to the stored owner, with ECDSA only.
- [transferOwnership](https://etherscan.io/address/0x2ae367ac148a4b25acb61ed5cdb0f64d51e0ba00#code) lets the admin, today the owner key, name a new owner.

## Reviewer notes

### Mechanism

mint (Dreamster721.sol, lines 78-94) marks the nonce used and calls verifySign (lines 156-179), which hashes this contract, the caller, the token URI and the nonce under the Ethereum signed-message prefix and requires ecrecover to return the stored owner. There is no ERC-1271 branch. transferOwnership (lines 54-68), gated by ADMIN_ROLE, revokes the old owner's ADMIN_ROLE, sets owner and grants ADMIN_ROLE to the new owner; at the block the owner 0x0cb6e601d47d4c1091602a95c14d937aceaa45ca holds ADMIN_ROLE and has no code, so it can call it directly, even after migrating. mintAndTransfer (lines 96-112) mints without a signature, gated by OPERATOR_ROLE, held at the block by the operator 0x30888dee0bdcda8b989fc7662606d3cf71b66709, a contract. totalSupply is 3 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the owner: verifySign has none (lines 156-179).
- Ruled out: grantRole and revokeRole as the rotation path named earlier: the admin of ADMIN_ROLE is the default admin role (bytes32 0), which the owner does not hold at the block; transferOwnership is the path that works.
- Ruled out: a fault that breaks by itself under EIP-8151: ecrecover is called through Solidity with all gas forwarded, no fixed gas amount.
- Ruled out: other copies: the code-run table lists no proxy or other copy of this code running it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
