---
id: dawnkey-b8fcab85-rotate-signer-before-migrating
format: 2
title: DawnKey claim signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Claims stop when the signer account takes real code, unless the owner has replaced the signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb8fcab85c037d85cb67ecd5c66bb649d14f03168'
  name: DawnKey
  code: verified
  code_url: https://etherscan.io/address/0xb8fcab85c037d85cb67ecd5c66bb649d14f03168#code
  copies: 1
  upgradeable: 'no'
  admin: '0x54f38fbabb88b69256524dbf61e101758befd4ae'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSignerAddress before the signer account moves to real code.
evidence_level: source
checks:
- id: cname
  source: '0xb8fcab85c037d85cb67ecd5c66bb649d14f03168'
  file: contracts/DawnKey.sol
  line: 16
  has: contract DawnKey is ERC1155, Ownable {
  says: the contract is named DawnKey
  for:
  - name
- id: claimactive
  source: '0xb8fcab85c037d85cb67ecd5c66bb649d14f03168'
  file: contracts/DawnKey.sol
  lines:
  - 59
  - 62
  has: require(checkSignature(signature, maxKeys)
  says: claim requires active, then a valid signature from checkSignature
  for:
  - what
- id: recover
  source: '0xb8fcab85c037d85cb67ecd5c66bb649d14f03168'
  file: contracts/DawnKey.sol
  lines:
  - 86
  - 88
  has: messageHash.toEthSignedMessageHash().recover(signature)
  says: checkSignature compares signerAddress with the address recovered from the signature
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb8fcab85c037d85cb67ecd5c66bb649d14f03168'
  file: contracts/DawnKey.sol
  line: 92
  has: function setSignerAddress(address _signerAddress) public onlyOwner {
  says: setSignerAddress replaces the signer and is owner-only
  for:
  - action
  - justification
  - what
- id: guard
  source: '0xb8fcab85c037d85cb67ecd5c66bb649d14f03168'
  file: '@openzeppelin/contracts/access/Ownable.sol'
  line: 43
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the owner
  for:
  - action
  - justification
  - what
- id: active
  call: '0xb8fcab85c037d85cb67ecd5c66bb649d14f03168'
  fn: active()(bool)
  is: true
  says: active returns true at the block
  for:
  - what
- id: signer
  call: '0xb8fcab85c037d85cb67ecd5c66bb649d14f03168'
  fn: signerAddress()(address)
  is: '0x54f38fbabb88b69256524dbf61e101758befd4ae'
  says: the stored signer is this address
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xb8fcab85c037d85cb67ecd5c66bb649d14f03168'
  fn: owner()(address)
  is: '0x54f38fbabb88b69256524dbf61e101758befd4ae'
  says: the owner is the same address as the signer
  for:
  - action
  - what
- id: signercode
  code: '0x54f38fbabb88b69256524dbf61e101758befd4ae'
  is: empty
  says: the signer account has no code
  for:
  - what
- id: nonce
  nonce: '0x54f38fbabb88b69256524dbf61e101758befd4ae'
  min: 1
  says: the signer account has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xb8fcab85, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-92, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: claim mints only for a signature that recovers by ECDSA to the stored signer
    (no ERC-1271 branch); the owner can replace the signer; the contract is active; refuter agreed, no objections.'
- who: "reader-92"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim (DawnKey.sol:59-62, 86-88) requires active and signerAddress == recovered; active true, signer is codeless; setSignerAddress onlyOwner (line 92)"
  claims: "18fc8390065dfd717afed79725a85c7c4d06ee227a62fd547677b2381ec6f6bd"
- who: "parithosh:01a25f3a-cd7a, Zhipu (GLM)"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: claim requires active and a signature that checkSignature compares with the stored signerAddress (lines 59-62, 86-88), setSignerAddress is owner-only and can replace the key before its account takes code, and at the block active is true with the signer (0x54f38fba, also the owner) holding no code. All checks re-ran ok."
  claims: "18fc8390065dfd717afed79725a85c7c4d06ee227a62fd547677b2381ec6f6bd"
related: []
---

## What happens

The claim function mints only when the signature recovers to the stored signer address, and the contract is active. That signer is an account without code. If it takes real code, its signatures stop counting, and only the owner can replace it.

## Evidence

- [checkSignature](https://etherscan.io/address/0xb8fcab85c037d85cb67ecd5c66bb649d14f03168#code) compares the stored signer with the recovered address.

## Reviewer notes

### Mechanism

claim requires active (claimactive), then checkSignature (recover), which compares signerAddress with the recovered address. setSignerAddress is owner-only (setter, guard). At the block active is true (active), the signer and owner are the same address (signer, owner), which has no code (signercode) and has sent transactions (nonce).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the recovery in recover compares the recovered address directly, with no other branch in the lines cited.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
