---
id: passphrase-4862e688-rotate-signer-before-migrating
format: 2
title: 'Passphrase: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No game exists at the block, so claimReward is shut. Once one runs, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  name: Passphrase
  code: verified
  code_url: https://etherscan.io/address/0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  file: Passphrase.sol
  line: 2130
  has: address recoveredAddress = signedMessageHash.recover(_signature);
  says: claimReward recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  file: Passphrase.sol
  line: 2133
  has: if (recoveredAddress != signer) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  file: Passphrase.sol
  line: 1967
  has: function changeSigner
  says: changeSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  fn: signer()(address)
  is: '0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
  says: The signer it keeps in storage is 0x1ef5e3c23bb482b3f34e137c88e59d20083be836 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  file: 'Passphrase.sol'
  lines: [2082, 2083]
  has: 'if (_game.gameCreator == address(0)) { revert GameDoesnotExists();'
  says: 'claimReward reverts unless the game it names exists'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  fn: 'totalGamesCreated()(uint256)'
  is: 0
  says: 'no game has been created at the block: claimReward is shut'
  for: [what, evidence-1, notes]
- id: shut-setter
  source: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  file: 'Passphrase.sol'
  lines: [1981, 1984]
  has: 'function setGameCreationAccess( address _address, bool _access ) external onlyOwner {'
  says: 'the owner can allow an address to create games with setGameCreationAccess'
  for: [what, evidence-1, notes]
- id: shut-setter-2
  source: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  file: 'Passphrase.sol'
  lines: [2002, 2005]
  has: 'function createGame( uint56 _maxPlayers, uint128 _gamePrice ) external onlyWhitelisted {'
  says: 'an allowed address opens a game with createGame'
  for: [what, evidence-1, notes]
- id: shut-owner
  call: '0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6'
  fn: 'owner()(address)'
  is: '0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
  says: 'the owner is 0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
  for: [what, evidence-1, notes]
- id: shut-owner-code
  code: '0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
  is: empty
  says: 'the owner is an account without code: a live key'
  for: [what, evidence-1, notes]
- id: shut-owner-nonce
  nonce: '0x1ef5e3c23bb482b3f34e137c88e59d20083be836'
  min: 1
  says: 'the owner has sent transactions'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: claimReward recovers with ECDSA (line 2130), matches stored signer (2133), no 1271 selector; changeSigner onlyOwner (1967); signer 0x1ef5\u2026e836 is a code-less key at the block."
  claims: "e5c9a215dedfd3c0b9863845dd416e07a23cbb3b248277f7562bd40dc65c488a"
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimReward (line 2130-2133) checks ECDSA against signer 0x1ef5\u2026e836, a code-less key; no 1271; dormant at 0 games, reopened by the live owner (nonce 26) via setGameCreationAccess"
  claims: "c409c11ff8b108755344501a1d94777a4b25ef7e11bad415de59d8e4ae0ca26d"
related: []
---

## What happens

Passphrase's claimReward checks the stored signer's ECDSA signature, and at the block it is shut: no game exists. The owner can let a creator open one; once players fill it, a signer that takes real code breaks claimReward. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [claimReward](https://etherscan.io/address/0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6#code) checks an ECDSA signature against the stored signer and never asks that account; no game exists at the block, and the owner can allow a creator with [setGameCreationAccess](https://etherscan.io/address/0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6#code).
- [changeSigner](https://etherscan.io/address/0x4862e688369dcd6e6e4284ac65b0ab63fb9170a6#code) changes the signer; only the owner can call it.
- The signer at the block is [0x1ef5…e836](https://etherscan.io/address/0x1ef5e3c23bb482b3f34e137c88e59d20083be836), an account without code.

## Reviewer notes

### Mechanism

claimReward (Passphrase.sol, line 2072) recovers a signer on line 2130 and tests it on line 2133 against the signer it keeps in storage (signer() returns 0x1ef5e3c23bb482b3f34e137c88e59d20083be836). Neither isValidSignature selector is in the code, so that account is never asked. changeSigner (Passphrase.sol, line 1967) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalGamesCreated() is 0 at the block, so claimReward reverts with GameDoesnotExists (line 2083). The owner, an account without code that has sent transactions, can allow a creator with setGameCreationAccess (line 1981); that creator opens a game with createGame (line 2002), and claimReward runs once players fill it with buyGame (line 2055). The path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
