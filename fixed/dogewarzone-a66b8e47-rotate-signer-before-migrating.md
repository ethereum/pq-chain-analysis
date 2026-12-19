---
id: dogewarzone-a66b8e47-rotate-signer-before-migrating
format: 2
title: 'DOGEWarzone: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Staking has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  name: DOGEWarzone
  code: verified
  code_url: https://etherscan.io/address/0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3a0bef9700474a00b10a1063b59685de6e690c08'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  file: contracts/ShibaDogeWarzone.sol
  line: 250
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  file: contracts/ShibaDogeWarzone.sol
  line: 251
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  file: contracts/ShibaDogeWarzone.sol
  line: 309
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  fn: signerAddress()(address)
  is: '0x5abef98fdd9a83b1c8c90224f86673959c19c701'
  says: The signer it keeps in storage is 0x5abef98fdd9a83b1c8c90224f86673959c19c701 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5abef98fdd9a83b1c8c90224f86673959c19c701'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  file: 'ShibaDogeWarzone.sol'
  line: 106
  has: 'require(block.timestamp < stakingEndTime, "Staking has ended");'
  says: 'deposit reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  fn: 'stakingEndTime()(uint256)'
  is: 1657066915
  says: 'stakingEndTime at the block: deposit is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  file: 'ShibaDogeWarzone.sol'
  lines: [327, 329]
  has: 'function setStakingEndTime(uint256 endTime) external onlyOwner { require(endTime > stakingEndTime); stakingEndTime = endTime;'
  says: 'the owner can extend it with setStakingEndTime'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755'
  fn: 'owner()(address)'
  is: '0x3a0bef9700474a00b10a1063b59685de6e690c08'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: deposit is shut at the block (stakingEndTime() read; ShibaDogeWarzone.sol:106); the owner can reopen it with setStakingEndTime (line 327); recovery against the signer, no 1271 selector."
  claims: "44552c3edd6abfc6f5c62e6bd2eae78f2cf94bc8bebf6f9921f04a9b04c84701"
related: []
---

## What happens

DOGEWarzone's deposit checks the stored signer's ECDSA signature, and at the block deposit is shut: staking ended in July 2022. The owner can extend it; then a signer that takes real code breaks deposit. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress and setStakingEndTime](https://etherscan.io/address/0xa66b8e4738737eb4ae0f5fe8b5a36633983e5755#code) change the signer and reopen deposit, which is shut at the block.
- The signer at the block is [0x5abe…c701](https://etherscan.io/address/0x5abef98fdd9a83b1c8c90224f86673959c19c701), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/ShibaDogeWarzone.sol, line 241) recovers a signer on line 250 and tests it on line 251 against the signer it keeps in storage (signerAddress() returns 0x5abef98fdd9a83b1c8c90224f86673959c19c701). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/ShibaDogeWarzone.sol, line 309) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: stakingEndTime() is 1657066915 (July 2022), so deposit reverts at line 106. The owner, an account without code that has sent transactions, can extend it with setStakingEndTime (line 327); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
