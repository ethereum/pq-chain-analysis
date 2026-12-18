---
id: mittariagenesis-8ff2e72f-rotate-signer-before-migrating
format: 2
title: 'MittariaGenesis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is shut: every minting phase ended in 2023. The owner can open a new one, then a coded signer breaks mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  name: MittariaGenesis
  code: verified
  code_url: https://etherscan.io/address/0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f#code
  copies: 3
  family: ec21ac0e492b8fcd2d82b4e0b0d6bd3d
  upgradeable: 'no'
  admin: '0x160be158cf18f310d9650864bb894e62d0afdafa'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 240
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  file: contracts/Genesis.sol
  line: 162
  has: address signer = messageHash.toEthSignedMessageHash().recover(_signature);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  file: contracts/Genesis.sol
  line: 163
  has: require(verifier == signer, "Invalid proof");
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  file: contracts/Genesis.sol
  line: 210
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  fn: verifier()(address)
  is: '0x1fd480e52a2cf674dabd027ea5da8515f68e56fd'
  says: The signer it keeps in storage is 0x1fd480e52a2cf674dabd027ea5da8515f68e56fd at the block
  for:
  - action
  - notes
  - what
- id: signer-code
  code: '0x1fd480e52a2cf674dabd027ea5da8515f68e56fd'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - notes
  - justification
  - what
- id: window-condition
  source: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  file: contracts/Genesis.sol
  lines:
  - 121
  - 122
  has: require(phase.configs.startTime <= block.timestamp, "Not started"); require(phase.configs.endTime >= block.timestamp, "Ended");
  says: mint reverts outside the chosen phase's window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-0
  call: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  fn: getPhaseInfo(uint256)((uint16,uint16,uint32,uint32,uint128),uint16,uint16)
  args:
  - 0
  is:
  - - 1
    - 1
    - 1693377382
    - 1696055782
    - 10000000000000000
  - 1
  - 1
  says: phase 0 ended at 1696055782, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-1
  call: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  fn: getPhaseInfo(uint256)((uint16,uint16,uint32,uint32,uint128),uint16,uint16)
  args:
  - 1
  is:
  - - 430
    - 1
    - 1694523600
    - 1694566800
    - 40000000000000000
  - 4
  - 430
  says: phase 1 ended at 1694566800, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-2
  call: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  fn: getPhaseInfo(uint256)((uint16,uint16,uint32,uint32,uint128),uint16,uint16)
  args:
  - 2
  is:
  - - 124
    - 124
    - 1694566801
    - 1694610000
    - 0
  - 1
  - 0
  says: phase 2 ended at 1694610000, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-3
  call: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  fn: getPhaseInfo(uint256)((uint16,uint16,uint32,uint32,uint128),uint16,uint16)
  args:
  - 3
  is:
  - - 1617
    - 1
    - 1694696400
    - 1694739600
    - 40000000000000000
  - 3
  - 1617
  says: phase 3 ended at 1694739600, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: phase-4
  call: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  fn: getPhaseInfo(uint256)((uint16,uint16,uint32,uint32,uint128),uint16,uint16)
  args:
  - 4
  is:
  - - 2222
    - 2
    - 1694739601
    - 1694782800
    - 40000000000000000
  - 2
  - 0
  says: phase 4 ended at 1694782800, before the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: no-phase-5
  call: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  fn: getPhaseInfo(uint256)((uint16,uint16,uint32,uint32,uint128),uint16,uint16)
  args:
  - 5
  reverts_with: Invalid phase id
  says: phase 5 does not exist, so no later phase is set
  for:
  - what
  - notes
- id: cap-condition
  source: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  file: contracts/Genesis.sol
  line: 151
  has: require(currentIdx + _amount - 1 <= maxSupply, "Exceed max supply");
  says: every mint must stay within maxSupply
  for:
  - what
  - notes
- id: cap-index
  call: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  fn: currentIdx()(uint256)
  is: 2223
  says: the next token index is 2223
  for:
  - what
  - notes
- id: cap-now
  call: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  fn: maxSupply()(uint256)
  is: 2222
  says: maxSupply is 2222, so no positive mint fits
  for:
  - what
  - notes
- id: cap-setter
  source: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  file: contracts/Genesis.sol
  lines:
  - 167
  - 169
  has: function setTotalSupply(uint16 _maxSupply) external onlyOwner { require(_maxSupply <= 5555, "Invalid max supply"); maxSupply = _maxSupply;
  says: the owner can raise the cap up to 5,555
  for:
  - what
  - action
  - evidence-2
  - notes
- id: phase-setter
  source: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  file: contracts/Genesis.sol
  line: 181
  has: function createMintingPhase(Configs calldata _configs) external onlyOwner {
  says: the owner can open a new minting phase
  for:
  - what
  - action
  - evidence-2
  - justification
  - notes
- id: phase-update
  source: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
  file: contracts/Genesis.sol
  line: 192
  has: function updateMintingPhase(uint256 _phaseId, Configs calldata _configs) external onlyOwner {
  says: the owner can move an existing phase window
  for:
  - what
  - notes
- id: owner
  call: '0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f'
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
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checks settle it: mint recovers ECDSA against the stored verifier (Genesis.sol:162-163), setVerifier rotates it, phases 0-4 ended and cap full, live owner can reopen; PQ-17 fits"
  claims: "6cd701f116cfa4b7af45389d345405d8bc21cfdfaa47c9bbc8050891d2cc3ea4"
related: []
---

## What happens

MittariaGenesis checks the stored verifier's ECDSA signature for mints, but mint is shut at the block: its five minting phases all ended in 2023 and its supply cap is full. The owner can open a phase and raise the cap; then a signer with real code breaks mints. EIP-7702 delegations still work.

## Evidence

- [mint](https://etherscan.io/address/0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f#code) reverts outside the chosen phase's window, then recovers the signature with ECDSA against the stored verifier.
- [createMintingPhase, setTotalSupply and setVerifier](https://etherscan.io/address/0x8ff2e72f8faf05384aeb501ba9644c9759d2fd5f#code) open a phase, raise the cap to 5,555 and replace the verifier; only the owner can call them.
- Phases 0 to 4 ended by 1696055782 and none follows; the owner is [0x160b…dafa](https://etherscan.io/address/0x160be158cf18f310d9650864bb894e62d0afdafa), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/Genesis.sol, line 160) recovers a signer on line 162 and tests it on line 163 against the signer it keeps in storage (verifier() returns 0x1fd480e52a2cf674dabd027ea5da8515f68e56fd). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/Genesis.sol, line 210) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mint requires the chosen phase's startTime <= now <= endTime (lines 121-122); phases 0 to 4 all ended by 1696055782 and phase 5 does not exist. The overall cap is full too: _mintToken requires currentIdx + amount - 1 <= maxSupply (line 151), with currentIdx 2223 and maxSupply 2222. The owner, an account without code that has sent transactions, can open a phase with createMintingPhase or updateMintingPhase (lines 181, 192) and raise the cap to 5,555 with setTotalSupply (line 167); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#508) states the ended minting phases and the owner's way to open a new one; migration notice and rating stand.
