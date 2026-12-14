---
id: artsyapes-61830492-rotate-signer-before-migrating
format: 2
title: ArtsyApes item signers must rotate their keys before taking real code
status: candidate
severity: INFORMATIONAL
justification: Works until a tagged signer's account takes real code; the admin can then replace the tag.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  name: ArtsyApes
  label: ArtsyApes by Stebo
  code: bytecode
  code_url: https://etherscan.io/address/0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 5
impact: liveness
action: Replace a tagged signer with addNFCTag before that signer's account takes real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: name()(string)
  is: ArtsyApes by Stebo
  says: the token's on-chain name, which names the collection
  for:
  - name
  - what
- id: admin-role
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: ADMIN()(bytes32)
  is: '0xdf8b4c520ffe197c5343c6f5aec59570151ef9a492f2c624fd45ddde6135ec42'
  says: the contract exposes an ADMIN role, the one the tag setter requires
  for:
  - what
- id: addtag-gate
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: addNFCTag(uint256,address)
  args:
  - 0
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000000'
  reverts_with: is missing role 0xdf8b4c52
  says: setting an item's signer tag without the ADMIN role reverts, naming that role
  for:
  - action
  - justification
  - what
- id: create-gate
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: createPhysicalItem(uint256,address,string)
  args:
  - 0
  - '0x000000000000000000000000000000000000dead'
  - x
  from: '0x0000000000000000000000000000000000000000'
  reverts_with: is missing role 0xffa4d907
  says: creating a physical item without the issuer role reverts, naming that role
  for:
  - notes
- id: prefix
  bytecode: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: the check hashes with the Ethereum signed-message prefix
  for:
  - what
- id: no-erc1271
  selector: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 interface is absent from the code
  for:
  - notes
- id: no-erc1271-legacy
  selector: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy magic-signature interface is absent from the code
  for:
  - notes
- id: code-size
  code: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  is: contract
  bytes: 16798
  says: the address holds the collection's own contract code
  for:
  - evidence-1
- id: items-zero
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: physicalItemCount()(uint256)
  is: 0
  says: the collection's own counter reports no physical item
  for:
  - what
- id: tag-slot
  storage: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  slot: '0x13649b2456f1b42fef0f0040b3aaeabcd21a76a0f3f5defd4f583839455116eb'
  is: 0
  says: the signer-tag field the check reads for item 0 is zero
  for:
  - what
- id: verify-false
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: verify(uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - 0
  - '0xdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef'
  - 28
  - '0xb3e40c2f1693cc62b7fd5f58dd9a980c8d17b46a9532e0a219f64eef55c400ee'
  - '0x22a1dec297c12ca89df790a203ebd31c1a48aa25bcd50f39f47a97f8cf4e3dbc'
  is: false
  says: a valid signature by an untagged test key reports false
  for:
  - what
- id: verify-slot
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: verify(uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - 0
  - '0xdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef'
  - 28
  - '0xb3e40c2f1693cc62b7fd5f58dd9a980c8d17b46a9532e0a219f64eef55c400ee'
  - '0x22a1dec297c12ca89df790a203ebd31c1a48aa25bcd50f39f47a97f8cf4e3dbc'
  is: true
  override:
    '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad':
      stateDiff:
        '0x13649b2456f1b42fef0f0040b3aaeabcd21a76a0f3f5defd4f583839455116eb': '0x000000000000000000000000a496831f6ce99ad7c2fcd9198f97da2cde5e0d23'
  says: 'with the item''s tag slot set to the test key, the same signature reports true: that slot is what signatures
    are compared with'
  for:
  - action
  - justification
  - what
- id: verify-item1
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: verify(uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - 1
  - '0xdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef'
  - 28
  - '0xb3e40c2f1693cc62b7fd5f58dd9a980c8d17b46a9532e0a219f64eef55c400ee'
  - '0x22a1dec297c12ca89df790a203ebd31c1a48aa25bcd50f39f47a97f8cf4e3dbc'
  is: true
  override:
    '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad':
      stateDiff:
        '0xd421a5181c571bba3f01190c922c3b2a896fc1d84e86c9f17ac10e67ebef8b5f': '0x000000000000000000000000a496831f6ce99ad7c2fcd9198f97da2cde5e0d23'
  says: item 1 reads its own tag slot, derived from the item id, not a shared key
  for:
  - what
- id: verify-control
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: verify(uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - 0
  - '0xcafebabecafebabecafebabecafebabecafebabecafebabecafebabecafebabe'
  - 28
  - '0xb3e40c2f1693cc62b7fd5f58dd9a980c8d17b46a9532e0a219f64eef55c400ee'
  - '0x22a1dec297c12ca89df790a203ebd31c1a48aa25bcd50f39f47a97f8cf4e3dbc'
  is: false
  override:
    '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad':
      stateDiff:
        '0x13649b2456f1b42fef0f0040b3aaeabcd21a76a0f3f5defd4f583839455116eb': '0x000000000000000000000000a496831f6ce99ad7c2fcd9198f97da2cde5e0d23'
  says: 'with the tag set, a signature over another message still reports false: the signed message is bound'
  for:
  - what
- id: verify-unset
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: verify(uint256,bytes32,uint8,bytes32,bytes32)(bool)
  args:
  - 0
  - '0xdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeefdeadbeef'
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: true
  says: 'a recovery that returns the zero address matches the unset tag: item 0''s tag is the zero address'
  for:
  - what
- id: supply
  call: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  fn: totalSupply()(uint256)
  is: 3777
  says: the collection's 3,777 tokens are minted
  for:
  - notes
- id: use1
  tx: '0x3cf8041d38ff246c4ac5816dba29db89c28c27469557ed3592ba085db94c4998'
  to: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  ok: true
  says: a holder set an approval on the collection on 2026-09-26
  for:
  - evidence-2
- id: use2
  tx: '0x58a3ee04798b43d8c8129ea90ed8915ca2d82c2a913122fdc19327f18afa1369'
  to: '0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad'
  ok: true
  says: a holder transferred a token of the collection on 2026-09-05
  for:
  - evidence-2
- id: eip8151-ref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change recovers an account holding an EIP-7702 delegation and refuses only real code
  for:
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-61830492, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ArtsyApes ERC-721 collection (bytecode evidence; card stays a candidate): the physical-item redemption''s
    verify() recovers a signature with raw ecrecover and compares it with the per-item signer tag, a struct field
    written only by the ADMIN-gated addNFCTag (proven behaviorally with an eth_call storage override: the test key''s
    signature verifies, another''s does not; both ERC-1271 selectors absent; one recovery at full gas). Re-rated
    LOW to INFORMATIONAL: PQ-17 migration notice, dormant but reopenable — nothing is tagged at the block (physicalItemCount()
    = 0, tag slots zero, verify returns true against the unset tag), and the path reopens because the ADMIN role''s
    admin is DEFAULT_ADMIN_ROLE, held by the live deployer EOA, whose simulated grantRole(ADMIN, ...) succeeds;
    a tagged signer whose account takes real code then stops verifying until the admin re-tags the item. The collection
    is live (3,777 tokens; transfers in September 2026). Open question kept: whether the redemption flow consumes
    verify()''s answer off chain (no on-chain consumer found). Author and refuter agree; the refuter closed the
    role-holder question with checks; no correction to the draft.'
- who: "reader-88"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle verify's comparison with the per-item tag slot and the admin re-tag path; no item is tagged; the pinned EIP-8151 text confirms delegation still recovers."
  claims: "a15c22d031c1a65188f9eb4f97776dfd82c94e28f17bf6988e83271c6b9fb6e3"
related: []
---

## What happens

The collection's admin can tag each physical item with one signer address. A public check reports whether a signature came from that tagged address (an EIP-7702 delegation still verifies). A signer whose account takes real code stops verifying until the admin re-tags; no item is tagged today.

## Evidence

- The [deployed code](https://etherscan.io/address/0x618304922d1a51d4f572e2ad3ff2962e8f7d4aad#code) is unverified; this card was checked against the bytecode and by calls at the block.
- Holders used the collection in September 2026: a [token transfer](https://etherscan.io/tx/0x58a3ee04798b43d8c8129ea90ed8915ca2d82c2a913122fdc19327f18afa1369) and an [approval](https://etherscan.io/tx/0x3cf8041d38ff246c4ac5816dba29db89c28c27469557ed3592ba085db94c4998) succeeded.
- Under the change, an [account holding an EIP-7702 delegation still verifies](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md); only real code stops.

## Reviewer notes

### Mechanism

verify(pId, message, v, r, s) - selector 0x0103a454, the only recovery in the code - hashes the 32-byte message with the '\x19Ethereum Signed Message:\n32' prefix, recovers with a staticcall to the precompile at 0x01 that forwards all remaining gas (no fixed gas), and returns recovered == storage[keccak(pId, slot 12) + 3], the fourth field of the physicals[pId] struct. createPhysicalItem(tokenId, issuer, name), gated by the PHYSICAL_ISSUER role (0xffa4d907...), writes physicals[pId] = (pId, issuer, name, 0) in the mapping at slot 12 and indexes the item by token (slot 14) and issuer (slot 13); it increments the item counter at slot 15, which physicalItemCount() reads. addNFCTag(pId, address), gated by the ADMIN role (0xdf8b4c52...), overwrites that fourth field after checking the item exists (its issuer field non-zero, else custom error 0xfff30d41). The eth_call overrides show both ends: with keccak(0,12)+3 or keccak(1,12)+3 set to a test key, verify reports true for that key's signature and false for another message's, so the compared value is a per-item slot of the shape addNFCTag writes. The code makes one static call (to 0x01) and one external call (the ERC-721 receiver hook); it asks no wallet, so no ERC-1271 path exists, and nothing in the contract consumes verify's answer. At the block the counter is 0: no item and no tag; the collection is live (3,777 tokens; holder transfers 2026-09-05 and 2026-09-26).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the code asks no wallet - one static call to the recovery precompile and one external call (the ERC-721 receiver hook), and both isValidSignature selectors are absent.
- Ruled out: a second recovery or a fixed gas amount: one call to the precompile, and it forwards all remaining gas; the code family has no replay.
- Ruled out: the comparison with the caller or a call argument: a signature by the calling key reports false while the tag is unset, and overriding only the tag slot changes the answer to true.
- Ruled out: a closed path: nothing is tagged because no item exists, but the issuer role can create items and the admin role can tag them - both setters revert only for the missing role - so the path is dormant, not closed.
- Ruled out: an unused implementation: this address is the token itself - holders transferred tokens and set approvals here in the 90 days before the block; no proxy points here and the code has one copy.

### Questions

- Which address held the ADMIN role at the block: only the RoleGranted logs show it, and this review reads no logs.
- Whether the physical-redemption flow reads this public check off chain: nothing in this contract consumes its answer, so the notice's reach depends on that flow.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
