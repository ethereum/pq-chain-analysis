---
id: tokencollection-01c17cad-rotate-signer-before-migrating
format: 2
title: Redeem signer account must rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: The owner() account signs redeem; transferOwnership can replace it before that account takes real
  code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x01c17cad519445c9d67f2aeed2292e62a1c591ef'
  name: TokenCollection
  code: verified
  code_url: https://etherscan.io/address/0x8e246618ac32dbd383d4e35d5c5f45c594225f07#code
  proxy_of: '0x8e246618ac32dbd383d4e35d5c5f45c594225f07'
  copies: 38
  family: c9fb9a4fe002e15c4e068101dfd20956
  upgradeable: 'no'
  admin: '0x57ab1bb893577b2e3f91f979855ec6d913d643ef'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call transferOwnership to a new account before moving the owner account to real code.
evidence_level: source
checks:
- id: name-line
  source: '0x8e246618ac32dbd383d4e35d5c5f45c594225f07'
  file: contracts/erc721/TokenCollection.sol
  line: 13
  has: contract TokenCollection is
  says: the contract declaration line names TokenCollection
  for:
  - name
- id: clone
  bytecode: '0x01c17cad519445c9d67f2aeed2292e62a1c591ef'
  has: 8e246618ac32dbd383d4e35d5c5f45c594225f07
  says: this address embeds the implementation address in its runtime code
  for:
  - notes
- id: redeem-fn
  source: '0x8e246618ac32dbd383d4e35d5c5f45c594225f07'
  file: contracts/erc721/TokenCollection.sol
  lines:
  - 94
  - 108
  has: function redeem(
  says: the whole redeem function, header to closing brace
  for:
  - evidence-1
- id: redeem-owner
  source: '0x8e246618ac32dbd383d4e35d5c5f45c594225f07'
  file: contracts/erc721/TokenCollection.sol
  line: 107
  has: _redeem(redeemableId, quantity, signature, owner(), proof);
  says: redeem passes owner() as the signer argument
  for:
  - evidence-1
  - justification
  - what
- id: recover-cmp
  source: '0x8e246618ac32dbd383d4e35d5c5f45c594225f07'
  file: contracts/Redeemables.sol
  line: 98
  has: .recover(signature) == signer,
  says: the recovered address is compared with the signer argument
  for:
  - evidence-2
  - justification
  - what
- id: active-line
  source: '0x8e246618ac32dbd383d4e35d5c5f45c594225f07'
  file: contracts/Redeemables.sol
  line: 83
  has: require(redeemable.active, "Not active");
  says: _redeem requires the redeemable to be active, else reverts with Not active
  for:
  - what
- id: tf-fn
  source: '0x8e246618ac32dbd383d4e35d5c5f45c594225f07'
  file: solady/src/auth/OwnableRoles.sol
  line: 170
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership carries the onlyOwner modifier
  for:
  - action
  - justification
  - what
- id: tf-guard
  source: '0x8e246618ac32dbd383d4e35d5c5f45c594225f07'
  file: solady/src/auth/OwnableRoles.sol
  line: 372
  has: if iszero(eq(caller(), sload(not(_OWNER_SLOT_NOT)))) {
  says: onlyOwner reverts unless the caller equals the stored owner
  for:
  - action
  - justification
- id: create-fn
  source: '0x8e246618ac32dbd383d4e35d5c5f45c594225f07'
  file: contracts/erc721/TokenCollection.sol
  lines:
  - 56
  - 62
  has: function createRedeemable(
  says: createRedeemable header with its onlyRolesOrOwner guard
  for:
  - what
- id: owner
  call: '0x01c17cad519445c9d67f2aeed2292e62a1c591ef'
  fn: owner()(address)
  is: '0x57AB1bB893577b2E3f91F979855eC6D913D643Ef'
  says: owner() reads this account at the block
  for:
  - what
- id: owner-code
  code: '0x57ab1bb893577b2e3f91f979855ec6d913d643ef'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x57ab1bb893577b2e3f91f979855ec6d913d643ef'
  is: 1158
  says: the owner account has sent 1158 transactions at the block
  for:
  - what
- id: tf-probe
  call: '0x01c17cad519445c9d67f2aeed2292e62a1c591ef'
  from: '0x0000000000000000000000000000000000000001'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000002'
  reverts_with: '0x82b42900'
  says: transferOwnership from another account reverts with the unauthorized selector
  for:
  - notes
- id: tf-ok
  call: '0x01c17cad519445c9d67f2aeed2292e62a1c591ef'
  from: '0x57AB1bB893577b2E3f91F979855eC6D913D643Ef'
  data: '0xf2fde38b0000000000000000000000000000000000000000000000000000000000000002'
  reverts: false
  says: the same transferOwnership call from the owner address does not revert
  for:
  - action
  - what
- id: redeemables
  call: '0x01c17cad519445c9d67f2aeed2292e62a1c591ef'
  fn: totalRedeemables()(uint256)
  is: 0
  says: totalRedeemables reads 0 at the block
  for:
  - what
- id: redeem-probe
  call: '0x01c17cad519445c9d67f2aeed2292e62a1c591ef'
  fn: redeem(uint256,uint256,bytes,bytes32[])
  args:
  - 0
  - 1
  - 0x
  - []
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: Not active
  says: redeem of redeemable 0 reverts with Not active at the block
  for:
  - what
- id: create-ok
  call: '0x01c17cad519445c9d67f2aeed2292e62a1c591ef'
  from: '0x57AB1bB893577b2E3f91F979855eC6D913D643Ef'
  reverts: false
  says: createRedeemable from the owner address does not revert
  data: '0x0daf00bc00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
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
- who: r-0x01c17cad, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The owner() account signs redeem; transferOwnership can replace it before
    that account takes real code.; the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: redeem passes owner() (line 107), the recovered address is compared with it (Redeemables.sol line 98), owner/code/nonce reads, onlyOwner guard with a failing outsider probe and a passing owner probe, state of the signed path stated from reads (totalRedeemables 0, redeem reverts Not active, owner can createRedeemable)."
  claims: "77954234133e5a9d155df5f473a31493a8efe116ba9cceed0a7e75a9febed51a"
related: []
---

## What happens

redeem passes owner() as the signer, and the recovered address must equal it. The owner is an account with no code that has sent 1158 transactions; transferOwnership replaces it. totalRedeemables reads 0 and redeem reverts with Not active; the owner can call createRedeemable.

## Evidence

- [redeem](https://etherscan.io/address/0x8e246618ac32dbd383d4e35d5c5f45c594225f07#code) passes owner() as the signer to the check.
- [The signature check](https://etherscan.io/address/0x8e246618ac32dbd383d4e35d5c5f45c594225f07#code) compares the recovered address with that signer.

## Reviewer notes

### Mechanism

name-line, redeem-fn, redeem-owner: redeem passes owner() to _redeem; recover-cmp: _redeem compares the recovered address with that signer. tf-fn, tf-guard, tf-probe, tf-ok: transferOwnership is guarded by onlyOwner and passes from the owner address. owner, owner-code, owner-nonce: the current owner. redeemables, redeem-probe, active-line: the state of the signed path. create-fn, create-ok: the owner can create a redeemable.

### Checks

- Header facts: this address alone, at block 26,438,999; 38 addresses run this code.
- Ruled out: No ERC-1271 call was looked for in the lines read: recover-cmp shows the comparison with the recovered address.
- Ruled out: The clone check shows this address embeds the implementation address; its own owner, nonce and redeemables are the reads above, made through it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
