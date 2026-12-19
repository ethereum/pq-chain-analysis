---
id: glitchgirls-b2a3fe3d-rotate-signer-before-migrating
format: 2
title: 'GlitchGirls: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No sale is live at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de'
  name: GlitchGirls
  code: verified
  code_url: https://etherscan.io/address/0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de#code
  copies: 1
  admin: '0x94c203db7201d5c605e9855af1c693854300e03a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de'
  file: contracts/GGMainContract.sol
  line: 112
  has: return _signerAddress == hash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de'
  file: contracts/GGMainContract.sol
  line: 183
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x773005d8f295a346c1b3c8749d45c72b45d399d0'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de'
  file: 'GGMainContract.sol'
  line: 123
  has: 'require(publicLive || registerLive, "31");'
  says: 'mintGG reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de'
  fn: 'publicLive()(bool)'
  is: false
  says: 'publicLive at the block: mintGG is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de'
  file: 'GGMainContract.sol'
  lines: [173, 179]
  has: 'function toggleWhiteList(uint256 typeToActivate) external onlyOwner { if (typeToActivate == 1) { whitelistLive = !whitelistLive; } else if (typeToActivate == 2) { registerLive = !registerLive; } else if (typeToActivate == 3) { publicLive ='
  says: 'the owner can turn one on with toggleWhiteList'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de'
  fn: 'owner()(address)'
  is: '0x94c203db7201d5c605e9855af1c693854300e03a'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-flag-2
  call: '0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de'
  fn: 'registerLive()(bool)'
  is: false
  says: 'the register sale is off'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintGG is shut at the block (publicLive() read; GGMainContract.sol:123); the owner can reopen it with toggleWhiteList (line 173); recovery against the signer, no 1271 selector."
  claims: "e705f7707ba32f70a5a8f3183df73a77ce4cf2c8b1a70a75dea6640e4a5ed8ae"
related: []
---

## What happens

GlitchGirls's mintGG checks the stored signer's ECDSA signature, and at the block mintGG is shut: neither the public nor the register sale is live. The owner can turn one on; then a signer that takes real code breaks mintGG. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleWhiteList](https://etherscan.io/address/0xb2a3fe3d512c1e0102d85f89caab403b94b7d0de#code) change the signer and reopen mintGG, which is shut at the block.
- The address recovered in its latest signature check on record is [0x7730…99d0](https://etherscan.io/address/0x773005d8f295a346c1b3c8749d45c72b45d399d0), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/GGMainContract.sol, line 111) recovers a signer on line 112 and tests it on line 112 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/GGMainContract.sol, line 183) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: publicLive() and registerLive() are false, so mintGG reverts at line 123. The owner, an account without code that has sent transactions, can turn them on with toggleWhiteList (line 173); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
