---
id: michelin3xplorerclub-42f034c6-rotate-signer-before-migrating
format: 2
title: Michelin 3xplorer Club mint signer must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Mint coupons stop working if the one signer key moves to real code; its admin can grant the role
  to a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x42f034c6166b580b566d563f289a5aea314e2a78'
  name: Michelin3xplorerClub
  code: verified
  code_url: https://etherscan.io/address/0xbe944938c1c3e79c22a84c79edcbc0bef2bf3f9f#code
  proxy_of: '0xbe944938c1c3e79c22a84c79edcbc0bef2bf3f9f'
  copies: 2
  family: 71cc24b9e7d67aca44b69bb05d534a39
  upgradeable: 'yes'
  admin: '0x04ac4b2f088ffb718feba136522c1b4f69cf2639'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key with grantRole and switch coupons to it before the signer account takes
  real code.
evidence_level: source
checks:
- id: mint
  source: '0xbe944938c1c3e79c22a84c79edcbc0bef2bf3f9f'
  file: contracts/erc721/extensions/ERC721CouponExtension.sol
  lines:
  - 17
  - 20
  has: _checkCoupon(0, price, amount, deadline, signature);
  says: mint checks a coupon before forwarding the payment and minting
  for:
  - evidence-1
  - what
- id: recover
  source: '0xbe944938c1c3e79c22a84c79edcbc0bef2bf3f9f'
  file: contracts/extensions/CouponExtension.sol
  line: 45
  has: address signer = message.recover(signature);
  says: the coupon's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0xbe944938c1c3e79c22a84c79edcbc0bef2bf3f9f'
  file: contracts/extensions/CouponExtension.sol
  lines:
  - 47
  - 49
  has: if (!hasRole(SIGNER_ROLE, signer)) {
  says: the recovered signer must hold the signer role, else the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xbe944938c1c3e79c22a84c79edcbc0bef2bf3f9f'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 151
  - 153
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: the role's admin grants a role by a direct call
  for:
  - action
  - justification
- id: roleadmin
  call: '0x42f034c6166b580b566d563f289a5aea314e2a78'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role's admin is DEFAULT_ADMIN_ROLE
  for:
  - action
- id: admin
  call: '0x42f034c6166b580b566d563f289a5aea314e2a78'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x65d7ed684070Cd8C26FBf0cbabc39E1f1bC5e187'
  says: the holder of DEFAULT_ADMIN_ROLE is the same key as the signer
  for:
  - action
  - justification
- id: signer1
  call: '0x42f034c6166b580b566d563f289a5aea314e2a78'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '1'
  says: one key holds the signer role
  for:
  - justification
  - what
- id: signer1addr
  call: '0x42f034c6166b580b566d563f289a5aea314e2a78'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - '0'
  is: '0x65d7ed684070Cd8C26FBf0cbabc39E1f1bC5e187'
  says: the signer key
  for:
  - what
- id: signercode
  code: '0x65d7ed684070cd8c26fbf0cbabc39e1f1bc5e187'
  is: empty
  says: the signer key's account has no code at the block
  for:
  - what
- id: max
  call: '0x42f034c6166b580b566d563f289a5aea314e2a78'
  fn: maxSupply()(uint256)
  is: '5000'
  says: up to 5,000 tokens can be minted
  for:
  - what
- id: supply
  call: '0x42f034c6166b580b566d563f289a5aea314e2a78'
  fn: totalSupply()(uint256)
  is: '1'
  says: one token has been minted
  for:
  - what
- id: ext
  call: '0x42f034c6166b580b566d563f289a5aea314e2a78'
  fn: initializedExtensions(bytes32)(bool)
  args:
  - '0x04fd8d8d9830abf324bc7f450d04d34746cb989d25fa5293721288bf5c65ee09'
  is: 'true'
  says: the coupon extension is initialized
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
- who: r-42f034c6, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Michelin 3xplorer Club coupon mint needs a SIGNER_ROLE key; that key (also admin)
    can grantRole. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "996b1a23b9680ffd1c6cbb903e5297fa426ed5f3b426cd5b24cdd461f247b786"
related: []
---

## What happens

This NFT sale mints a token only with a coupon that a key holding the signer role signs with ECDSA. One key holds that role and the sale is open: 1 of 5,000 tokens minted. If that key's account takes real code, its coupons stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0xbe944938c1c3e79c22a84c79edcbc0bef2bf3f9f#code) checks each coupon by recovering its signer with ECDSA and requiring the signer role.

## Reviewer notes

### Mechanism

The proxy runs Michelin3xplorerClub. mint (ERC721CouponExtension.sol, lines 17-21) calls _checkCoupon, then forwards msg.value to saleEthRecipient and mints the next token id. _checkCoupon (CouponExtension.sol, lines 43-58) hashes caller, token id 0, price, amount, deadline and the caller's nonce, recovers the signer with OpenZeppelin ECDSA, reverts unless the signer holds SIGNER_ROLE, then checks msg.value equals price and the deadline. mint is the only public mint. At the block SIGNER_ROLE has one member, 0x65d7ed684070cd8c26fbf0cbabc39e1f1bc5e187, an account with no code and nonce 12; it also holds DEFAULT_ADMIN_ROLE, which is SIGNER_ROLE's admin, so it can grant the role to another key by a direct call (grantRole, AccessControlUpgradeable.sol line 151), also after its own account takes code. The coupon extension is initialized, maxSupply is 5,000 and locked, totalSupply is 1, so the sale is open but barely used.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _checkCoupon has none (CouponExtension.sol lines 43-58).
- Ruled out: a signature another party relies on later: the coupon is checked in the same call that mints, so this is not a re-checked signature.
- Ruled out: a closed path: the coupon extension is initialized, maxSupply is 5,000 with 1 minted, and the signer key is set and has no code at the block.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA's ecrecover, which forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
