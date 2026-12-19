---
id: wirenode-f6eb90e3-rotate-signer-before-migrating
format: 2
title: WireNode owner must hand over ownership before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Allowlist passes work until the owner's account takes real code; the owner can first move ownership
  to another key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  name: WireNode
  code: verified
  code_url: https://etherscan.io/address/0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b#code
  copies: 1
  admin: '0xf8f90c42dcf5b4d286d675d9dc4c32d473fb7faf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a key that will keep signing before the owner's account takes real code.
evidence_level: source
checks:
- id: wl
  source: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  file: WireNode.sol
  line: 1767
  has: function whitelistMint(uint256 id, uint256 amount, address pass, uint8 _v, bytes32 _r, bytes32 _s) payable
    public onlyValidAccess( pass, _v, _r, _s)
  says: the allowlist mint requires a valid signed pass
  for:
  - what
- id: ecdsa
  source: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  file: WireNode.sol
  line: 2407
  has: address recoverd = ecrecover(
  says: the pass signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  file: WireNode.sol
  line: 2429
  has: return owner == recoverd;
  says: the pass is valid only when the recovered address is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  file: WireNode.sol
  lines:
  - 101
  - 107
  has: owner = newOwner;
  says: transferOwnership lets the owner replace the owner address
  for:
  - action
  - justification
- id: owner
  call: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  fn: owner()(address)
  is: '0xf8f90c42dcf5b4d286d675d9dc4c32d473fb7faf'
  says: the owner at the block
  for:
  - action
- id: owner-eoa
  code: '0xf8f90c42dcf5b4d286d675d9dc4c32d473fb7faf'
  is: empty
  says: the owner has no code at the block
  for:
  - action
- id: owner-live
  nonce: '0xf8f90c42dcf5b4d286d675d9dc4c32d473fb7faf'
  is: 16
  says: the owner has sent 16 transactions
  for:
  - notes
- id: public
  call: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  fn: publicEnabled()(bool)
  is: false
  says: public mint is off at the block
  for:
  - what
- id: ids
  call: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  fn: assets()(uint256[])
  is:
  - 1
  - 2
  says: two token ids exist
  for:
  - what
- id: asset1
  call: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  fn: asset(uint256)((uint256,uint256,uint256,uint256,uint8,address,bool,bool))
  args:
  - 1
  is:
  - 1
  - 0
  - 21
  - 750000000000000000000000
  - 1
  - '0x0000000000000000000000000000000000000000'
  - false
  - true
  says: 'id 1: none minted of a supply of 21'
  for:
  - what
- id: asset2
  call: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  fn: asset(uint256)((uint256,uint256,uint256,uint256,uint8,address,bool,bool))
  args:
  - 2
  is:
  - 2
  - 0
  - 84
  - 100000000000000000000000
  - 1
  - '0x0000000000000000000000000000000000000000'
  - false
  - true
  says: 'id 2: none minted of a supply of 84'
  for:
  - what
- id: admin-role
  call: '0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xf8f90c42dcf5b4d286d675d9dc4c32d473fb7faf'
  is: true
  says: the owner holds ADMIN_ROLE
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
- who: r-f6eb90e3, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-132, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WireNode''s allowlist mint accepts a pass only when its signature recovers to the stored owner
    (line 2429); no ERC-1271 path. transferOwnership replaces the owner (and voids every pass it issued), so it
    breaks only if the owner migrates unprepared: a migration notice, PQ-17 INFORMATIONAL (was LOW). whitelistMint
    has no on/off flag, so the signed path is open; nothing is minted, public mint is off, it holds 0 ETH. The refuter
    agreed; no corrections.'
- who: "reader-132"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidAccessMessage returns owner == ecrecover (WireNode.sol:2407,2429); transferOwnership (101-107) rotates; owner codeless, 16 txs; ids 1,2 exist, 0 minted"
  claims: "9755e68ad2df5853b8cbbd286dba5b1ba4b948a26f577c3ec102d6cdf227d188"
related: []
---

## What happens

WireNode sells ERC-1155 tokens; its allowlist mint accepts a pass only if the stored owner signed it with ECDSA. If the owner's account takes real code, every pass fails; an EIP-7702 delegation keeps working. Public mint is off and no token of its two ids has been minted.

## Evidence

- [isValidAccessMessage](https://etherscan.io/address/0xf6eb90e3ebb8c134653c8e39f9a7572ab760c29b#code) recovers the pass signature and accepts it only when it equals the owner.

## Reviewer notes

### Mechanism

whitelistMint (line 1767) runs the onlyValidAccess modifier, which calls isValidAccessMessage: it hashes this contract and the pass address, recovers the signer with ecrecover (line 2407) and returns owner == recovered (line 2429). On success the pass is marked used (line 1787) and mint() mints to the caller (line 1895), charging by the token's price. The owner is a single stored address that transferOwnership (lines 101-107) replaces; the owner at the block is an account without code with 16 transactions sent, and it also holds ADMIN_ROLE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: isValidAccessMessage only compares the recovered address (lines 2379-2430).
- Ruled out: a fixed gas amount: the source calls ecrecover as a Solidity builtin, which forwards the available gas.
- Ruled out: a pass as a signature another party already acted on: a pass is checked in the same call that mints and pays, so this is a notice, not a rated finding.
- Ruled out: a direct path for the same act: an ADMIN_ROLE holder can enablePublic (lines 2167-2169), which opens minting to everyone, not to the pass holders only; the owner itself can call publicMint while it is off (line 1741).
- Ruled out: dormancy closing the path: public mint is off and nothing was minted, but whitelistMint has no flag of its own and both ids exist with supply left, so the signed path stays open.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
