---
id: mittariawtg-98954e8e-rotate-signer-before-migrating
format: 2
title: 'MittariaWtg: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut: every minting phase ended in 2024. The owner can open a new one, then a coded signer breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x98954e8e24772ecea85710f0987eb50d223cba95'
  name: MittariaWtg
  code: verified
  code_url: https://etherscan.io/address/0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9#code
  proxy_of: '0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9'
  copies: 2
  family: 7580c63f3ec4f49b67b58844a3967832
  upgradeable: 'yes'
  admin: '0x5ce936dc75dd2ce0739cce4feb848615c7312444'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 207
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9'
  file: contracts/custom-wtg/WTG.sol
  line: 146
  has: address signer = messageHash.toEthSignedMessageHash().recover(_signature);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9'
  file: contracts/custom-wtg/WTG.sol
  line: 147
  has: require(verifier == signer, "Invalid proof");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9'
  file: contracts/custom-wtg/WTG.sol
  line: 197
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x98954e8e24772ecea85710f0987eb50d223cba95'
  fn: verifier()(address)
  is: '0x92a6f5e7ed1f96984f778e1f45f542f1e7e42e4d'
  says: The signer it keeps in storage is 0x92a6f5e7ed1f96984f778e1f45f542f1e7e42e4d at the block
  for:
  - action
  - notes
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
  source: '0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9'
  file: contracts/custom-wtg/WTG.sol
  lines:
  - 107
  - 108
  has: require(phase.configs.startTime <= block.timestamp, "Not started"); require(phase.configs.endTime >= block.timestamp, "Ended");
  says: the signed call reverts outside the chosen phase's window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-0
  call: '0x98954e8e24772ecea85710f0987eb50d223cba95'
  fn: getPhaseInfo(uint256)((uint256,uint256,uint32,uint32,uint128),uint16,uint256)
  args:
  - 0
  is:
  - - 0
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
  call: '0x98954e8e24772ecea85710f0987eb50d223cba95'
  fn: getPhaseInfo(uint256)((uint256,uint256,uint32,uint32,uint128),uint16,uint256)
  args:
  - 1
  is:
  - - 6883
    - 6000
    - 1709125200
    - 1711929599
    - 0
  - 4
  - 5617
  says: phase 1 ended at 1711929599, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-phase-2
  call: '0x98954e8e24772ecea85710f0987eb50d223cba95'
  fn: getPhaseInfo(uint256)((uint256,uint256,uint32,uint32,uint128),uint16,uint256)
  args:
  - 2
  reverts_with: Invalid phase id
  says: phase 2 does not exist, so no later phase is set
  for:
  - what
  - notes
- id: phase-setter
  source: '0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9'
  file: contracts/custom-wtg/WTG.sol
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
  source: '0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9'
  file: contracts/custom-wtg/WTG.sol
  line: 49
  has: require(executors[_msgSender()] || owner() == _msgSender(), "Not allowed operator");
  says: the owner passes onlyAllowedExecutor
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x98954e8e24772ecea85710f0987eb50d223cba95'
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "skylenet:T-01a25b90-a716-7080-a89e-66f95bdc85da, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: All claims settled: recover/match at WTG.sol:146-147, setVerifier:197 and createMintingPhase:168 pass onlyAllowedExecutor:49 for the live owner; phases ended (phase-1 1711929599, no phase 2), verifier 0x92a6\u2026e4d codeless"
  claims: "4a09ae10b0e47069c5efabb32c8f541a9432a87f6c44d7617ab017efda1bd6aa"
related: []
---

## What happens

MittariaWtg checks the stored verifier's ECDSA signature, but its signed mint is shut at the block: every minting phase ended in 2024. The owner can open a new phase; then a signer with real code breaks it. EIP-7702 delegations still work. The verifier can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9#code) reverts outside the chosen phase's window, then recovers the signature with ECDSA against the stored verifier.
- [createMintingPhase and setVerifier](https://etherscan.io/address/0xe9bbcd277e2c029c8b5f3c744dad93c290ad01a9#code) open a phase and replace the verifier; the owner can call both.
- Every phase ended by 1711929599 and none follows; the owner is [0x160b…dafa](https://etherscan.io/address/0x160be158cf18f310d9650864bb894e62d0afdafa), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/custom-wtg/WTG.sol, line 142) recovers a signer on line 146 and tests it on line 147 against the signer it keeps in storage (verifier() returns 0x92a6f5e7ed1f96984f778e1f45f542f1e7e42e4d). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/custom-wtg/WTG.sol, line 197) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: it requires the chosen phase's startTime <= now <= endTime (lines 107-108); every phase ended by 1711929599 and phase 2 does not exist. An executor or the owner can open one with createMintingPhase (line 168) or updateMintingPhase (line 179); the owner, an account without code that has sent transactions, passes onlyAllowedExecutor itself. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the ended minting phases and the owner's way to open a new one; migration notice and rating stand.
