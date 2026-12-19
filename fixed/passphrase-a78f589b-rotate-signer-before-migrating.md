---
id: passphrase-a78f589b-rotate-signer-before-migrating
format: 2
title: 'Passphrase: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No game can pay out at the block, so claimReward is shut. Once one fills, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  name: Passphrase
  code: verified
  code_url: https://etherscan.io/address/0xa78f589b1209674c183a89233a8711fe2894a25e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
value:
  usd: 325
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  file: Passphrase.sol
  line: 2136
  has: address recoveredAddress = signedMessageHash.recover(_signature);
  says: claimReward recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  file: Passphrase.sol
  line: 2139
  has: if (recoveredAddress != signer) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  file: Passphrase.sol
  line: 1968
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  fn: signer()(address)
  is: '0x7534ea7117bc6e9d9404d09c0ae5f77e2334e37f'
  says: The signer it keeps in storage is 0x7534ea7117bc6e9d9404d09c0ae5f77e2334e37f at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x7534ea7117bc6e9d9404d09c0ae5f77e2334e37f'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  file: 'Passphrase.sol'
  lines: [2098, 2099]
  has: 'if (_game.gameStartTime == 0 || block.timestamp < _game.gameStartTime) { revert GameNotStartedYet();'
  says: 'claimReward reverts for a game that is not full or not yet started'
  for: [what, justification, notes]
- id: shut-condition-2
  source: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  file: 'Passphrase.sol'
  lines: [2111, 2112]
  has: 'if (_totalClaimableRewards == _game.totalRewardsClaimed) { revert RewardAlreadyDistributed();'
  says: 'claimReward reverts for a game whose rewards are all paid'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  fn: 'totalGamesCreated()(uint256)'
  is: 3
  says: 'three games exist at the block'
  for: [what, evidence-1, notes]
- id: shut-flag-2
  call: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  fn: 'gameDetails(uint256)(address,bool,bool,uint64,uint56,uint128,uint256)'
  args: [1]
  is: ['0xe88f4d7f234fd9fe8f8e47c327314061a2d6cdfb', true, true, 1688000987, 30, 10000000000000000, 240000000000000000]
  says: 'game 1 has paid all its rewards: 0.24 ETH, 80% of 30 slots at 0.01 ETH'
  for: [what, evidence-1, notes]
- id: shut-flag-3
  call: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  fn: 'gameDetails(uint256)(address,bool,bool,uint64,uint56,uint128,uint256)'
  args: [2]
  is: ['0xe88f4d7f234fd9fe8f8e47c327314061a2d6cdfb', false, false, 0, 30, 10000000000000000, 0]
  says: 'game 2 has not started'
  for: [what, evidence-1, notes]
- id: shut-flag-4
  call: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  fn: 'totalSupply(uint256)(uint256)'
  args: [2]
  is: 16
  says: '16 of the 30 slots of game 2 are sold'
  for: [what, evidence-1, notes]
- id: shut-flag-5
  call: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  fn: 'gameDetails(uint256)(address,bool,bool,uint64,uint56,uint128,uint256)'
  args: [3]
  is: ['0xe88f4d7f234fd9fe8f8e47c327314061a2d6cdfb', false, false, 0, 1000, 10000000000000000, 0]
  says: 'game 3 has not started'
  for: [what, evidence-1, notes]
- id: shut-flag-6
  call: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  fn: 'totalSupply(uint256)(uint256)'
  args: [3]
  is: 2
  says: '2 of the 1,000 slots of game 3 are sold'
  for: [what, evidence-1, notes]
- id: shut-setter
  source: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  file: 'Passphrase.sol'
  lines: [2061, 2062]
  has: 'if (totalSupply(_gameId) + 1 == game.maxPlayers) { game.gameStartTime = uint64(block.timestamp) + 24 hours;'
  says: 'buying the last slot of a game starts it 24 hours later'
  for: [what, evidence-1, notes]
- id: shut-setter-buy
  call: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  fn: 'buyGame(uint256)()'
  args: [2]
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0xaef8b1f8'
  says: 'a slot of game 2 can be bought: a call without payment passes every other guard and stops only at WrongEthSent'
  for: [what, evidence-1, notes]
- id: shut-setter-2
  source: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  file: 'Passphrase.sol'
  lines: [1982, 1985]
  has: 'function setGameCreationAccess( address _address, bool _access ) external onlyOwner {'
  says: 'the owner can allow an address to create games with setGameCreationAccess'
  for: [what, notes]
- id: shut-owner
  call: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  fn: 'owner()(address)'
  is: '0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
  says: 'the owner, who can allow creators with setGameCreationAccess, is 0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
  for: [what, notes]
- id: shut-owner-code
  code: '0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
  is: empty
  says: 'the owner is an account without code: a live key'
  for: [what, notes]
- id: shut-owner-creator
  call: '0xa78f589b1209674c183a89233a8711fe2894a25e'
  fn: 'isWhitelisted(address)(bool)'
  args: ['0xe88f4d7f234fd9fe8f8e47c327314061a2d6cdfb']
  is: true
  says: 'the creator of games 1 to 3 may still create games'
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimReward (2136-2139) checks ECDSA against code-less signer 0x7534\u2026e37f, no 1271; no game can pay at the block, and a simulated buyGame of game 2 stops only at WrongEthSent"
  claims: "590a5e80745081722c6072d76633eb1b9d30dcc1c1c77e7763ffeb378996aec9"
related: []
---

## What happens

Passphrase's claimReward checks the stored signer's ECDSA signature; at the block it is shut, as game 1 has paid out and games 2 and 3 are not full. Players can fill one with buyGame; then a signer with real code breaks claimReward. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claimReward](https://etherscan.io/address/0xa78f589b1209674c183a89233a8711fe2894a25e#code) checks an ECDSA signature against the stored signer and never asks that account; no game can pay out at the block, and a game starts once players fill it with [buyGame](https://etherscan.io/address/0xa78f589b1209674c183a89233a8711fe2894a25e#code).
- [changeSigner](https://etherscan.io/address/0xa78f589b1209674c183a89233a8711fe2894a25e#code) changes the signer; only the owner can call it.
- The signer at the block is [0x7534…e37f](https://etherscan.io/address/0x7534ea7117bc6e9d9404d09c0ae5f77e2334e37f), an account without code.

## Reviewer notes

### Mechanism

claimReward (Passphrase.sol, line 2078) recovers a signer on line 2136 and tests it on line 2139 against the signer it keeps in storage (signer() returns 0x7534ea7117bc6e9d9404d09c0ae5f77e2334e37f). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (Passphrase.sol, line 1968) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: of three games, game 1 has paid all its rewards (0.24 ETH), so claimReward reverts (line 2112), and games 2 (16 of 30 slots sold) and 3 (2 of 1,000) have not started (line 2099). Anyone but the signer can buy a slot with buyGame (a simulated buyGame(2) stops only at the payment check); the last slot starts the game 24 hours later (line 2062). The owner, an account without code, can also allow creators with setGameCreationAccess (line 1982), and the creator of games 1 to 3 is still allowed. The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
