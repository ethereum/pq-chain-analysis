---
id: bullyverseavatar-6c56578d-rotate-signer-before-migrating
format: 2
title: 'BullyverseAvatar: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The allowlist window ended and the cap is reached. If the owner reopens both, a signer with real code breaks it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c56578d790ce7d0d63b16ecf0046eb95cd9c73b'
  name: BullyverseAvatar
  code: verified
  code_url: https://etherscan.io/address/0x6e8ee9e2ca1f3ffb355102a465985a679f496d69#code
  proxy_of: '0x6e8ee9e2ca1f3ffb355102a465985a679f496d69'
  copies: 2
  family: 74c20ee904ac94357c5513273a1989be
  upgradeable: 'yes'
  admin: '0x810939c7fd3c975740b536e673ab221f4e94d032'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 20
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6e8ee9e2ca1f3ffb355102a465985a679f496d69'
  file: contracts/BullyverseAvatar.sol
  line: 118
  has: if (ECDSAUpgradeable.recover(hash, signature) != signer) revert SignatureMismatch();
  says: mintAllowlist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6e8ee9e2ca1f3ffb355102a465985a679f496d69'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6e8ee9e2ca1f3ffb355102a465985a679f496d69'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6e8ee9e2ca1f3ffb355102a465985a679f496d69'
  file: contracts/BullyverseAvatar.sol
  line: 423
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf77b0d21322e315bcc19e20ebb6c77c49ba9a6b4'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x6e8ee9e2ca1f3ffb355102a465985a679f496d69'
  file: 'contracts/BullyverseAvatar.sol'
  line: 109
  has: 'if (allowlistMintStartTime == 0 || block.timestamp < allowlistMintStartTime || block.timestamp >= allowlistMintEndTime) revert AllowlistMintNotStarted();'
  says: mintAllowlist, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x6c56578d790ce7d0d63b16ecf0046eb95cd9c73b'
  fn: 'allowlistMintEndTime()(uint256)'
  is: 1701288015
  says: At the block allowlistMintEndTime() is 1701288015, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: supply-require
  source: '0x6e8ee9e2ca1f3ffb355102a465985a679f496d69'
  file: 'contracts/BullyverseAvatar.sol'
  lines:
  - 125
  - 158
  has: 'if (totalSupply() + quantity > MAX_SUPPLY) revert MaxSupplyExceeded();'
  says: the allowlist and public mints also require the minted count to stay under MAX_SUPPLY
  for:
  - what
  - notes
- id: supply-minted
  call: '0x6c56578d790ce7d0d63b16ecf0046eb95cd9c73b'
  fn: 'totalSupply()(uint256)'
  is: 2500
  says: At the block totalSupply() is 2500
  for:
  - what
  - notes
- id: supply-cap
  call: '0x6c56578d790ce7d0d63b16ecf0046eb95cd9c73b'
  fn: 'MAX_SUPPLY()(uint256)'
  is: 2500
  says: At the block MAX_SUPPLY() is 2500, so the supply require fails for any quantity
  for:
  - what
  - evidence-2
  - notes
- id: supply-setter
  source: '0x6e8ee9e2ca1f3ffb355102a465985a679f496d69'
  file: 'contracts/BullyverseAvatar.sol'
  lines:
  - 411
  - 412
  has: 'function setSupply(uint256 _maxSupply) external onlyOwner {'
  says: setSupply raises the cap, so the owner can reopen the supply gate
  for:
  - what
  - notes
- id: guard-setter
  source: '0x6e8ee9e2ca1f3ffb355102a465985a679f496d69'
  file: 'contracts/BullyverseAvatar.sol'
  lines:
  - 398
  - 405
  has: 'function setMintStartTime('
  says: setMintStartTime resets the mint window, one of the two shut gates
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x6c56578d790ce7d0d63b16ecf0046eb95cd9c73b'
  fn: 'owner()(address)'
  is: '0x810939c7fd3c975740b536e673ab221f4e94d032'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('if (allowlistMintStartTime == 0 || block.timestamp < allowlistMintStartTime || blo) that fails at the block ( fn: 'allowlistMintEndTime()(uint256)'  is: 1701288015 ); the owner, an account without code, can reopen it ('function setMintStartTime('). Every claim is backed by a check that passed on the node."
  claims: "785654aeeb91bcdc9c1b32ffe88c3bd72ffefee50353f1c7549ebea584d455a5"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran ok: the signed allowlist mint sits behind the ended window and the full 2500-token cap, and setMintStartTime plus setSupply (onlyOwner, live owner) reopen both"
  claims: "51af47757a948e021969ccad215611d5daa3d781d964dfc41d21d29529855540"
- who: "parithosh:01a25b3b-c678, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim re-ran ok: the signed allowlist mint sits behind the ended window and the full 2500-token cap, and setMintStartTime plus setSupply (onlyOwner, live owner) reopen both"
  claims: "3aa7f3c31ed2f4cceabdd4052d700368a1f78957ec7dd8bcf9f6769afe2f5a0d"
related: []
---

## What happens

BullyverseAvatar checks the signer's ECDSA signature for allowlist mints, but the allowlist window ended and the 2500-token cap is fully minted. The owner can reopen both; then a signer that takes real code breaks allowlist mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mintAllowlist](https://etherscan.io/address/0x6e8ee9e2ca1f3ffb355102a465985a679f496d69#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner, setMintStartTime and setSupply](https://etherscan.io/address/0x6e8ee9e2ca1f3ffb355102a465985a679f496d69#code) change the signer and reopen the allowlist, whose window ended in November 2023 and whose cap is fully minted; only the owner can call them.
- The address recovered in its latest signature check on record is [0xf77b…a6b4](https://etherscan.io/address/0xf77b0d21322e315bcc19e20ebb6c77c49ba9a6b4), an account without code.

## Reviewer notes

### Mechanism

mintAllowlist (contracts/BullyverseAvatar.sol, line 108) recovers a signer on line 118 and tests it on line 118 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/BullyverseAvatar.sol, line 423) writes it. The mints also require the minted count to stay under MAX_SUPPLY (lines 125 and its repeats); at the block 2500 tokens are minted against the 2500 cap, and setSupply (line 411) raises it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: allowlistMintEndTime() is 1701288015, a time in November 2023, so mintAllowlist, the signed entry, reverts at line 109, and the supply require at line 125 also fails (2500 of the 2500 cap minted). The owner, an account without code that has sent transactions, can reopen both with setMintStartTime (line 398) and setSupply (line 411); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
- 2026-12-09: the second reading finds the supply cap also reached (totalSupply 2500 equals MAX_SUPPLY 2500); reopening needs setSupply besides setMintStartTime.
