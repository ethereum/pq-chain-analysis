---
id: land-057a2a26-rotate-signer-before-migrating
format: 2
title: 'Land: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "Every signed round closed in November 2022. If the owner reopens one, a signer with real code breaks it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  name: Land
  code: verified
  code_url: https://etherscan.io/address/0x057a2a26d9795a84f9a8cf8459776a03ef60d388#code
  copies: 1
  upgradeable: 'no'
  admin: '0x633c587abb0890dd5bbcebd243e146c13ac084e1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  file: Land.sol
  line: 252
  has: return hash.toEthSignedMessageHash().recover(signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  file: Land.sol
  line: 398
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: window-condition
  source: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  file: Land.sol
  line: 370
  has: startTime <= block.timestamp &&
  says: Each signed round runs only from its start until the next round's start
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-end
  source: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  file: Land.sol
  line: 371
  has: block.timestamp < endTime,
  says: A round's window ends at its end time
  for:
  - what
  - evidence-1
  - notes
- id: end-presaler2starttime
  call: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  fn: presaleR2StartTime()(uint256)
  is: '1667554620'
  says: presaleR2StartTime is 1667554620, in November 2022, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: end-allowlistr1starttime
  call: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  fn: allowListR1StartTime()(uint256)
  is: '1667555280'
  says: allowListR1StartTime is 1667555280, in November 2022, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: end-allowlistr2starttime
  call: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  fn: allowListR2StartTime()(uint256)
  is: '1667555940'
  says: allowListR2StartTime is 1667555940, in November 2022, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: end-claimablestarttime
  call: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  fn: claimableStartTime()(uint256)
  is: '1667556720'
  says: claimableStartTime is 1667556720, in November 2022, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: end-mintstarttime
  call: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  fn: mintStartTime()(uint256)
  is: '1667557380'
  says: mintStartTime is 1667557380, in November 2022, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: setter-presale
  source: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  file: Land.sol
  line: 379
  has: function setPresaleStartTime(uint256 _r1StartTime, uint256 _r2StartTime) external onlyOwner {
  says: The owner can set the presale windows
  for:
  - what
  - evidence-2
  - notes
- id: setter-allowlist
  source: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  file: Land.sol
  line: 384
  has: function setAllowListStartTime(uint256 _r1StartTime, uint256 _r2StartTime) external onlyOwner {
  says: The owner can set the allow-list windows
  for:
  - what
  - evidence-2
  - notes
- id: setter-claim
  source: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  file: Land.sol
  line: 389
  has: function setClaimableStartTime(uint256 _startTime) external onlyOwner {
  says: The owner can set the claim window's start
  for:
  - what
  - evidence-2
  - notes
- id: setter-mint
  source: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  file: Land.sol
  line: 393
  has: function setMintStartTime(uint256 _mintStartTime, uint256 _mintEndTime) external onlyOwner {
  says: The owner can set the mint start, which ends the claim window
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x057a2a26d9795a84f9a8cf8459776a03ef60d388'
  fn: owner()(address)
  is: '0x633c587abb0890dd5bbcebd243e146c13ac084e1'
  says: The owner at the block
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0x633c587abb0890dd5bbcebd243e146c13ac084e1'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x633c587abb0890dd5bbcebd243e146c13ac084e1'
  min: 1
  says: The owner has sent transactions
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
- who: "reader-12"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _verify (Land.sol:252) checks only the stored signer, no 1271 selector is in the code, and onlyOwner setSigner (line 398) lets the live EOA owner (nonce 15) replace it."
  claims: "42555813c6aef0e27ba8b3fd6a98b5070564481492f5b6edc67d3c081afd8b9b"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: all five signed windows ended Nov 2022 (start-time reads); _verify (Land.sol:252) is the only recover; owner setters reopen; setSigner onlyOwner"
  claims: "44c575ed03319829e4c829ff14176701dea28ef46aaf3d8fb5f3ec6b5f00283c"
related: []
---

## What happens

Land's five signed rounds (two presale, two allow-list, one claim) each need the stored signer's ECDSA signature, and every round's window ended in November 2022. The owner can set new windows; then mints and claims fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [The presale, allow-list and claim functions](https://etherscan.io/address/0x057a2a26d9795a84f9a8cf8459776a03ef60d388#code) run only between their round's start and the next round's start, and check an ECDSA signature against the stored signer.
- [setPresaleStartTime, setAllowListStartTime, setClaimableStartTime and setMintStartTime](https://etherscan.io/address/0x057a2a26d9795a84f9a8cf8459776a03ef60d388#code) set the windows; only the owner can call them.
- Each round's window ended in November 2022; the owner is [0x633c…84e1](https://etherscan.io/address/0x633c587abb0890dd5bbcebd243e146c13ac084e1), an account without code.

## Reviewer notes

### Mechanism

_verify (Land.sol, line 247) recovers a signer on line 252 and tests it on line 252 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Land.sol, line 398) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: each round's window (mustBetween, line 367) ends at the next start time, and presaleR2StartTime, allowListR1StartTime, allowListR2StartTime, claimableStartTime and mintStartTime all fall in November 2022. The owner, an account without code that has sent transactions, can set new windows (lines 379 to 393); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the five signed rounds' windows, all ended in November 2022, and the owner's setters that reopen them; migration notice and rating stand.
