---
id: tokencollection-b71a312f-rotate-signer-before-migrating
format: 2
title: Redeem signer is the owner key; rotate it before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Redeem works until the owner's account takes real code; the owner can hand ownership to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb71a312ff8cd4b81b6790cf4b730ab8ee93e2c32'
  name: TokenCollection
  code: verified
  code_url: https://etherscan.io/address/0x58720eea8ce7995ac846f5834e7c8d83e001718a#code
  proxy_of: '0x58720eea8ce7995ac846f5834e7c8d83e001718a'
  copies: 106
  family: 0efa34b997dd6ff691e26f9ac28563c1
  upgradeable: 'no'
  admin: '0x31f3e61407ab33ecf0df1f3d1ef3383cd500722e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new key before the owner's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x58720eea8ce7995ac846f5834e7c8d83e001718a'
  file: contracts/Redeemables.sol
  line: 98
  has: .recover(signature) == signer,
  says: the recovered address is compared with the signer argument
  for:
  - evidence-1
  - justification
  - what
- id: signer
  source: '0x58720eea8ce7995ac846f5834e7c8d83e001718a'
  file: contracts/erc721/TokenCollection.sol
  line: 107
  has: _redeem(redeemableId, quantity, signature, owner(), proof);
  says: redeem passes owner() as the signer
  for:
  - evidence-1
  - justification
  - what
- id: transfer
  source: '0x58720eea8ce7995ac846f5834e7c8d83e001718a'
  file: solady/src/auth/OwnableRoles.sol
  line: 170
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership is owner-only
  for:
  - action
  - justification
- id: guard
  source: '0x58720eea8ce7995ac846f5834e7c8d83e001718a'
  file: solady/src/auth/OwnableRoles.sol
  line: 372
  has: if iszero(eq(caller(), sload(not(_OWNER_SLOT_NOT)))) {
  says: onlyOwner reverts unless the caller is the stored owner
  for:
  - action
  - justification
- id: owner
  call: '0xb71a312ff8cd4b81b6790cf4b730ab8ee93e2c32'
  fn: owner()(address)
  is: '0x31f3e61407ab33ecf0df1f3d1ef3383cd500722e'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x31f3e61407ab33ecf0df1f3d1ef3383cd500722e'
  is: empty
  says: the owner account has no code at the block
  for:
  - justification
  - what
- id: total
  call: '0xb71a312ff8cd4b81b6790cf4b730ab8ee93e2c32'
  fn: totalRedeemables()(uint256)
  is: '1'
  says: one redeemable exists
  for:
  - what
- id: redeemable
  source: '0x58720eea8ce7995ac846f5834e7c8d83e001718a'
  file: contracts/Redeemables.sol
  lines:
  - 83
  - 94
  has: require(redeemable.active, "Not active");
  says: redeem requires the redeemable to be active and within its caps
  for:
  - what
- id: active
  source: '0x58720eea8ce7995ac846f5834e7c8d83e001718a'
  file: contracts/Redeemables.sol
  line: 83
  has: require(redeemable.active, "Not active");
  says: redeem requires the redeemable to be active
  for:
  - what
- id: caps
  call: '0xb71a312ff8cd4b81b6790cf4b730ab8ee93e2c32'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000640000000000000000000000000000000000000000000000000000000000000005000000000000000000000000000000000000000000000000000000000000000500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000042697066733a2f2f6261666b72656961737634626e776f7a66356e6d357574376b69326a62616d716167646f70766f6e7475357873656770376c6f37727234646a6234000000000000000000000000000000000000000000000000000000000000'
  says: redeemable 0 is active, price 0, max 100, 2 redeemed, no merkle root
  data: '0x691ebfb70000000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb71a312f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: redeem signatures are compared with ECDSA only against owner() (no ERC-1271
    branch), which has no code; the owner can transfer ownership; the one redeemable read is active; refuter agreed,
    no objections (the author dropped a disclaimer sentence about EIP-7702 that no check backed).'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem passes owner() as signer (TokenCollection.sol:107), Redeemables.sol:98 compares the recovered address; owner has no code; redeemable 0 active, 2 of 100 redeemed."
  claims: "d9bbd4fd7d2063ba2a89aedf5bab7975c38f9fb01041ccd46e84663112f82c00"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All ten checks re-ran clean at block 26438999, state read through the proxy 0xb71a...c32 and source from the implementation 0x5872...718a. The signature path is real: redeem passes owner() as the signer (TokenCollection.sol:107) and _redeem compares bare-ecrecover output to it (Redeemables.sol:98), no ERC-1271 branch. The owner 0x31f3...722e holds no code today, so the notice is forward-looking: if that account takes real code, redeems stop counting. The path is live, not dormant: one redeemable, active, price 0, max 100 with 2 redeemed, per the caps read. The fix is a simple setting the same key can do: transferOwnership is onlyOwner (solady OwnableRoles:170, guard :372), so the owner can hand ownership to a fresh key before migrating. Users lose nothing but the ability to redeem until then. Impact liveness and INFORMATIONAL migration-notice fit PQ-17."
  claims: "d9bbd4fd7d2063ba2a89aedf5bab7975c38f9fb01041ccd46e84663112f82c00"
related: []
---

## What happens

Redeeming mints tokens only if the signature recovers, with ECDSA, to the current owner. The owner account has no code today; if it takes real code its signatures stop counting. The one redeemable read is active, with 2 of 100 redeemed.

## Evidence

- [redeem](https://etherscan.io/address/0x58720eea8ce7995ac846f5834e7c8d83e001718a#code) passes the owner as the signer, and the check compares the recovered address with it.

## Reviewer notes

### Mechanism

signer: redeem passes owner() as the signer. recover: the recovered address is compared with that signer. transfer and guard: transferOwnership is limited to the owner. owner and ownercode: the owner read at the block, and its code. total, redeemable, active, caps: the guards of the redeem path read at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 106 addresses run this code.
- Ruled out: recover shows a plain comparison of the recovered address with the signer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
