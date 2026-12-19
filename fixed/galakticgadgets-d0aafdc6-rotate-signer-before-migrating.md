---
id: galakticgadgets-d0aafdc6-rotate-signer-before-migrating
format: 2
title: Credit purchases stop if the owner's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand the role to another key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd0aafdc6ef44eb8a734382bc40f9588446c7300f'
  name: GalakticGadgets
  code: verified
  code_url: https://etherscan.io/address/0xcd7a061f66e82644c3f4faa5a67370cc19b01d84#code
  proxy_of: '0xcd7a061f66e82644c3f4faa5a67370cc19b01d84'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfe9c68190d6db940d124f680eabdeb0c23c71752'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a key without real code before moving the owner's account to real code.
evidence_level: source
checks:
- id: cmp
  source: '0xcd7a061f66e82644c3f4faa5a67370cc19b01d84'
  file: contracts/GalakticGadgets.sol
  lines:
  - 199
  - 202
  has: ECDSAUpgradeable.recover(messageHash, signature) == owner,
  says: purchaseWithCredits accepts the signature only when it recovers to the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: hash
  source: '0xcd7a061f66e82644c3f4faa5a67370cc19b01d84'
  file: contracts/GalakticGadgets.sol
  lines:
  - 191
  - 198
  has: bytes32 messageHash = sha256(abi.encode(msg.sender, credits));
  says: the signed message is the caller and its credit amount
  for:
  - what
- id: zero
  source: '0xcd7a061f66e82644c3f4faa5a67370cc19b01d84'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 170
  - 172
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a zero result from ecrecover is an invalid signature, so the purchase reverts
  for:
  - what
- id: rotate
  source: '0xcd7a061f66e82644c3f4faa5a67370cc19b01d84'
  file: contracts/Helpers/Base.sol
  lines:
  - 55
  - 71
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can set a new nonzero owner, which becomes the key purchases are checked against
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pausegate
  source: '0xcd7a061f66e82644c3f4faa5a67370cc19b01d84'
  file: contracts/Helpers/Base.sol
  lines:
  - 35
  - 41
  has: '!paused || owner == msg.sender || pausers[msg.sender],'
  says: purchases run only when not paused, except for the owner and pausers
  for:
  - what
- id: guards
  source: '0xcd7a061f66e82644c3f4faa5a67370cc19b01d84'
  file: contracts/GalakticGadgets.sol
  lines:
  - 208
  - 215
  has: gadgets[id].mintableGG,
  says: each gadget bought with credits must be mintable with credits and below its max supply
  for:
  - what
- id: owner
  call: '0xd0aafdc6ef44eb8a734382bc40f9588446c7300f'
  fn: owner()(address)
  is: '0x8fc83d5db716d2ed579e1ab07473512be259e78a'
  says: the owner whose signature purchases need and who can transfer the role
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x8fc83d5db716d2ed579e1ab07473512be259e78a'
  is: empty
  says: the owner is an account without code at the block, so it can sign today
  for:
  - action
- id: paused
  call: '0xd0aafdc6ef44eb8a734382bc40f9588446c7300f'
  fn: paused()(bool)
  is: false
  says: purchases are not paused at the block
  for:
  - what
- id: gadgets
  call: '0xd0aafdc6ef44eb8a734382bc40f9588446c7300f'
  fn: getGadgets()((string,string,uint128,uint64,uint64,uint8,bool,bool)[])
  is:
  - - Eye Can
    - QmZ5yXi5RcbaH44sh2e4dkg8iTrM1BXXeJj29f4qSBJYRH/paintcan.json
    - 40000000000000000
    - 0
    - 5555
    - 1
    - true
    - false
  - - DM Tricksters Deck
    - QmZ5yXi5RcbaH44sh2e4dkg8iTrM1BXXeJj29f4qSBJYRH/board1.json
    - 80000000000000000
    - 1
    - 2777
    - 2
    - true
    - false
  - - OG Deck
    - QmZ5yXi5RcbaH44sh2e4dkg8iTrM1BXXeJj29f4qSBJYRH/board2.json
    - 80000000000000000
    - 2
    - 2777
    - 2
    - true
    - false
  - - Alchemist Piece
    - QmZ5yXi5RcbaH44sh2e4dkg8iTrM1BXXeJj29f4qSBJYRH/wall.json
    - 120000000000000000
    - 3
    - 1852
    - 3
    - true
    - false
  - - Beast Boombox
    - QmZ5yXi5RcbaH44sh2e4dkg8iTrM1BXXeJj29f4qSBJYRH/boombox.json
    - 120000000000000000
    - 4
    - 1852
    - 3
    - true
    - false
  - - Positive Portal
    - QmZ5yXi5RcbaH44sh2e4dkg8iTrM1BXXeJj29f4qSBJYRH/portal.json
    - 200000000000000000
    - 5
    - 1111
    - 5
    - true
    - false
  - - Golden Spliff
    - QmWusYgscaS7V3hbwCZHEpnT11byYJGFBKnMnkSfhcVSs8/golden-spliff.json
    - 0
    - 6
    - 9
    - 0
    - false
    - false
  says: gadgets 0 to 5 can be bought with credits, with max supplies from 1,111 to 5,555
  for:
  - what
- id: supply
  call: '0xd0aafdc6ef44eb8a734382bc40f9588446c7300f'
  fn: totalSupplyAll()(uint256[])
  is:
  - 693
  - 186
  - 195
  - 123
  - 179
  - 177
  - 9
  says: minted supply per gadget, each of gadgets 0 to 5 below its max supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-d0aafdc6, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Galaktic Gadgets proxy: credit purchases need a signature that recovers the stored owner, who
    can hand the role to another key with transferOwnership; not paused, six gadgets open below cap. Re-rated from
    LOW to INFORMATIONAL (PQ-17), a migration notice. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: purchaseWithCredits requires ECDSA recover == owner (cmp, zero); owner can transferOwnership (rotate, owner, ownercode); not paused, gadgets below cap (paused, gadgets, supply)"
  claims: "d9439dc43fdd7a71085086dce9877aa2b8970b146c347fa0869b70391428dd6f"
related: []
---

## What happens

Buyers mint gadgets with credits by a signature that must recover to the stored owner. If the owner's account moves to real code, these purchases fail until ownership passes to another key; an EIP-7702 delegation still works. At the block it is not paused; six gadgets are open to credits below cap.

## Evidence

- [purchaseWithCredits](https://etherscan.io/address/0xcd7a061f66e82644c3f4faa5a67370cc19b01d84#code) requires the ECDSA-recovered address to equal the stored owner.
- [transferOwnership](https://etherscan.io/address/0xcd7a061f66e82644c3f4faa5a67370cc19b01d84#code) lets the owner hand the role, and the signing key, to another address.

## Reviewer notes

### Mechanism

The proxy runs GalakticGadgets. purchaseWithCredits (whenNotPaused) hashes the caller and a credit amount with sha256, recovers the signature with the ECDSA library and requires the result to equal the stored owner; the library reverts when ecrecover returns zero, which is what it returns under EIP-8151 for an owner with real code. For each gadget it then requires mintableGG, the max supply and the caller's used credits within the signed amount, and mints. owner is replaced only by transferOwnership (onlyOwner, nonzero). Because onlyOwner checks msg.sender, an owner that already has real code can still call transferOwnership directly and restore purchases. Other guards have owner setters: setPause (owner or pausers), updateMintableGG and editGadget (owner). At the block: not paused; gadgets 0-5 credit-mintable and below cap; the owner has no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a second check of the owner: purchaseWithCredits has no ERC-1271 path; the owner can still give gadgets directly with mint.
- Ruled out: a voided voucher: the owner can already cancel vouchers without migrating (updateMintableGG, or a new owner), so migrating adds nothing.
- Ruled out: the implementation alone: it answers no owner(); the card is the proxy's, with state read through it.

### Questions

- Whose money is at stake: who holds the owner's credit signatures, and what did they give for them?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
