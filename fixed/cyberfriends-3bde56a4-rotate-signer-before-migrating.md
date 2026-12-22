---
id: cyberfriends-3bde56a4-rotate-signer-before-migrating
format: 2
title: Cyber Friends presale signer must rotate before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Presale signatures stop counting if the owner takes real code; the owner can first pass ownership
  on.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3bde56a4d169e446ddb020fa06f7a07aac0e7562'
  name: CyberFriends
  code: verified
  code_url: https://etherscan.io/address/0x348f0b5c3d9613bf2836a0079e939ed25db7be37#code
  proxy_of: '0x348f0b5c3d9613bf2836a0079e939ed25db7be37'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4670b0ee1dbd4dc83302a295d34044898dd71ee6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Move ownership to a new key with transferOwnership before the owner's account takes real code.
evidence_level: source
checks:
- id: name
  call: '0x3bde56a4d169e446ddb020fa06f7a07aac0e7562'
  fn: name()(string)
  is: Cyber Friends
  says: the contract's name is Cyber Friends
  for:
  - what
- id: nonce
  nonce: '0x4670b0ee1dbd4dc83302a295d34044898dd71ee6'
  min: 1
  says: the owner account has sent transactions
  for:
  - what
- id: premint
  source: '0x348f0b5c3d9613bf2836a0079e939ed25db7be37'
  file: CyberFriends.sol
  lines:
  - 1026
  - 1029
  has: _checkSig(msg.sender, sig)
  says: preMint requires the signature check on the caller
  for:
  - what
- id: gate
  source: '0x348f0b5c3d9613bf2836a0079e939ed25db7be37'
  file: CyberFriends.sol
  line: 1027
  has: require(_onlyWhiteList
  says: preMint runs only while the presale flag is on
  for:
  - what
- id: recover
  source: '0x348f0b5c3d9613bf2836a0079e939ed25db7be37'
  file: CyberFriends.sol
  lines:
  - 1038
  - 1043
  has: ECDSA.recover(
  says: the signature is recovered with ECDSA and compared with owner()
  for:
  - evidence-1
  - justification
  - what
- id: owner
  call: '0x3bde56a4d169e446ddb020fa06f7a07aac0e7562'
  fn: owner()(address)
  is: '0x4670b0ee1dbd4dc83302a295d34044898dd71ee6'
  says: the owner is this externally held address
  for:
  - action
  - what
- id: ownercode
  code: '0x4670b0ee1dbd4dc83302a295d34044898dd71ee6'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: state
  call: '0x3bde56a4d169e446ddb020fa06f7a07aac0e7562'
  fn: getSalesStatus()(bool,bool)
  is:
  - false
  - true
  says: presale flag off, public sale on
  for:
  - what
- id: toggle
  source: '0x348f0b5c3d9613bf2836a0079e939ed25db7be37'
  file: CyberFriends.sol
  line: 1073
  has: function togglePresale() external onlyAdminOrOwner
  says: the owner or admin can flip the presale flag
  for:
  - what
- id: transfer
  source: '0x348f0b5c3d9613bf2836a0079e939ed25db7be37'
  file: CyberFriends.sol
  line: 156
  has: function transferOwnership(address newOwner) external virtual onlyOwner
  says: the owner can install a new owner
  for:
  - action
  - justification
- id: modifier
  source: '0x348f0b5c3d9613bf2836a0079e939ed25db7be37'
  file: CyberFriends.sol
  lines:
  - 136
  - 137
  has: owner() == msg.sender
  says: onlyOwner admits only the current owner
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-3bde56a4, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-84, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: re-rated from LOW to INFORMATIONAL (PQ-17): the signed pre-mint needs a signature that recovers
    to the contract owner with no ERC-1271 branch; the presale is off and a toggle can reopen it (dormant as read);
    the owner''s direct reserve mint is a different act.'
- who: "reader-84"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preMint (CyberFriends.sol:1026) needs _checkSig, which ECDSA-recovers and compares with owner() (1038-1043), with no ERC-1271 branch; presale is off, togglePresale can reopen it."
  claims: "eb00023a96b53e4303e6972fddd143a89acee354a1862033ec88063b681efdee"
related: []
---

## What happens

Cyber Friends lets a buyer mint in its presale with the owner's ECDSA signature over the buyer's address. The presale is closed and the public sale is open; the owner can switch the presale on again. If the owner's account takes real code, its presale signatures stop passing.

## Evidence

- [_checkSig](https://etherscan.io/address/0x348f0b5c3d9613bf2836a0079e939ed25db7be37#code) recovers the signer with ECDSA and compares it with the owner.

## Reviewer notes

### Mechanism

premint: preMint requires the presale flag (gate) and _checkSig (premint). recover: _checkSig recovers with ECDSA and compares the result with owner(); no other branch. owner: the owner at the block. ownercode: the owner has no code and has sent transactions (nonce). transfer and modifier: transferOwnership is owner-only and installs a new owner. toggle: togglePresale flips the presale flag. state: presale off, public sale on.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with real code: recover shows _checkSig has none
- Ruled out: a closed path: toggle shows the presale can be switched on again

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
