---
id: michelinh3ritage-fad465ca-rotate-signer-before-migrating
format: 2
title: Michelin H3ritage minting stops if its coupon signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the coupon signer moves to real code; the admin can grant the signer role to a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfad465ca1f33024532febae31761255df9cac5f5'
  name: MichelinH3ritage
  code: verified
  code_url: https://etherscan.io/address/0x8b1f2b2e065a206be99f54ec35f49ca081327bb5#code
  proxy_of: '0x8b1f2b2e065a206be99f54ec35f49ca081327bb5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x04ac4b2f088ffb718feba136522c1b4f69cf2639'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Grant the signer role to a new key, and set a new sale recipient, before moving the admin key 0x9563 to
  real code.
evidence_level: source
checks:
- id: recover
  source: '0x8b1f2b2e065a206be99f54ec35f49ca081327bb5'
  file: resources/contracts/extensions/CouponExtension.sol
  line: 45
  has: address signer = message.recover(signature);
  says: the coupon's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: rolecheck
  source: '0x8b1f2b2e065a206be99f54ec35f49ca081327bb5'
  file: resources/contracts/extensions/CouponExtension.sol
  lines:
  - 47
  - 49
  has: if (!hasRole(SIGNER_ROLE, signer)) {
  says: the call reverts unless the recovered address holds the signer role
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x8b1f2b2e065a206be99f54ec35f49ca081327bb5'
  file: resources/contracts/erc721/extensions/ERC721CouponExtension.sol
  lines:
  - 17
  - 18
  has: _checkCoupon(0, price, amount, deadline, signature);
  says: mint checks a coupon before minting
  for:
  - what
- id: pay
  source: '0x8b1f2b2e065a206be99f54ec35f49ca081327bb5'
  file: resources/contracts/erc721/extensions/ERC721CouponExtension.sol
  line: 19
  has: saleEthRecipient.transfer(msg.value);
  says: the sale's ETH goes straight to saleEthRecipient with a 2,300-gas transfer
  for:
  - action
  - whose
- id: setrecipient
  source: '0x8b1f2b2e065a206be99f54ec35f49ca081327bb5'
  file: resources/contracts/extensions/CouponExtension.sol
  line: 39
  has: function setSaleEthRecipient(address payable _saleEthRecipient) public virtual onlyRole(DEFAULT_ADMIN_ROLE)
  says: the admin can change the sale recipient
  for:
  - action
- id: grant
  source: '0x8b1f2b2e065a206be99f54ec35f49ca081327bb5'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant a role to another key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: roleadmin
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the signer role is administered by the default admin role
  for:
  - what
- id: signer
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  - 0
  is: '0x95632535911f2D475e4d3cF5C5007bcaAE23de84'
  says: the coupon signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signercount
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0xe2f4eaae4a9751e85a3e4a7b9587827a877f29914755229b07a7b2da98285f70'
  is: 1
  says: there is one coupon signer
  for:
  - evidence-2
- id: admin
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x95632535911f2D475e4d3cF5C5007bcaAE23de84'
  says: the default admin is the same key as the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincount
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: there is one default admin
  for:
  - evidence-2
- id: recipient
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: saleEthRecipient()(address)
  is: '0x95632535911f2D475e4d3cF5C5007bcaAE23de84'
  says: the sale's ETH goes to the same key
  for:
  - action
  - evidence-2
  - whose
- id: signercode
  code: '0x95632535911f2d475e4d3cf5c5007bcaae23de84'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0x95632535911f2d475e4d3cf5c5007bcaae23de84'
  is: 167
  says: the signer key has sent 167 transactions
  for:
  - what
- id: supply
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: totalSupply()(uint256)
  is: 694
  says: 694 tokens are minted
  for:
  - what
- id: max
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: maxSupply()(uint256)
  is: 1500
  says: the cap is 1,500 tokens
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xfad465ca1f33024532febae31761255df9cac5f5'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: supply-at-last-mint
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: totalSupply()(uint256)
  is: 694
  at: 18570895
  says: already 694 tokens at block 18,570,895 (2023-11-14)
  for:
  - what
- id: supply-before
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: totalSupply()(uint256)
  is: 693
  at: 18570894
  says: '693 tokens one block earlier: token 694 was the last mint'
  for:
  - what
- id: last-mint-tx
  tx: '0xebbe1e03f2520af1449be19d54ac159d614530e107f3594ec52fd348104e59b0'
  to: '0xfad465ca1f33024532febae31761255df9cac5f5'
  ok: true
  says: the mint of token 694, at block 18,570,895
  for:
  - what
- id: no-burn
  selector: '0x8b1f2b2e065a206be99f54ec35f49ca081327bb5'
  fn: burn(uint256)
  absent: true
  says: no public burn, so an unchanged totalSupply means no mints
  for:
  - what
- id: unlocked
  call: '0xfad465ca1f33024532febae31761255df9cac5f5'
  fn: maxSupplyLocked()(bool)
  is: false
  says: the max supply is not locked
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
- who: r-fad465ca, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2/facts: minting has been dormant since token 694 was minted at block 18,570,895 (2023-11-14),
    with totalSupply unchanged and no burn since. The card presents minting as live with activity ''not established''.
    It should state that minting is dormant and that the live admin/signer could restart it. (the card was edited
    after this answer)'
- who: reader-83, the reader who settled the row (also its author)
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Michelin H3ritage proxy: mint accepts only a coupon that ECDSA-recovers to the single SIGNER_ROLE
    key, with no ERC-1271 path and no unsigned mint; that key is also the only admin and the sale ETH recipient,
    and can grant the role to a new key. LOW to INFORMATIONAL: a migration notice. The refuter objected that the
    card treated minting as live; I added that no token has been minted since block 18,570,895 (2023-11-14), that
    the cap is unlocked and the live admin can restart minting, with the refuter''s checks supply-at-last-mint,
    supply-before, last-mint-tx, no-burn and unlocked.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint requires a coupon ECDSA-recovered to the single SIGNER_ROLE key, with no ERC-1271 selector and no unsigned mint; the key is the only admin and can grant the role; supply reads 693 then 694 at block 18,570,895 and 694 at the block with no burn, so minting is dormant but the unlocked cap lets the admin restart it. INFORMATIONAL fits."
  claims: "9a1ed24ab1eb632780d84fec84f6dc79e17459cc38f4cb6afecd53605f2a3f31"
related: []
---

## What happens

This NFT mints only against a coupon signed with ECDSA by the signer role's key; 694 of 1,500 exist, none minted since November 2023. If that key's account takes real code, coupons fail until the admin grants the role to another key. The cap is not locked; the live admin could restart minting.

## Evidence

- The [verified source](https://etherscan.io/address/0x8b1f2b2e065a206be99f54ec35f49ca081327bb5#code) recovers the coupon's signer with ECDSA and reverts unless it holds the signer role.
- The one [signer](https://etherscan.io/address/0x95632535911f2D475e4d3cF5C5007bcaAE23de84) is also the only admin and the sale's ETH recipient, and can grant the role to another key.

## Reviewer notes

### Mechanism

mint (ERC721CouponExtension.sol, lines 17-23) calls _checkCoupon (CouponExtension.sol, lines 43-58), which hashes the buyer, price, amount, deadline and nonce, recovers the signer with OpenZeppelin ECDSA and reverts with CouponExtension_WrongSigner unless the signer holds SIGNER_ROLE. mint then forwards msg.value to saleEthRecipient with transfer (2,300 gas) and mints. SIGNER_ROLE's admin role is DEFAULT_ADMIN_ROLE, so grantRole and revokeRole (AccessControlUpgradeable.sol, lines 151 and 166) let the admin replace the signer. At the block the single signer, the single admin and saleEthRecipient are all 0x9563…de84, an account with no code and nonce 167. The proxy is upgradeable by ProxyAdmin 0x04ac…2639, owned by 0x99b4…13ce (no code, nonce 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _checkCoupon uses ECDSA.recover only (CouponExtension.sol line 45) and compares with hasRole (line 47).
- Ruled out: a second mint path without a coupon: the implementation's only mint is ERC721CouponExtension.mint; ERC721Base and the max-supply extension have no mint function.
- Ruled out: a closed sale: totalSupply 694 is below maxSupply 1,500, maxSupplyLocked is false, and the coupon extension is initialized; coupon deadlines are per coupon and not stored.
- Ruled out: a gas amount fixed in code: OpenZeppelin ECDSA calls the precompile with all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a related point kept in the action: saleEthRecipient is the same key, and mint pays it with a 2,300-gas transfer, so paid mints would also fail if that account's new code cannot take such a transfer; setSaleEthRecipient (admin only) changes it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
