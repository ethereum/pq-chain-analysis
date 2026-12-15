---
id: tauknchf-c05712f3-signed-shortcut-lost
format: 2
title: KCHF holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops, for holders who move to real code; approve stays open to them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc05712f3037de545661ca8c373e954cd691000a5'
  name: TauknCHF
  project: taukn-foundation
  code: verified
  code_url: https://etherscan.io/address/0x88ac5850e789a9f44a80addeb6ccb277304c4cde#code
  proxy_of: '0x88ac5850e789a9f44a80addeb6ccb277304c4cde'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcf38b4b9665f80315908117858bdf014a01403b2'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell KCHF holders to use approve instead of permit once their account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0xc05712f3037de545661ca8c373e954cd691000a5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x88ac5850e789a9f44a80addeb6ccb277304c4cde'
  says: the proxy runs the TauknCHF implementation
  for:
  - what
- id: symbol
  call: '0xc05712f3037de545661ca8c373e954cd691000a5'
  fn: symbol()(string)
  is: KCHF
  says: the token's symbol is KCHF
  for:
  - what
- id: supply
  call: '0xc05712f3037de545661ca8c373e954cd691000a5'
  fn: totalSupply()(uint256)
  is: 0
  says: no KCHF exist at the block
  for:
  - what
- id: notpaused
  call: '0xc05712f3037de545661ca8c373e954cd691000a5'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: recover
  source: '0x88ac5850e789a9f44a80addeb6ccb277304c4cde'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x88ac5850e789a9f44a80addeb6ccb277304c4cde'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered address to be the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x88ac5850e789a9f44a80addeb6ccb277304c4cde'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 143
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x88ac5850e789a9f44a80addeb6ccb277304c4cde'
  file: contracts/ERC20_upgradeable.sol
  line: 3
  has: /// @author TAUKN Foundation
  says: the verified source names the TAUKN Foundation as author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-c05712f3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row: KCHF proxy (TauknCHF implementation): permit ECDSA only (draft-ERC20PermitUpgradeable
    71-72), no ERC-1271; approve stays open (ERC20Upgradeable 141-145); supply 0. PQ-19 INFORMATIONAL. Refuter agrees;
    no corrections.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20PermitUpgradeable 71-72) requires signer == owner with no ERC-1271; approve (141-145) is direct; supply 0 at the block"
  claims: "7de8dba78a1dde8aab80170c362b4ecfbff936c16f824fd1bba2a5dc1300fd4e"
related: []
---

## What happens

The KCHF token lets a holder approve a spender with an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve still works, and so does an EIP-7702 delegation. At the block no KCHF exist.

## Evidence

- [permit](https://etherscan.io/address/0x88ac5850e789a9f44a80addeb6ccb277304c4cde#code) recovers the signer with ECDSA and requires it to be the owner.
- [approve](https://etherscan.io/address/0x88ac5850e789a9f44a80addeb6ccb277304c4cde#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy delegates to TauknCHF (EIP-1967 slot). permit (draft-ERC20PermitUpgradeable lines 56-75) checks block.timestamp <= deadline, consumes the owner's nonce, hashes the EIP-712 struct, recovers the signer with ECDSAUpgradeable.recover and requires signer == owner, then calls _approve. No ERC-1271 branch. approve (ERC20Upgradeable lines 141-145) sets the caller's own allowance with no signature, so the same act stays open by a direct call. Neither path checks the pause flag (whenNotPaused sits only on _beforeTokenTransfer); paused() is false at the block anyway. totalSupply is 0 at the block, so no holder exists today; any KCHF minted later would carry the same notice.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 71-72 compare the recovered address only).
- Ruled out: a gas amount fixed in code: recovery goes through OpenZeppelin ECDSAUpgradeable, which calls ecrecover with all gas.
- Ruled out: a pause blocking approve or permit: paused() is false at the block, and neither function checks it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
