---
id: synthia-c94b23b8-rotate-signer-before-migrating
format: 2
title: 'Synthia: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist window ended. If the owner sets a new one, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc94b23b813672464bc3e58cdc470c78a389b3865'
  name: Synthia
  code: verified
  code_url: https://etherscan.io/address/0xc94b23b813672464bc3e58cdc470c78a389b3865#code
  copies: 1
  upgradeable: 'no'
  admin: '0x930523de187dbac6dc58d0de602276a605f5ba78'
value:
  usd: 180
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc94b23b813672464bc3e58cdc470c78a389b3865'
  file: contracts/Synthia.sol
  line: 178
  has: return ecrecover(ethSignedMessageHash, v, r, s) == verifier;
  says: validSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc94b23b813672464bc3e58cdc470c78a389b3865'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc94b23b813672464bc3e58cdc470c78a389b3865'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xc94b23b813672464bc3e58cdc470c78a389b3865'
  file: contracts/Synthia.sol
  line: 143
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc94b23b813672464bc3e58cdc470c78a389b3865'
  fn: verifier()(address)
  is: '0x046c2c915d899d550471d0a7b4d0facf79cde290'
  says: The signer it keeps in storage is 0x046c2c915d899d550471d0a7b4d0facf79cde290 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x046c2c915d899d550471d0a7b4d0facf79cde290'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0xc94b23b813672464bc3e58cdc470c78a389b3865'
  file: contracts/Synthia.sol
  line: 84
  has: 'require(block.timestamp >= startWhitelist && block.timestamp <= endWhitelist, "Not active");'
  says: whitelistMint needs the whitelist window before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-end
  call: '0xc94b23b813672464bc3e58cdc470c78a389b3865'
  fn: endWhitelist()(uint32)
  is: '1681682400'
  says: endWhitelist is 1681682400 (April 2023), long before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: window-setter
  source: '0xc94b23b813672464bc3e58cdc470c78a389b3865'
  file: contracts/Synthia.sol
  lines:
  - 110
  - 112
  has: 'function toggleWhitelistSale(uint32 _start, uint32 _end) external onlyOwner { startWhitelist = _start; endWhitelist = _end;'
  says: The owner can set a new window
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xc94b23b813672464bc3e58cdc470c78a389b3865'
  fn: owner()(address)
  is: '0x930523de187dbac6dc58d0de602276a605f5ba78'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x930523de187dbac6dc58d0de602276a605f5ba78'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x930523de187dbac6dc58d0de602276a605f5ba78'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelist window ended 1681682400; owner (no code) can reopen via toggleWhitelistSale; ecrecover vs verifier, setVerifier replaces it, all checks ok"
  claims: "d91498e1c07d7dfde8aa1d6567c179b3f0a2028c374bdc9e6952b9019346539d"
related: []
---

## What happens

Synthia's signed whitelistMint is dormant: the whitelist window ended in April 2023. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setVerifier can replace the signer first.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xc94b23b813672464bc3e58cdc470c78a389b3865#code) needs the whitelist window open before its ECDSA signature against the stored signer is accepted.
- [toggleWhitelistSale](https://etherscan.io/address/0xc94b23b813672464bc3e58cdc470c78a389b3865#code) reopens the path; only the owner can call it. setVerifier replaces the signer.
- The window ended in April 2023; the owner is [0x9305…ba78](https://etherscan.io/address/0x930523de187dbac6dc58d0de602276a605f5ba78), an account without code.

## Reviewer notes

### Mechanism

validSignature (contracts/Synthia.sol, line 175) recovers a signer on line 178 and tests it on line 178 against the signer it keeps in storage (verifier() returns 0x046c2c915d899d550471d0a7b4d0facf79cde290). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/Synthia.sol, line 143) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: endWhitelist is 1681682400 (April 2023) and whitelistMint (line 84) needs the window before the signature is checked. The owner, an account without code that has sent transactions, can reopen it with toggleWhitelistSale (line 110); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the whitelist window that ended and the owner's toggleWhitelistSale that reopens it; migration notice and rating stand.
