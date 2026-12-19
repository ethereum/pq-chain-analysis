---
id: dogiumextraction-3ca6accc-rotate-signer-before-migrating
format: 2
title: 'DOGIUMExtraction: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Staking has ended at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  name: DOGIUMExtraction
  code: verified
  code_url: https://etherscan.io/address/0x3ca6accc609293724cf2867707bbe36a7065bffb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3a0bef9700474a00b10a1063b59685de6e690c08'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  file: contracts/DogiumExtraction.sol
  line: 281
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  file: contracts/DogiumExtraction.sol
  line: 282
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  file: contracts/DogiumExtraction.sol
  line: 340
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  fn: signerAddress()(address)
  is: '0xf1eaddf8453cc8953448b0a21e64c77b4203d230'
  says: The signer it keeps in storage is 0xf1eaddf8453cc8953448b0a21e64c77b4203d230 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xf1eaddf8453cc8953448b0a21e64c77b4203d230'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  file: 'DogiumExtraction.sol'
  line: 137
  has: 'require(block.timestamp < stakingEndTime, "Staking has ended");'
  says: 'deposit reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  fn: 'stakingEndTime()(uint256)'
  is: 1670367596
  says: 'stakingEndTime at the block: deposit is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  file: 'DogiumExtraction.sol'
  lines: [358, 360]
  has: 'function setStakingEndTime(uint256 endTime) external onlyOwner { require(endTime > stakingEndTime); stakingEndTime = endTime;'
  says: 'the owner can extend it with setStakingEndTime'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x3ca6accc609293724cf2867707bbe36a7065bffb'
  fn: 'owner()(address)'
  is: '0x3a0bef9700474a00b10a1063b59685de6e690c08'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Lines 281-282 check the ECDSA signer against signerAddress, updateSignerAddress (line 340) is owner-only, the signer has no code, and no isValidSignature selector exists."
  claims: "8b48a596001dc57ebb911da7537578781baa6490b85760e83ce4c78518181abe"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deposit is shut at the block (stakingEndTime() read; DogiumExtraction.sol:137); the owner can reopen it with setStakingEndTime (line 358); recovery against the signer, no 1271 selector."
  claims: "a908817ec69c767da46d57d357877c4d92fb0c0a7ec657a44ee7f55cbbea662e"
related: []
---

## What happens

DOGIUMExtraction's deposit checks the stored signer's ECDSA signature, and at the block deposit is shut: staking ended in December 2022. The owner can extend it; then a signer that takes real code breaks deposit. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x3ca6accc609293724cf2867707bbe36a7065bffb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress and setStakingEndTime](https://etherscan.io/address/0x3ca6accc609293724cf2867707bbe36a7065bffb#code) change the signer and reopen deposit, which is shut at the block.
- The signer at the block is [0xf1ea…d230](https://etherscan.io/address/0xf1eaddf8453cc8953448b0a21e64c77b4203d230), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (contracts/DogiumExtraction.sol, line 272) recovers a signer on line 281 and tests it on line 282 against the signer it keeps in storage (signerAddress() returns 0xf1eaddf8453cc8953448b0a21e64c77b4203d230). Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/DogiumExtraction.sol, line 340) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: stakingEndTime() is 1670367596 (December 2022), so deposit reverts at line 137. The owner, an account without code that has sent transactions, can extend it with setStakingEndTime (line 358); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
