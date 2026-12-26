---
id: assignedfoundryguard-312a4b61-rotate-signer-before-migrating
format: 2
title: Name registrations stop if the approval signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant; breaks only if the signer's account takes real code, and the parent name's owner can switch
  the key directly.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
  name: AssignedFoundryGuard
  code: verified
  code_url: https://etherscan.io/address/0x312a4b61eecc5f34272752a066c9f3efe93012aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Before returning .hiphop to the zone, create a criterion with a new key and set it on the issuance with
  setGuard.
evidence_level: source
checks:
- id: recover
  source: '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
  file: contracts/foundry/guard/Assigned.sol
  line: 45
  has: address signer = message.recover(credentials);
  says: authorize recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
  file: contracts/foundry/guard/Assigned.sol
  line: 48
  has: return signer == criteria[id].signer;
  says: the recovered address must equal the criterion's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: message
  source: '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
  file: contracts/foundry/guard/Assigned.sol
  lines:
  - 38
  - 42
  has: bytes32 message = keccak256(abi.encode(wallet, namehash))
  says: the signed message names the wallet being approved and the label under the criterion's parent
  for:
  - what
- id: create
  source: '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
  file: contracts/foundry/guard/Assigned.sol
  lines:
  - 21
  - 26
  has: criteria.push(Criterion(signer, parent));
  says: createCriteria only appends a new criterion; nothing edits an existing one
  for:
  - action
  - justification
  - what
- id: length
  storage: '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002'
  says: the criteria array holds two entries
  for:
  - action
- id: crit0
  call: '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
  fn: criteria(uint256)(address,bytes32)
  args:
  - 0
  is:
  - '0x849779c5c6c84b3898eb40f455ae125b22a2a862'
  - '0x2e4d0b92c040073a779a941f10fd3884f10b8995870e4059fa548aa532b4ff3e'
  says: criterion 0's signer is 0x8497...a862
  for:
  - notes
- id: crit1
  call: '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
  fn: criteria(uint256)(address,bytes32)
  args:
  - 1
  is:
  - '0x849779c5c6c84b3898eb40f455ae125b22a2a862'
  - '0x2e4d0b92c040073a779a941f10fd3884f10b8995870e4059fa548aa532b4ff3e'
  says: criterion 1 names the same signer and parent
  for:
  - what
- id: nocode
  code: '0x849779c5c6c84b3898eb40f455ae125b22a2a862'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: register
  source: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  file: contracts/foundry/Base.sol
  lines:
  - 291
  - 305
  has: this.authorize(issuanceId, to, label, credentials),
  says: register is public, needs the issuance enabled and passes the caller's credentials to authorize
  for:
  - what
  - whose
- id: fauth
  source: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  file: contracts/foundry/Base.sol
  lines:
  - 235
  - 242
  has: issuance.guard.instance.authorize(
  says: the foundry asks the issuance's guard when its guard id is not 0
  for:
  - what
- id: setguard
  source: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  file: contracts/foundry/Base.sol
  lines:
  - 204
  - 212
  has: issuance.guard = Guard(instance, id);
  says: setGuard, gated by onlyOwnerOfParent, points the issuance at another guard criterion
  for:
  - action
  - justification
  - what
- id: onlyowner
  source: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  file: contracts/foundry/Base.sol
  line: 58
  has: return IERC721(address(zone)).ownerOf(uint256(parent)) == msg.sender;
  says: the gate is the caller owning the parent name in the zone
  for:
  - action
  - justification
- id: issuance
  call: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  fn: issuances(uint256)(address,bytes32,bool,(address,uint256),(address,uint256),address)
  args:
  - 2
  is:
  - '0x04eba57401184a97c919b0b6b4e8dde263bcb920'
  - '0x2e4d0b92c040073a779a941f10fd3884f10b8995870e4059fa548aa532b4ff3e'
  - true
  - - '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
    - 1
  - - '0x6a082218e47bd2e1e914cd266e4f721c64641b27'
    - 2
  - '0x7549f0fcc1869598c02f2f9c9d0c96580aa6fd90'
  says: issuance 2 is enabled and uses this guard with criterion 1
  for:
  - evidence-2
  - what
- id: parentowner
  call: '0x04eba57401184a97c919b0b6b4e8dde263bcb920'
  fn: ownerOf(uint256)(address)
  args:
  - '0x2e4d0b92c040073a779a941f10fd3884f10b8995870e4059fa548aa532b4ff3e'
  is: '0xfdeb82e8952aa5af7064d5772e82f7841e9d9a9c'
  says: the parent name's owner is 0xfdeb...9a9c
  for:
  - action
  - justification
- id: ownernocode
  code: '0xfdeb82e8952aa5af7064d5772e82f7841e9d9a9c'
  is: empty
  says: the parent's owner is an account without code
  for:
  - action
- id: setguard-owner
  call: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  data: '0x454d1d490000000000000000000000000000000000000000000000000000000000000002000000000000000000000000312a4b61eecc5f34272752a066c9f3efe93012aa0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xfdeb82e8952aa5af7064d5772e82f7841e9d9a9c'
  is: 0x
  says: setGuard on issuance 2 succeeds when the parent's owner calls it
  for:
  - action
  - justification
  - what
- id: setguard-other
  call: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  data: '0x454d1d490000000000000000000000000000000000000000000000000000000000000002000000000000000000000000312a4b61eecc5f34272752a066c9f3efe93012aa0000000000000000000000000000000000000000000000000000000000000001'
  from: '0xdae4f564a5508e579dc5d89374042c19a92f1f10'
  reverts_with: Not the owner.
  says: the same call from another account is refused
  for:
  - justification
- id: usertx
  tx: '0x63184b42a5d930b94344fb22cdff5b0890112fd8c027a2e062fe76f008f4dacf'
  to: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  ok: true
  says: a user sent a successful registration to the foundry itself
  for:
  - evidence-2
  - whose
- id: ens-owner-now
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x2e4d0b92c040073a779a941f10fd3884f10b8995870e4059fa548aa532b4ff3e'
  is: '0xfdeb82e8952aa5af7064d5772e82f7841e9d9a9c'
  says: at the block the ENS registry gives the .hiphop node to the parent owner's account, not the zone
  for:
  - what
- id: ens-owner-2023
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: owner(bytes32)(address)
  args:
  - '0x2e4d0b92c040073a779a941f10fd3884f10b8995870e4059fa548aa532b4ff3e'
  at: 18379929
  is: '0x04eba57401184a97c919b0b6b4e8dde263bcb920'
  says: just before the cited registration the zone owned the .hiphop ENS node
  for:
  - notes
- id: ens-not-approved
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: isApprovedForAll(address,address)(bool)
  args:
  - '0xfdeb82e8952aa5af7064d5772e82f7841e9d9a9c'
  - '0x04eba57401184a97c919b0b6b4e8dde263bcb920'
  is: false
  says: the zone is not the node owner's ENS operator
  for:
  - what
- id: bridge-src
  source: '0x04eba57401184a97c919b0b6b4e8dde263bcb920'
  file: contracts/zone/ICANN.sol
  line: 140
  has: bytes32 subnode = ens.setSubnodeOwner(parent, label, address(this));
  says: every mint bridges the name into ENS under the parent node, which needs the zone to control that node
  for:
  - notes
- id: zone-register-now
  call: '0x04eba57401184a97c919b0b6b4e8dde263bcb920'
  fn: register(address,bytes32,string)(bytes32)
  args:
  - '0xdae4f564a5508e579dc5d89374042c19a92f1f10'
  - '0x2e4d0b92c040073a779a941f10fd3884f10b8995870e4059fa548aa532b4ff3e'
  - zzqtestlabel
  from: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  reverts: true
  says: the zone's register, as the foundry calls it after authorize, reverts at the block
  for:
  - justification
  - what
- id: zone-register-2023
  call: '0x04eba57401184a97c919b0b6b4e8dde263bcb920'
  fn: register(address,bytes32,string)(bytes32)
  args:
  - '0xdae4f564a5508e579dc5d89374042c19a92f1f10'
  - '0x2e4d0b92c040073a779a941f10fd3884f10b8995870e4059fa548aa532b4ff3e'
  - zzqtestlabel
  from: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  at: 18379929
  is: '0xca8e20322014868f66304cea5436cb452535cec030f1fba9abe8ba94c6b25a03'
  says: the same call succeeded when the zone still owned the ENS node
  for:
  - what
- id: restart
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  data: '0x5b0fc9c32e4d0b92c040073a779a941f10fd3884f10b8995870e4059fa548aa532b4ff3e00000000000000000000000004eba57401184a97c919b0b6b4e8dde263bcb920'
  from: '0xfdeb82e8952aa5af7064d5772e82f7841e9d9a9c'
  is: 0x
  says: the node's owner can hand .hiphop back to the zone with ENS setOwner, so the path can be restarted
  for:
  - action
  - what
- id: setguard-new
  call: '0x057a0659358fe72f5e1a819eb3bd8bd1139d0e38'
  fn: setGuard(uint256,address,uint256)()
  args:
  - 2
  - '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
  - 2
  from: '0xfdeb82e8952aa5af7064d5772e82f7841e9d9a9c'
  is: []
  says: the parent owner can point issuance 2 at a new criterion id 2 by a direct call
  for:
  - action
- id: create-anyone
  call: '0x312a4b61eecc5f34272752a066c9f3efe93012aa'
  fn: createCriteria(address,bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x2e4d0b92c040073a779a941f10fd3884f10b8995870e4059fa548aa532b4ff3e'
  from: '0xdae4f564a5508e579dc5d89374042c19a92f1f10'
  is: 2
  says: any account can append a criterion with a new key; it gets id 2
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-312a4b61, the row's refuter
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-192, the reader who settled the row (also its author)
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Refuter agrees after the card was corrected: the issuance''s owner can switch the key, registration
    is dormant.'
- who: "reader-192"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: authorize compares ecrecover with the criterion's signer; the parent's owner switches it by createCriteria and setGuard; registration reverts now as the zone lost the ENS name"
  claims: "b74e2545e591eda9b1bb028ae39774ad685aceb3b9bf7c11d897b474c7ea4543"
- who: "CPerezz:census-01a28342, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unfixed third-party is right: the registrant sends register and cannot make the signer vouch; the parent owner's key swap is the fix. The 27 checks pass (a census reader's accept before the Checks line was reworded to match)"
  claims: "60c0920c8ae9c602fddc5e6eb81e3ff2bca37a175e645bf2db711a9745e1d0f3"
related: []
---

## What happens

A name foundry registers .hiphop labels only when this guard finds the ECDSA signature of its stored signer. If that account takes real code, the check fails until the parent's owner switches the key. Registration is dormant: the name left the foundry's zone; its owner can return it.

## Evidence

- [authorize](https://repo.sourcify.dev/contracts/full_match/1/0x312a4b61eecc5f34272752a066c9f3efe93012aa/) requires a signature that recovers to the criterion's signer.
- [A registration](https://etherscan.io/tx/0x63184b42a5d930b94344fb22cdff5b0890112fd8c027a2e062fe76f008f4dacf) sent by the user itself through the foundry, which uses this guard.

## Reviewer notes

### Mechanism

PublicFoundry 0x057a...0e38 register (Base.sol lines 291-337) is open to anyone, checks the issuance is enabled and calls its own authorize (lines 224-247), which calls the issuance's guard when guard id is not 0 (line 235-242). Issuance 2 at block 26,438,999 is enabled, under parent 0x2e4d...ff3e in zone 0x04eb...b920, with guard 0x312a...12aa criterion 1. The guard's authorize (Assigned.sol lines 28-49) recovers the signer of (wallet, namehash) with OpenZeppelin ECDSA.recover and requires it to equal criteria[1].signer, 0x8497...a862 (no code, nonce 0). No function edits a criterion, but createCriteria (lines 21-26) appends one for anyone, and the foundry's setGuard (lines 204-212), gated only by ownership of the parent name (lines 47-59), points the issuance at another criterion. The parent's owner is 0xfdeb...9a9c (no code, nonce 36): an eth_call of setGuard from it succeeds at the block, from another account it reverts 'Not the owner.'. So the key is replaceable by two direct calls behind a plain caller check: covered by the amended text (PQ-17), no unfixed. The path is dormant: after the guard, the zone's register calls ENS setSubnodeOwner on .hiphop (ICANN.sol line 140), and at the block that ENS name belongs to 0xfdeb...9a9c, not to the zone, which is not its operator, so every registration reverts. In October 2023 the zone owned it and the same call passed. Its owner can return it with one setOwner call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Coverage: the registrant sends and cannot make the signer vouch, so unfixed third-party; the parent's owner replaces the key by direct calls (createCriteria, then setGuard), which is the fix.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the guard only compares the recovered address with the stored signer (lines 45-48).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover calls ecrecover with all remaining gas.
- Ruled out: the key already having code: the signer account has empty code and nonce 0 at the block.
- Ruled out: criterion 0 as a fallback: the foundry treats guard id 0 as no guard (line 235), so a new criterion gets id 2 or above.
- Ruled out: copies: the dossier lists none. Recent activity was not read: the dossier has no use leads, and the example registration is from block 18,379,930.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-26: reviewed again and rewritten from checks that were re-run.
- 2026-12-26: second reading (#5683): the registrant sends and cannot make the signer vouch, and a key swap by the parent's owner is no direct call that replaces the signature, so `unfixed: third-party`.
