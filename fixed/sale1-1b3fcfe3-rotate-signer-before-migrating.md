---
id: sale1-1b3fcfe3-rotate-signer-before-migrating
format: 2
title: NFT sale stops accepting its price signer if that key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the price signer moves to real code; the factory's admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1b3fcfe3668151b16255f3f9190762ffe535e898'
  name: Sale1
  code: verified
  code_url: https://etherscan.io/address/0x1c6ad7c6cb78b2fbe4e7f6b857929a9c1d9622f0#code
  proxy_of: '0x1c6ad7c6cb78b2fbe4e7f6b857929a9c1d9622f0'
  copies: 9
  family: b701d791a0a5d11714f9bd1a2497d8ed
  upgradeable: 'no'
value:
  usd: 59
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant PRICE_FEED_ROLE to a new key and revoke the old one on the factory before the old key's account moves
  to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x1c6ad7c6cb78b2fbe4e7f6b857929a9c1d9622f0'
  file: src/template1/Sale1.sol
  line: 516
  has: address signer = ECDSA.recover(
  says: the buy quote's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: role-required
  source: '0x1c6ad7c6cb78b2fbe4e7f6b857929a9c1d9622f0'
  file: src/template1/Sale1.sol
  line: 523
  has: if (factory.hasRole(PRICE_FEED_ROLE, signer) == false) {
  says: the recovered address must hold PRICE_FEED_ROLE in the factory; no code or ERC-1271 check comes first
  for:
  - action
  - evidence-1
  - justification
  - what
- id: role-const
  source: '0x1c6ad7c6cb78b2fbe4e7f6b857929a9c1d9622f0'
  file: src/Constants.sol
  line: 7
  has: PRICE_FEED_ROLE = keccak256("PRICE_FEED_ROLE")
  says: PRICE_FEED_ROLE is the hash of its name
  for:
  - what
- id: mint
  source: '0x1c6ad7c6cb78b2fbe4e7f6b857929a9c1d9622f0'
  file: src/template1/Sale1.sol
  line: 228
  has: nft.mint(_msgSender(), _paymentSignature.amount);
  says: buy mints NFTs to the buyer
  for:
  - what
- id: oz-version
  source: '0x1c6ad7c6cb78b2fbe4e7f6b857929a9c1d9622f0'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 2
  has: last updated v4.8.0
  says: the ECDSA library is OpenZeppelin 4.8.0, which only recovers and has no ERC-1271 path
  for:
  - what
- id: factory
  call: '0x1b3fcfe3668151b16255f3f9190762ffe535e898'
  fn: factory()(address)
  is: '0xf807e8a3635b11b56767a56e77267eb871fef89a'
  says: the sale's factory
  for:
  - what
- id: has-role
  call: '0xf807e8a3635b11b56767a56e77267eb871fef89a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xda2b0f370bd2974923a71e73c465a6368d3708f6b738cc46b9a1ac650e1de010'
  - '0x66542ca606b09cadd7515d4dc396f2575cc1e886'
  is: true
  says: the address that signed the sale's purchases holds PRICE_FEED_ROLE in the factory
  for:
  - what
- id: signer-eoa
  code: '0x66542ca606b09cadd7515d4dc396f2575cc1e886'
  is: empty
  says: that signer is a plain account today
  for:
  - what
- id: sold-now
  call: '0x1b3fcfe3668151b16255f3f9190762ffe535e898'
  fn: sold()(uint256)
  is: '2'
  says: units sold at the block
  for:
  - what
- id: sold-dec
  call: '0x1b3fcfe3668151b16255f3f9190762ffe535e898'
  fn: sold()(uint256)
  is: '2'
  at: 24022515
  says: units sold at block 24,022,515 (16 December 2025), the same count
  for:
  - what
- id: sold-before
  call: '0x1b3fcfe3668151b16255f3f9190762ffe535e898'
  fn: sold()(uint256)
  is: '0'
  at: 23996146
  says: nothing was sold the block before the first purchase
  for:
  - evidence-2
- id: sold-first
  call: '0x1b3fcfe3668151b16255f3f9190762ffe535e898'
  fn: sold()(uint256)
  is: '1'
  at: 23996147
  says: one unit was sold in that block
  for:
  - evidence-2
- id: buy-tx
  tx: '0x1efe0312fd9c25fab807f2a715aeb0541e014027be7c6e6c444e6f15009a764e'
  to: '0x1b3fcfe3668151b16255f3f9190762ffe535e898'
  ok: true
  says: a successful call to this sale in block 23,996,147
  for:
  - evidence-2
- id: grant-sel
  selector: '0x20044126110a3b84d9ec01377cb5a679f1e6140d'
  fn: grantRole(bytes32,address)
  says: the factory's implementation has grantRole
  for:
  - action
  - justification
- id: revoke-sel
  selector: '0x20044126110a3b84d9ec01377cb5a679f1e6140d'
  fn: revokeRole(bytes32,address)
  says: the factory's implementation has revokeRole
  for:
  - action
- id: role-admin
  call: '0xf807e8a3635b11b56767a56e77267eb871fef89a'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xda2b0f370bd2974923a71e73c465a6368d3708f6b738cc46b9a1ac650e1de010'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the admin of PRICE_FEED_ROLE is the default admin role
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1b3fcfe3, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-32, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT sale stops accepting its price signer if that key moves to real code. Sale1 sells NFTs for a
    price quote signed by a key that holds PRICE_FEED_ROLE in its factory. It recovers that key with ECDSA only,
    so a signer whose account takes real code stops counting. The sold count has been 2 since December 2025; the
    signer is a plain account with the role. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating), impact
    liveness, whose None. Refuter: agree.'
- who: "reader-32"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Sale1 _verifyBuySignature recovers with ECDSA and requires PRICE_FEED_ROLE (Sale1.sol:516,523); no ERC-1271; checks ok."
  claims: "5a7c15b549667725fdac5131f64f65ac5953940c8e49b78d8f1f51ec74194ae9"
related: []
---

## What happens

Sale1 sells NFTs for a price quote signed by a key that holds PRICE_FEED_ROLE in its factory. It recovers that key with ECDSA only, so a signer whose account takes real code stops counting. The sold count has been 2 since December 2025; the signer is a plain account with the role.

## Evidence

- [_verifyBuySignature](https://etherscan.io/address/0x1c6ad7c6cb78b2fbe4e7f6b857929a9c1d9622f0#code) recovers the quote's signer with ECDSA and requires PRICE_FEED_ROLE in the factory.
- [The sale's first purchase](https://etherscan.io/tx/0x1efe0312fd9c25fab807f2a715aeb0541e014027be7c6e6c444e6f15009a764e), in December 2025, passed this check.

## Reviewer notes

### Mechanism

buy (Sale1.sol line 160) calls _verifyBuySignature, which recovers the signer of the price quote with OpenZeppelin 4.8.0 ECDSA.recover (lines 516-521) and reverts unless factory.hasRole(PRICE_FEED_ROLE, signer) (line 523). otc does the same with OTC_SIGNER_ROLE or the default admin role (lines 561-573). There is no ERC-1271 path and no code-size check, so a signer account that takes real code recovers to nothing under EIP-8151 and is refused. The role lives in the factory (an EIP-1967 proxy); its implementation has grantRole and revokeRole, and the role's admin is the default admin role. The sale is a 45-byte clone of 0x1c6ad7c6cb78b2fbe4e7f6b857929a9c1d9622f0. At the block it is not paused, its fund state is LOCK and sold is 2, as it was in December 2025.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: A direct-call shortcut: buy and otc both need a signed quote, and no function sells without one, so this is not a lost shortcut (PQ-19).
- Ruled out: Other copies of Sale1 code (8 more addresses): not read here; each has its own state and signer.
- Ruled out: A replay: none is cited, and no recovery by this address's own check is replayed.

### Questions

- Who holds the factory's default admin role (the admin of PRICE_FEED_ROLE), and does any other key hold PRICE_FEED_ROLE? Only RoleGranted logs on the factory show it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
