---
id: sixthsocietynftsalewithsig-109a6876-rotate-signer-before-migrating
format: 2
title: 'Sixth Society NFT sale: replace the operator key before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks until the operator account moves to real code, and the admin can grant the role to
  another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  name: SixthSocietyNFTSaleWithSig
  code: verified
  code_url: https://etherscan.io/address/0x109a68761a7d9a99949e9da0363244861eff6a22#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Grant the operator role to another key with grantRole before the current operator's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  file: SixthSocietyNFTSaleWithSig.sol
  line: 2654
  has: address recoveredAddress = ecrecover(
  says: _verifySignature recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: role
  source: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  file: SixthSocietyNFTSaleWithSig.sol
  line: 2662
  has: '!hasRole(OPERATOR_ROLE, recoveredAddress)'
  says: the signature is refused unless the recovered address holds the operator role
  for:
  - evidence-1
  - justification
  - what
- id: buycall
  source: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  file: SixthSocietyNFTSaleWithSig.sol
  line: 3000
  has: _verifySignature(nftAddr, _msgSender(), buyNFTWithSig),
  says: buy requires that signature check
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: grant
  source: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  file: SixthSocietyNFTSaleWithSig.sol
  line: 1201
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: grantRole gives a role, callable by a holder of that role's admin role
  for:
  - action
  - evidence-3
  - justification
- id: revoke
  source: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  file: SixthSocietyNFTSaleWithSig.sol
  line: 1216
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: revokeRole removes a role, callable by a holder of that role's admin role
  for:
  - evidence-3
- id: roleadmin
  call: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the operator role is administered by the default admin role
  for:
  - action
  - evidence-3
  - justification
- id: admin
  call: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x329a8a9e8c4d69a288db0f831da9acd9518142bf'
  is: true
  says: 0x329a…42bf holds the default admin role
  for:
  - action
  - evidence-3
  - justification
- id: admin-eoa
  code: '0x329a8a9e8c4d69a288db0f831da9acd9518142bf'
  is: empty
  says: the admin account has no code
  for:
  - evidence-3
- id: signer-role
  call: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x97667070c54ef182b0f5858b034beac1b6f3089aa2d3188bb1e8929f4fa9b929'
  - '0x39b0b692e72519b745064938c850df8029847af2'
  is: true
  says: 0x39b0…7af2 holds the operator role
  for:
  - action
  - evidence-2
- id: signer-eoa
  code: '0x39b0b692e72519b745064938c850df8029847af2'
  is: empty
  says: the operator account has no code
  for:
  - evidence-2
- id: buytx
  tx: '0x4f7bd76ed8034309b66ec23fd9b026b613e67f4814a46cd5ac0912faf7a99a9d'
  to: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  ok: true
  says: a buy call to this contract succeeded
  for:
  - evidence-2
- id: recovered
  call: '0x0000000000000000000000000000000000000001'
  data: '0xc1293446634957cc5f39ac11e8c976929aca165643dd764c8f2136772f4dd443000000000000000000000000000000000000000000000000000000000000001c2052baa1ee211af982d66b4d5b1e6764371d9d016e984130c48754bf883fa34518e5fb15117ccf0e721137b9a762cdb49c1b10e2fe0554618302d2bb40e22d92'
  is: '0x00000000000000000000000039b0b692e72519b745064938c850df8029847af2'
  says: that purchase's digest and signature recover 0x39b0…7af2
  for:
  - evidence-2
- id: sale
  call: '0x109a68761a7d9a99949e9da0363244861eff6a22'
  fn: saleNFTParams(address)(address,uint256,uint256,uint256)
  args:
  - '0xf14c9b81cc4ba8569d4ff125951c349e5f828ae0'
  is:
  - '0x2762f8c63241DC58f055dA75DDf51F4a27df86a3'
  - 10
  - 50000
  - 155
  says: the sale for the NFT bought in that purchase is set, with holder 0x2762…86a3
  for:
  - what
- id: holder-balance
  call: '0xf14c9b81cc4ba8569d4ff125951c349e5f828ae0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2762f8c63241dc58f055da75ddf51f4a27df86a3'
  is: 0
  says: the sale's holder holds none of those NFTs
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
- who: r-109a6876, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SixthSocietyNFTSaleWithSig sells NFTs through buy, which accepts a purchase only when ecrecover
    returns an account holding the operator role; the code has no ERC-1271 path and buyOnBehalf is operator-only.
    The known operator (no code, 617 transactions) is presumed live; nothing breaks unless it moves to real code:
    a migration notice, INFORMATIONAL, PQ-17 (was LOW). The admin (no code, 176 transactions) holds the role''s
    admin and can grant the operator role to another key first. The one sale on record has no NFTs left at its holder,
    so buy is dormant, not closed: an operator can open a sale or change the holder. The contract holds 0 ETH, so
    whose stays empty. Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buy needs _verifySignature (line 3000), which ecrecovers and requires OPERATOR_ROLE (2654-2662); no 1271 selector; EOA admin 0x329a holds DEFAULT_ADMIN_ROLE, which administers the role"
  claims: "e94962023cdd113eedb23bc2785a85f1514c86574aa06f96c70537d56879b2f5"
related: []
---

## What happens

Buyers pay through buy only with an ECDSA signature from a holder of the operator role; the code never asks a signer with code. If the operator's account moves to real code, its signatures stop counting; an EIP-7702 delegation keeps working. The sale used on record has no NFTs left at its holder.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x109a68761a7d9a99949e9da0363244861eff6a22#code) recovers the signature with ecrecover and accepts it only from a holder of the operator role.
- A [purchase](https://etherscan.io/tx/0x4f7bd76ed8034309b66ec23fd9b026b613e67f4814a46cd5ac0912faf7a99a9d) carries a signature of 0x39b0…7af2, an account without code that holds the operator role.
- The admin [0x329a…42bf](https://etherscan.io/address/0x329a8a9e8c4d69a288db0f831da9acd9518142bf), an account without code, can grant and revoke the operator role.

## Reviewer notes

### Mechanism

buy (line 3000) requires _verifySignature, which recovers the operator's EIP-712 signature with ecrecover (line 2654) and returns false unless the recovered address holds OPERATOR_ROLE (lines 2661-2662). The code holds neither ERC-1271 selector. The admin role of OPERATOR_ROLE is DEFAULT_ADMIN_ROLE (getRoleAdmin returns 0x00), held by 0x329a…42bf, an account without code with 176 transactions; grantRole and revokeRole (lines 1201, 1216) need that role. The purchase in transaction 0x4f7b…a99a carries v=28 and r, s; its digest, built from DOMAIN_SEPARATOR and BUY_TYPEHASH read at block 16,683,506 and the decoded struct, recovers 0x39b0…7af2, which holds OPERATOR_ROLE at the block. The sale used there is for the NFT 0xf14c…8ae0 (Sixth Society Founding Member); its holder 0x2762…86a3 still approves this contract but holds none of those NFTs, so buy for that sale stops at NFTS_NOT_SOLD. An operator can open a new sale with setSale (lines 2452-2455). buyOnBehalf lets an operator hand out NFTs by a direct call without a signature (line 3147).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an operator with code: neither isValidSignature selector is in the code, and _verifySignature has no code branch (lines 2654-2665).
- Ruled out: other holders of the operator role and other sales cannot be listed from storage (the role set is not enumerable, sales are a mapping); the deployer 0x329a…42bf no longer holds the operator role at the block.
- Ruled out: a rated finding: the operator signs fresh authorisations for each purchase, so no other party holds a signature that a later on-chain check could void; nothing fails under the change unless the operator migrates.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
