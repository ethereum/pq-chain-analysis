---
id: jb721checkpoints-61b50c14-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose signed vote delegation here
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call delegate directly.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-21
block: 26681991
contract:
  address: "0x61b50c140c24081ac8cf51e9f9540cef953e09bd"
  name: "JB721Checkpoints"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x61b50c140c24081ac8cf51e9f9540cef953e09bd#code
  proxy_of: "0x91ff7f888ffe0f7d71f98dcd8f4a70ccaf51d59b"
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Tell holders whose accounts will take real code to delegate votes with a direct call instead of a signature.
evidence_level: source
checks:
- id: recover
  source: "0x91ff7f888ffe0f7d71f98dcd8f4a70ccaf51d59b"
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  lines: [155, 160]
  has: "address signer = ECDSA.recover("
  says: delegateBySig recovers its signer with ECDSA
  for: [what, evidence-1, justification]
- id: sig-use
  source: "0x91ff7f888ffe0f7d71f98dcd8f4a70ccaf51d59b"
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  line: 162
  has: "_delegate(signer, delegatee);"
  says: the delegation is set for the recovered address, and no signer is asked through ERC-1271
  for: [what, evidence-1]
- id: direct
  source: "0x91ff7f888ffe0f7d71f98dcd8f4a70ccaf51d59b"
  file: node_modules/@openzeppelin/contracts/governance/utils/Votes.sol
  lines: [136, 138]
  has: "_delegate(account, delegatee);"
  says: delegate does the same for the caller, with no signature
  for: [what, evidence-2, justification, action]
- id: votes
  source: "0x91ff7f888ffe0f7d71f98dcd8f4a70ccaf51d59b"
  file: node_modules/@bananapus/721-hook-v6/src/JB721Checkpoints.sol
  line: 22
  has: "contract JB721Checkpoints is Votes, IJB721Checkpoints {"
  says: the module inherits both functions
  for: [what]
- id: clone
  bytecode: "0x61b50c140c24081ac8cf51e9f9540cef953e09bd"
  has: "7391ff7f888ffe0f7d71f98dcd8f4a70ccaf51d59b5af4"
  says: the 44-byte clone delegate-calls this one address and has no other code, so nobody can change it
  for: [proxy_of, upgradeable, admin]
- id: hook
  call: "0x61b50c140c24081ac8cf51e9f9540cef953e09bd"
  fn: hook()(address)
  is: "0x62d31e021649e0bd229df1699a6a7058e0cfb705"
  says: the module is set up for an NFT hook at the block
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This module counts votes for one NFT collection. delegateBySig accepts only an ECDSA signature, so a holder whose account takes real code can no longer delegate by signature. Calling delegate directly still works, and an EIP-7702 delegation keeps signing.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x91ff7f888ffe0f7d71f98dcd8f4a70ccaf51d59b#code) sets the delegation for the address that ECDSA recovers and never asks the holder's account.
- [delegate](https://etherscan.io/address/0x91ff7f888ffe0f7d71f98dcd8f4a70ccaf51d59b#code) sets the same delegation for the caller, with no signature.

## Reviewer notes

### Mechanism

The clone forwards every call to 0x91ff7f88. OpenZeppelin's Votes.delegateBySig (144-163) recovers the signer with ECDSA.recover, uses its nonce and calls _delegate. delegate (136-139) and the module's own delegate(address,uint256[]) act for msg.sender. JB721Checkpoints overrides neither signed function.

### Checks

- eth_getCode at block 26,681,991: 44 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,681,991: no answer
- Etherscan for 0x61b50c140c24081ac8cf51e9f9540cef953e09bd: verified, name JB721Checkpoints
- value at block 26,681,991: 0.00 ETH + 0 priced tokens = $0
- The clone has no code at block 26,600,000 and has code at 26,650,000, so it is newer than the study's block; its implementation's row was removed as not used on its own.
- The clone pushes the address after `3d3d3d3d363d3d3736` instead of the EIP-1167 prefix, which the scaffold does not read as a proxy.
- Covered by the amended EIP-8151: the holder delegates directly or its wallet vouches.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26681991; found by #4340, a live contract running code that had been removed as not used on its own.
