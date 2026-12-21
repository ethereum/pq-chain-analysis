---
id: token-5d176f02-rotate-signer-before-migrating
format: 2
title: 'Token: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Reward mints are off. If the owner sets a mixer, a signer with real code breaks signed reward mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x5d176f02cfd0f96484ee521b2739c27f274180a7#code
  copies: 2
  family: 750e92be646f8a502ad07661d7d2340f
  upgradeable: 'no'
  admin: '0xb5274f260c3904e7f3c0f6dabdf64f60afa8646a'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateTeamAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  file: contracts/token/token.sol
  line: 196
  has: address signer = ecrecover(hash, _v, _r, _s);
  says: executeSetIfSignatureMatch recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  file: contracts/token/token.sol
  line: 198
  has: 'require(signer == teamAddress, "MyFunction: invalid signature");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  file: contracts/token/token.sol
  line: 166
  has: function updateTeamAddress
  says: updateTeamAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  fn: teamAddress()(address)
  is: '0xb5274f260c3904e7f3c0f6dabdf64f60afa8646a'
  says: The signer it keeps in storage is 0xb5274f260c3904e7f3c0f6dabdf64f60afa8646a at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xb5274f260c3904e7f3c0f6dabdf64f60afa8646a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-entry
  source: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  file: contracts/token/token.sol
  lines:
  - 96
  - 99
  has: 'uint256 rewardAmount = getRewardAmount( commitment, getRewardAmountDuration );'
  says: rewardsMint, the signed entry, calls getRewardAmount before it checks the signature on line 125
  for:
  - what
  - notes
- id: guard-order
  source: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  file: contracts/token/token.sol
  line: 125
  has: executeSetIfSignatureMatch(
  says: rewardsMint checks the signature on line 125, after getRewardAmount
  for:
  - what
  - notes
- id: guard-condition
  source: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  file: contracts/token/token.sol
  line: 141
  has: uint256 depositTime = mixerContract.commitmentDate(commitment);
  says: getRewardAmount always calls the mixer contract, so rewardsMint reverts when no mixer is set
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  fn: mixerContract()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: At the block no mixer is set, so the call on line 141 reverts
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-code
  code: '0x0000000000000000000000000000000000000000'
  is: empty
  says: The zero address has no code, so a call to it that expects a return value reverts
  for:
  - what
  - notes
- id: guard-reverts
  call: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  fn: getRewardAmount(uint256,uint256)(uint256)
  args:
  - 1
  - 0
  reverts: true
  says: At the block getRewardAmount reverts, as every rewardsMint call does before its signature check
  for:
  - what
  - notes
- id: guard-setter
  source: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  file: contracts/token/token.sol
  lines:
  - 56
  - 58
  has: 'function updateMixerContractAddress( Mixer contractAddress ) public onlyOwner {'
  says: The owner can set the mixer with updateMixerContractAddress
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x5d176f02cfd0f96484ee521b2739c27f274180a7'
  fn: owner()(address)
  is: '0xb5274f260c3904e7f3c0f6dabdf64f60afa8646a'
  says: The owner, who can reopen it, is 0xb5274f260c3904e7f3c0f6dabdf64f60afa8646a
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xb5274f260c3904e7f3c0f6dabdf64f60afa8646a'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0xb5274f260c3904e7f3c0f6dabdf64f60afa8646a'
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
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: executeSetIfSignatureMatch ecrecovers then requires signer == teamAddress (token.sol:196-198), no 1271 selector; onlyOwner updateTeamAddress (166) rotates; signer 0xb527\u2026646a is codeless"
  claims: "e820be681a340627cc56294c4322dd38c443734f89c0d446df9b07b72d07ab3c"
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: rewardsMint (token.sol:61-131) always reaches getRewardAmount's mixer call (141) before the signature check (125); mixerContract is zero and the call reverts on node; onlyOwner updateMixerContractAddress (56), owner a live EOA"
  claims: "50aa8ad447e5e0c5ede7385eeba98cbd728a2f7e8412b7d00e216500851c7505"
related: []
---

## What happens

Token checks the signer's ECDSA signature for reward mints, but reward mints are off because no mixer is set. The owner can set a mixer; then a signer that takes real code breaks reward mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [executeSetIfSignatureMatch](https://etherscan.io/address/0x5d176f02cfd0f96484ee521b2739c27f274180a7#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateTeamAddress and updateMixerContractAddress](https://etherscan.io/address/0x5d176f02cfd0f96484ee521b2739c27f274180a7#code) change the signer and set the mixer that reward mints need, which is unset; only the owner can call them.
- The signer at the block is [0xb527…646a](https://etherscan.io/address/0xb5274f260c3904e7f3c0f6dabdf64f60afa8646a), an account without code.

## Reviewer notes

### Mechanism

executeSetIfSignatureMatch (contracts/token/token.sol, line 174) recovers a signer on line 196 and tests it on line 198 against the signer it keeps in storage (teamAddress() returns 0xb5274f260c3904e7f3c0f6dabdf64f60afa8646a). Neither isValidSignature selector is in the code, so that account is never asked. updateTeamAddress (contracts/token/token.sol, line 166) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mixerContract() is the zero address, so rewardsMint, the signed entry, reverts in getRewardAmount's call to the mixer at line 141, before the signature check on line 125. The owner, an account without code that has sent transactions, can set a mixer with updateMixerContractAddress (line 56); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
