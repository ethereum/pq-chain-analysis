---
id: mittariapresale-03060e81-rotate-signer-before-migrating
format: 2
title: 'MittariaPresale: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut: every minting phase ended in 2024. The owner can open a new one, then a coded signer breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  name: MittariaPresale
  code: verified
  code_url: https://etherscan.io/address/0x03060e81a41b99a4836cd08724d52af9c0886f93#code
  copies: 1
  admin: '0x160be158cf18f310d9650864bb894e62d0afdafa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  file: contracts/custom-wtg/Presale.sol
  line: 143
  has: address signer = messageHash.toEthSignedMessageHash().recover(_signature);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  file: contracts/custom-wtg/Presale.sol
  line: 144
  has: require(verifier == signer, "Invalid proof");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  file: contracts/custom-wtg/Presale.sol
  line: 197
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  fn: verifier()(address)
  is: '0x92a6f5e7ed1f96984f778e1f45f542f1e7e42e4d'
  says: The signer it keeps in storage is 0x92a6f5e7ed1f96984f778e1f45f542f1e7e42e4d at the block
  for:
  - action
  - notes
  - justification
  - what
- id: signer-code
  code: '0x92a6f5e7ed1f96984f778e1f45f542f1e7e42e4d'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: window-condition
  source: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  file: contracts/custom-wtg/Presale.sol
  lines:
  - 86
  - 87
  has: require(phase.configs.startTime <= block.timestamp, "Not started"); require(block.timestamp <= phase.configs.endTime, "Ended");
  says: the signed call reverts outside the chosen phase's window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-0
  call: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  fn: getPhaseInfo(uint32)((bytes32,uint32,uint32,uint32,uint32,uint128),uint16,uint32)
  args:
  - 0
  is:
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - 0
    - 0
    - 0
    - 0
  - 0
  - 0
  says: phase 0 is empty (end 0)
  for:
  - what
  - notes
- id: phase-1
  call: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  fn: getPhaseInfo(uint32)((bytes32,uint32,uint32,uint32,uint32,uint128),uint16,uint32)
  args:
  - 1
  is:
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 2938
    - 1000
    - 1706101200
    - 1706274000
    - 88000000000000000
  - 3
  - 2552
  says: phase 1 ended at 1706274000, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-2
  call: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  fn: getPhaseInfo(uint32)((bytes32,uint32,uint32,uint32,uint32,uint128),uint16,uint32)
  args:
  - 2
  is:
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 1953
    - 1000
    - 1708002682
    - 1708045200
    - 88000000000000000
  - 2
  - 1571
  says: phase 2 ended at 1708045200, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-3
  call: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  fn: getPhaseInfo(uint32)((bytes32,uint32,uint32,uint32,uint32,uint128),uint16,uint32)
  args:
  - 3
  is:
  - - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 4294967295
    - 1
    - 1708002000
    - 1708174800
    - 88000000000000000
  - 1
  - 1960
  says: phase 3 ended at 1708174800, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-4
  call: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  fn: getPhaseInfo(uint32)((bytes32,uint32,uint32,uint32,uint32,uint128),uint16,uint32)
  args:
  - 4
  is:
  - - '0x7c6bb5e0c8509d589786f02f696248e8278de645482d57180983ab345ca0f115'
    - 1667
    - 1
    - 1708261200
    - 1710766800
    - 88000000000000000
  - 2
  - 1645
  says: phase 4 ended at 1710766800, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-phase-5
  call: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  fn: getPhaseInfo(uint32)((bytes32,uint32,uint32,uint32,uint32,uint128),uint16,uint32)
  args:
  - 5
  reverts_with: Invalid phase id
  says: phase 5 does not exist, so no later phase is set
  for:
  - what
  - notes
- id: phase-setter
  source: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  file: contracts/custom-wtg/Presale.sol
  line: 168
  has: function createMintingPhase(Configs calldata _configs) external onlyAllowedExecutor {
  says: an executor or the owner can open a new minting phase
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: executor-owner
  source: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  file: contracts/custom-wtg/Presale.sol
  line: 52
  has: require(executors[_msgSender()] || owner() == _msgSender(), "Not allowed operator");
  says: the owner passes onlyAllowedExecutor
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x03060e81a41b99a4836cd08724d52af9c0886f93'
  fn: owner()(address)
  is: '0x160be158cf18f310d9650864bb894e62d0afdafa'
  says: the owner at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x160be158cf18f310d9650864bb894e62d0afdafa'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-3
  - notes
- id: owner-live
  nonce: '0x160be158cf18f310d9650864bb894e62d0afdafa'
  min: 1
  says: the owner's account has sent transactions, so it can open a phase
  for:
  - what
  - action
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Presale.sol:143-144 checks the recovered signer against the stored verifier with no ERC-1271 path, setVerifier (line 197) replaces it, and verifier 0x92a6\u20262e4d has no code at the block."
  claims: "7b02f7c4e7fd972ea4eae483ae88495f6cf80d5a51fdee3360816be6301d8f61"
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: all claims settled: Presale.sol:143-144 recovers and matches the stored verifier, setVerifier (197) replaces it, phases 1-4 ended and live owner 0x160b\u2026dafa can reopen via createMintingPhase (168)"
  claims: "17e25eae2f6d36a00b14575cf61d44f7db4d83d90ef926121da174d8405b3f14"
related: []
---

## What happens

MittariaPresale checks the stored verifier's ECDSA signature, but its signed purchase is shut at the block: every minting phase ended in 2024. The owner can open a new phase; then a signer with real code breaks it. EIP-7702 delegations still work. The verifier can be replaced first.

## Evidence

- [purchase](https://etherscan.io/address/0x03060e81a41b99a4836cd08724d52af9c0886f93#code) reverts outside the chosen phase's window, then recovers the signature with ECDSA against the stored verifier.
- [createMintingPhase and setVerifier](https://etherscan.io/address/0x03060e81a41b99a4836cd08724d52af9c0886f93#code) open a phase and replace the verifier; the owner can call both.
- Every phase ended by 1710766800 and none follows; the owner is [0x160b…dafa](https://etherscan.io/address/0x160be158cf18f310d9650864bb894e62d0afdafa), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/custom-wtg/Presale.sol, line 128) recovers a signer on line 143 and tests it on line 144 against the signer it keeps in storage (verifier() returns 0x92a6f5e7ed1f96984f778e1f45f542f1e7e42e4d). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/custom-wtg/Presale.sol, line 197) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: it requires the chosen phase's startTime <= now <= endTime (lines 86-87); every phase ended by 1710766800 and phase 5 does not exist. An executor or the owner can open one with createMintingPhase (line 168) or updateMintingPhase (line 179); the owner, an account without code that has sent transactions, passes onlyAllowedExecutor itself. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the ended minting phases and the owner's way to open a new one; migration notice and rating stand.
