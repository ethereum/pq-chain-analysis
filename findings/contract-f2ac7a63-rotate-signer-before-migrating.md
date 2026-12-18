---
id: contract-f2ac7a63-rotate-signer-before-migrating
format: 2
title: Launchpad buys stop if its server signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the server key moves to real code; the owner can authorize a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  code: bytecode
  code_url: https://etherscan.io/address/0xf2ac7a63d691679087a5e455af47185c677ce9fe#code
  proxy_of: '0x13704f23ff22840b9f40aa672a1283c17331c998'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb9abdb6d771a18c874aa881a63e6acd667a270e9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant the server permission to a new key and revoke the old one before the server's account moves to real
  code.
evidence_level: bytecode
checks:
- id: sigmsg
  bytecode: '0x13704f23ff22840b9f40aa672a1283c17331c998'
  has: 496e76616c696420736572766572207369676e6572207369676e6174757265
  says: the launchpad code reverts with Invalid server signer signature when a buy's signer is not accepted
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x13704f23ff22840b9f40aa672a1283c17331c998'
  has: 45434453413a20696e76616c6964207369676e6174757265206c656e677468
  says: the launchpad code carries the ECDSA recovery library and its revert texts
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x13704f23ff22840b9f40aa672a1283c17331c998'
  has: 1626ba7e
  absent: true
  says: the launchpad code has no ERC-1271 isValidSignature selector, so a signer with code is never asked
  for:
  - what
- id: signerperm
  call: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  data: '0x127400014dc0374400000000000000000000000000000000000000000000000000000000000000000000000000000000cdaeab17a3b12de59c1f02eb175ea543b1bb8f9d'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: at the block the server permission 0x4dc03744 is granted to the key 0xcdaeab17
  for:
  - evidence-1
  - justification
  - what
- id: signerslot
  storage: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  slot: 254
  is: '0xcdaeab17a3b12de59c1f02eb175ea543b1bb8f9d'
  says: the stored server signer, the slot that changeServerSigner writes, holds 0xcdaeab17
  for:
  - notes
- id: signereoa
  code: '0xcdaeab17a3b12de59c1f02eb175ea543b1bb8f9d'
  is: empty
  says: the server key 0xcdaeab17 has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xcdaeab17a3b12de59c1f02eb175ea543b1bb8f9d'
  is: 11
  says: the server key 0xcdaeab17 has sent 11 transactions, so it is live
  for:
  - notes
- id: buyok
  call: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  from: '0x3333333333333333333333333333333333333333'
  data: '0xffe46a7c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041b6387c727718f6792fa46d4ed84e2ba35a43448771445b36f28cf6b56ebeab8f26ef5d217fdbab41cb58f1283be239fd163f7c9e828d437feac5c7562352abea1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf2ac7a63d691679087a5e455af47185c677ce9fe':
      stateDiff:
        '0xde2151ce27cb79e34685bf66740eed400aae828170ff7d8bdb49b423f9b36f89': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x556dcabca859544be23b3cb6ca8d4537ca4f61015a236298f345c97b9853909f': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x00000000000000000000000000000000000000000000000000000000000000fd': '0x0000000000000000000000005555555555555555555555555555555555555555'
    '0x5555555555555555555555555555555555555555':
      code: '0x00'
  is: 0x
  says: a buy signed by a test key given the permission succeeds once launchpad 7 is on and the fee contract is
    a stub
  for:
  - evidence-1
  - evidence-3
  - what
- id: buyfee
  call: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  from: '0x3333333333333333333333333333333333333333'
  data: '0xffe46a7c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041b6387c727718f6792fa46d4ed84e2ba35a43448771445b36f28cf6b56ebeab8f26ef5d217fdbab41cb58f1283be239fd163f7c9e828d437feac5c7562352abea1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf2ac7a63d691679087a5e455af47185c677ce9fe':
      stateDiff:
        '0xde2151ce27cb79e34685bf66740eed400aae828170ff7d8bdb49b423f9b36f89': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x556dcabca859544be23b3cb6ca8d4537ca4f61015a236298f345c97b9853909f': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: true
  says: the same signed buy against the real fee contract reverts with no reason
  for:
  - evidence-3
  - what
- id: feecall
  call: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  from: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  data: '0x3d558077000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: the fee contract 0x66334a63 reverts the 0x3d558077 call that every buy makes
  for:
  - evidence-3
  - what
- id: feeslot
  storage: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  slot: 253
  is: '0x66334a63cd658e7e65454825c3dd1f396a134f80'
  says: the fee contract a buy calls is 0x66334a63
  for:
  - evidence-3
  - what
- id: feeset
  call: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  from: '0xda540849bcecfa51d283e1426d1108d4f9b094e8'
  data: '0xb5bbd39a0000000000000000000000005555555555555555555555555555555555555555'
  is: 0x
  says: the owner can set another fee contract through 0xb5bbd39a
  for:
  - evidence-3
- id: slotonly
  call: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  from: '0x3333333333333333333333333333333333333333'
  data: '0xffe46a7c00000000000000000000000000000000000000000000000000000000000000070000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000300000000000000000000000033333333333333333333333333333333333333330000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000041b6387c727718f6792fa46d4ed84e2ba35a43448771445b36f28cf6b56ebeab8f26ef5d217fdbab41cb58f1283be239fd163f7c9e828d437feac5c7562352abea1c00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0xf2ac7a63d691679087a5e455af47185c677ce9fe':
      stateDiff:
        '0xde2151ce27cb79e34685bf66740eed400aae828170ff7d8bdb49b423f9b36f89': '0x0000000000000000000000000000000000000000000000000000000000000001'
        '0x00000000000000000000000000000000000000000000000000000000000000fe': '0x00000000000000000000000014791697260e4c9a71f18484c9f997b308e59325'
  reverts_with: Invalid server signer signature
  says: putting a new key in the stored server signer alone does not make buys signed by it pass
  for:
  - action
  - evidence-2
- id: grant
  call: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  from: '0xda540849bcecfa51d283e1426d1108d4f9b094e8'
  data: '0x561b2fd34dc037440000000000000000000000000000000000000000000000000000000000000000000000000000000055555555555555555555555555555555555555550000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the owner can grant the server permission to a new key through 0x561b2fd3
  for:
  - action
  - evidence-2
  - justification
- id: grantother
  call: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  from: '0x3333333333333333333333333333333333333333'
  data: '0x561b2fd34dc037440000000000000000000000000000000000000000000000000000000000000000000000000000000055555555555555555555555555555555555555550000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone but the owner is refused by the permission setter
  for:
  - evidence-2
- id: owner
  call: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  fn: owner()(address)
  is: '0xda540849bcecfa51d283e1426d1108d4f9b094e8'
  says: the owner of the launchpad is 0xda540849
  for:
  - action
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0xda540849bcecfa51d283e1426d1108d4f9b094e8'
  is: 6
  says: the owner 0xda540849 has sent 6 transactions, so it is live
  for:
  - justification
- id: paused
  call: '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  fn: paused()(bool)
  is: false
  says: the launchpad is not paused
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf2ac7a63d691679087a5e455af47185c677ce9fe'
  is: 0
  says: the launchpad holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-f2ac7a63, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-142, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Launchpad proxy (unverified implementation 0x13704f23, added): buys need an ECDSA signature from
    a key holding the server permission (0xcdaeab17), no ERC-1271; launchpads are off and the fee contract reverts
    at the block, but the server key can open a launchpad and the live owner can set another fee contract and grant
    the permission to a new key, so the path is dormant. Migration notice, PQ-17, INFORMATIONAL, candidate on bytecode
    evidence with its open question. Refuter agreed; no correction.'
- who: "reader-142"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signerperm, buyok and slotonly show buys need permissions[0x4dc03744][signer] via ECDSA with no 1271; buyfee/feecall/feeset state the path reverts at the fee contract, owner-replaceable"
  claims: "d82a4255e83a41467f29264b4c5f2ab48fbe52096d44c913fd5bbafb51d1af71"
related: []
---

## What happens

This launchpad accepts a buy only when a key with its server permission signs it, checked with ECDSA. If that key's account moves to real code, signed buys fail; an EIP-7702 delegation keeps working. At this block a signed buy also reverts at the fee contract it calls.

## Evidence

- The [launchpad code](https://etherscan.io/address/0x13704f23ff22840b9f40aa672a1283c17331c998#code) recovers each buy's signature with ECDSA and reverts unless the signer holds the server permission.
- The [owner](https://etherscan.io/address/0xda540849bcecfa51d283e1426d1108d4f9b094e8) grants that permission; changing the stored server signer alone does not change which key buys accept.
- A correctly signed buy reverts at the [fee contract](https://etherscan.io/address/0x66334a63cd658e7e65454825c3dd1f396a134f80#code); the owner can set another one.

## Reviewer notes

### Mechanism

The proxy runs unverified code 0x13704f23. Buy 0xffe46a7c(id, a, b, addr, uint8, price, sig) requires an enabled launchpad id (mapping at slot 256), a fee contract (slot 253), price equal to msg.value and an unused hash; it builds an EIP-712 digest of BUY_TYPE_HASH, the caller and the arguments, recovers the signer with OpenZeppelin ECDSA (staticcall to the precompile with all gas) and requires permissions[0x4dc03744][signer] (mapping at slot 255), else 'Invalid server signer signature'. It then calls 0x3d558077(id, value, 0) on the fee contract. Owner-only 0x561b2fd3(bytes4,address,bool) sets that permission for names 0x4dc03744 or 0xd0934bc9; changeServerSigner (0x611ab921) writes slot 254 and emits an event; buys do not read that slot. Enabling a launchpad (0x4f61a081) is a direct call by a holder of permission 0x4dc03744, so it keeps working for a key with code. The fee contract 0x66334a63 is a proxy of other launchpad code (0xc5789586) and reverts the 0x3d558077 call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the recovery is a staticcall with all remaining gas, so the higher price breaks nothing by itself.
- Ruled out: a second buy path: the 14 selectors of the code include one payable buy, 0xffe46a7c, and it always checks the signature.
- Ruled out: an unused implementation: 0x13704f23 is run by this proxy only (copies_at_block lists no other runner).
- Ruled out: a dead owner: owner 0xda540849 is an account with 6 transactions and its call to the permission setter succeeds.
- Ruled out: a path closed for good: the fee contract that makes buys revert can be replaced by the owner through 0xb5bbd39a.

### Questions

- Which launchpad ids are enabled at the block and whether any buy ever succeeded: needs the logs of topic 0xbe28de1a98335a4c18d8a9ffbaa9a362c4faa25b027b4d22fa3d6c7266aad91e (launchpad enabled) from this address since block 19,374,481, where it was deployed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
