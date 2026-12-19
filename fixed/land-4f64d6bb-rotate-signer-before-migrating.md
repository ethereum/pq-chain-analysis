---
id: land-4f64d6bb-rotate-signer-before-migrating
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
  address: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  name: Land
  code: verified
  code_url: https://etherscan.io/address/0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa852b17e0063431f1575ab422eafb46a6e217415'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  file: contracts/Land.sol
  line: 251
  has: return hash.toEthSignedMessageHash().recover(signature) == signer;
  says: _verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  file: contracts/Land.sol
  line: 393
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x5e6aa6050292de8e3a478dcd287bfe7afffacfdf'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: window-condition
  source: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  file: contracts/Land.sol
  line: 365
  has: startTime <= block.timestamp &&
  says: Each signed round runs only from its start until the next round's start
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: window-end
  source: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  file: contracts/Land.sol
  line: 366
  has: block.timestamp < endTime,
  says: A round's window ends at its end time
  for:
  - what
  - evidence-1
  - notes
- id: end-presaler2starttime
  call: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  fn: presaleR2StartTime()(uint256)
  is: '1668164400'
  says: presaleR2StartTime is 1668164400, in November 2022, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: end-allowlistr1starttime
  call: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  fn: allowListR1StartTime()(uint256)
  is: '1668150000'
  says: allowListR1StartTime is 1668150000, in November 2022, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: end-allowlistr2starttime
  call: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  fn: allowListR2StartTime()(uint256)
  is: '1668153600'
  says: allowListR2StartTime is 1668153600, in November 2022, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: end-claimablestarttime
  call: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  fn: claimableStartTime()(uint256)
  is: '1668157200'
  says: claimableStartTime is 1668157200, in November 2022, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: end-mintstarttime
  call: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  fn: mintStartTime()(uint256)
  is: '1667775600'
  says: mintStartTime is 1667775600, in November 2022, at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: setter-presale
  source: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  file: contracts/Land.sol
  line: 374
  has: function setPresaleStartTime(uint256 _r1StartTime, uint256 _r2StartTime) external onlyOwner {
  says: The owner can set the presale windows
  for:
  - what
  - evidence-2
  - notes
- id: setter-allowlist
  source: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  file: contracts/Land.sol
  line: 379
  has: function setAllowListStartTime(uint256 _r1StartTime, uint256 _r2StartTime) external onlyOwner {
  says: The owner can set the allow-list windows
  for:
  - what
  - evidence-2
  - notes
- id: setter-claim
  source: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  file: contracts/Land.sol
  line: 384
  has: function setClaimableStartTime(uint256 _startTime) external onlyOwner {
  says: The owner can set the claim window's start
  for:
  - what
  - evidence-2
  - notes
- id: setter-mint
  source: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  file: contracts/Land.sol
  line: 388
  has: function setMintStartTime(uint256 _mintStartTime, uint256 _mintEndTime) external onlyOwner {
  says: The owner can set the mint start, which ends the claim window
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed'
  fn: owner()(address)
  is: '0xa852b17e0063431f1575ab422eafb46a6e217415'
  says: The owner at the block
  for:
  - what
  - evidence-3
  - notes
- id: owner-code
  code: '0xa852b17e0063431f1575ab422eafb46a6e217415'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0xa852b17e0063431f1575ab422eafb46a6e217415'
  min: 1
  says: The owner has sent transactions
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
  note: "tools/verify_card.py, another model, from --prepare: all signed windows ended Nov 2022 (start-time reads); _verify (contracts/Land.sol:251) is the only recover; owner setters reopen; setSigner onlyOwner"
  claims: "0c2822bc34f0f5b680b37d4ff5bfad08c742e926028790f990a45ec9005c0594"
related: []
---

## What happens

Land's five signed rounds (two presale, two allow-list, one claim) each need the stored signer's ECDSA signature, and every round's window ended in November 2022. The owner can set new windows; then mints and claims fail if that signer takes real code. EIP-7702 delegations still work.

## Evidence

- [The presale, allow-list and claim functions](https://etherscan.io/address/0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed#code) run only between their round's start and the next round's start, and check an ECDSA signature against the stored signer.
- [setPresaleStartTime, setAllowListStartTime, setClaimableStartTime and setMintStartTime](https://etherscan.io/address/0x4f64d6bbb6b1cddd60764ed09c1d5fe6b6f7eaed#code) set the windows; only the owner can call them.
- Each round's window ended in November 2022; the owner is [0xa852…7415](https://etherscan.io/address/0xa852b17e0063431f1575ab422eafb46a6e217415), an account without code.

## Reviewer notes

### Mechanism

_verify (contracts/Land.sol, line 246) recovers a signer on line 251 and tests it on line 251 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Land.sol, line 393) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: each round's window (mustBetween, line 362) ends at the next start time, and presaleR2StartTime, allowListR1StartTime, allowListR2StartTime, claimableStartTime and mintStartTime all fall in November 2022. The owner, an account without code that has sent transactions, can set new windows (lines 374 to 388); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the five signed rounds' windows, all ended in November 2022, and the owner's setters that reopen them; migration notice and rating stand.
