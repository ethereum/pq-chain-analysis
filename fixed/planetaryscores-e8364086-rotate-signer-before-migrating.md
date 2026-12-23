---
id: planetaryscores-e8364086-rotate-signer-before-migrating
format: 2
title: 'PlanetaryScores: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Minting is closed at the block. If the owner reopens early discovery, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe83640865120867fa59623703d04dfb63f0abaca'
  name: PlanetaryScores
  code: verified
  code_url: https://etherscan.io/address/0xe83640865120867fa59623703d04dfb63f0abaca#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8d09f812d956b954087fe9be9f5c927b358dd351'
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
  source: '0xe83640865120867fa59623703d04dfb63f0abaca'
  file: contracts/PlanetaryTokenVerifier.sol
  line: 34
  has: .recover(_token) == _signer;
  says: _verifyTokenForAddress recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe83640865120867fa59623703d04dfb63f0abaca'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe83640865120867fa59623703d04dfb63f0abaca'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe83640865120867fa59623703d04dfb63f0abaca'
  file: contracts/PlanetaryScores.sol
  line: 215
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xe83640865120867fa59623703d04dfb63f0abaca'
  file: 'contracts/PlanetaryScores.sol'
  line: 131
  has: 'if (_mintState != MintStates.EARLY_DISCORVEY) revert InvalidMintState();'
  says: 'earlyDiscoveryMint runs only in the early-discovery state'
  for: [what, justification, notes]
- id: shut-flag
  storage: '0xe83640865120867fa59623703d04dfb63f0abaca'
  slot: 11
  is: '0x0000000000000000000001038d09f812d956b954087fe9be9f5c927b358dd351'
  says: '_mintState (slot 11, byte 20) is 3, CLOSED: earlyDiscoveryMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe83640865120867fa59623703d04dfb63f0abaca'
  file: 'contracts/PlanetaryScores.sol'
  lines: [224, 226]
  has: 'function setMintState(uint256 _state) external onlyOwner { if (_state > uint256(MintStates.CLOSED)) revert InvalidMintState(); _mintState = MintStates(_state);'
  says: 'the owner can set any mint state'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe83640865120867fa59623703d04dfb63f0abaca'
  fn: 'owner()(address)'
  is: '0x8d09f812d956b954087fe9be9f5c927b358dd351'
  says: 'the owner can call the setter'
  for: [what, evidence-2, notes]
- id: shut-owner-code
  code: '0x8d09f812d956b954087fe9be9f5c927b358dd351'
  is: empty
  says: 'the owner is an account without code'
  for: [notes]
- id: shut-owner-nonce
  nonce: '0x8d09f812d956b954087fe9be9f5c927b358dd351'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: Line 34 compares ECDSA recover to stored _signer with no 1271 selector in code; setSigner (PlanetaryScores.sol:215, onlyOwner) rotates it and the owner is a live EOA."
  claims: "c6d2f516cb10eb08e5bb774939151bdaba3afed38af9ac63f3698253463ee1b9"
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _mintState is 3 (CLOSED) in slot 11 so earlyDiscoveryMint reverts at line 131; setMintState (line 224) is onlyOwner, owner codeless"
  claims: "2d3f32a1b7bfa73c4559e82336be0b2c0b05493c23d6e81569eea115ebf7b0a9"
related: []
---

## What happens

PlanetaryScores's earlyDiscoveryMint checks the stored signer's ECDSA signature and is shut at the block: minting is closed. If the owner sets the early-discovery state again, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [_verifyTokenForAddress](https://etherscan.io/address/0xe83640865120867fa59623703d04dfb63f0abaca#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setMintState](https://etherscan.io/address/0xe83640865120867fa59623703d04dfb63f0abaca#code) change the signer and reopen earlyDiscoveryMint, which is shut at the block.

## Reviewer notes

### Mechanism

_verifyTokenForAddress (contracts/PlanetaryTokenVerifier.sol, line 26) recovers a signer on line 34 and tests it on line 34 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. _setSigner (contracts/PlanetaryTokenVerifier.sol, line 21) writes it, called by setSigner. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: _mintState is CLOSED (3), so earlyDiscoveryMint reverts at line 131. The owner, an account without code that has sent transactions, can set the state with setMintState (line 224); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#589) states the shut signed path and how it reopens; migration notice and rating stand.
