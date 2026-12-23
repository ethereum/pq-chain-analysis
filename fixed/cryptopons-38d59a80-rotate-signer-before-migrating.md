---
id: cryptopons-38d59a80-rotate-signer-before-migrating
format: 2
title: 'Cryptopons: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Its live setCustomBaseUri and burnNFT check the signer at the block; a signer with real code breaks them.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  name: Cryptopons
  code: verified
  code_url: https://etherscan.io/address/0x38d59a8070e955d282b48ab0509f25d2a66528a3#code
  copies: 1
  upgradeable: 'no'
  admin: '0xee1f0dcae931e6f94b5e5f415b01bbff69a6492d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: Cryptopons.sol
  line: 111
  has: '|| ECDSA.recover('
  says: specialMint recovers a signer with ECDSA
  for:
  - what
  - notes
- id: no-1271
  bytecode: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: Cryptopons.sol
  line: 114
  has: ),  proof )  != signer
  says: the recovered address must be the signer it keeps in storage
  for:
  - what
  - notes
- id: setter
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: Cryptopons.sol
  line: 186
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  fn: signer()(address)
  is: '0x00a5bac26c0be6a598d0e524725c85ad8f188baf'
  says: The signer it keeps in storage is 0x00a5bac26c0be6a598d0e524725c85ad8f188baf at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x00a5bac26c0be6a598d0e524725c85ad8f188baf'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-alive
  call: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  fn: 'owner()(address)'
  is: '0xee1f0dcae931e6f94b5e5f415b01bbff69a6492d'
  says: 'the owner is an account without code'
  for: [what, notes]
- id: uri-recover
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: 'Cryptopons.sol'
  lines: [123, 126]
  has: 'keccak256(abi.encodePacked("setCustomBaseUri", _tokenID,_customBaseUri))'
  says: 'setCustomBaseUri recovers a signature with ECDSA against the stored signer'
  for: [what, justification, evidence-1, notes]
- id: uri-caller
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: 'Cryptopons.sol'
  line: 122
  has: 'if(!(owner() == msg.sender || ownerOf(_tokenID) == msg.sender)) revert InvalidCall();'
  says: 'setCustomBaseUri is called only by the owner or the token''s holder'
  for: [what, evidence-1, notes]
- id: burn-recover
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: 'Cryptopons.sol'
  lines: [132, 135]
  has: 'keccak256(abi.encodePacked("burnNFT", _tokenID))'
  says: 'burnNFT recovers a signature with ECDSA against the same signer'
  for: [what, justification, evidence-1, notes]
- id: burn-caller
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: 'Cryptopons.sol'
  line: 131
  has: 'if(!(owner() == msg.sender || ownerOf(_tokenID) == msg.sender)) revert InvalidCall();'
  says: 'burnNFT is called only by the owner or the token''s holder'
  for: [what, evidence-1, notes]
- id: cap-const
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: 'Cryptopons.sol'
  line: 26
  has: 'uint16 public constant MAX_SUPPLY = 3333;'
  says: 'the supply cap is a constant'
  for: [what, notes]
- id: cap-now
  call: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  fn: 'totalSupply()(uint256)'
  is: 3333
  says: 'all 3333 tokens are minted at the block: specialMint is closed for good'
  for: [what, evidence-2, notes]
- id: special-cap
  source: '0x38d59a8070e955d282b48ab0509f25d2a66528a3'
  file: 'Cryptopons.sol'
  line: 110
  has: '|| (totalSupply() + quantity) > MAX_SUPPLY'
  says: 'specialMint reverts unless the supply cap allows it'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: specialMint is shut at the block (isStartWhiteListSale() read; Cryptopons.sol:107); the owner can reopen it with setPausesStates (line 202); recovery against the signer, no 1271 selector."
  claims: "5acabbb96912213a0bc68bd18b860bbd7083df9541f2482a2ddcc2557f0de81c"
- who: "parithosh:01a25aa1-836b, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: specialMint is closed for good (supply 3333 equals constant MAX_SUPPLY 3333); setCustomBaseUri and burnNFT are live at the block, owner-or-holder gated, so real code on the codeless signer breaks them."
  claims: "6b9de660ac6df33d60e9ff8a3e16d864e2964336f87977b857733162e1a0ad5b"
related: []
---

## What happens

Cryptopons's setCustomBaseUri and burnNFT check the stored signer's ECDSA signature and run at the block, called only by its owner or a token holder. Its specialMint is closed for good: all 3333 tokens are minted. A signer with real code breaks both live functions; EIP-7702 delegations still work.

## Evidence

- [setCustomBaseUri and burnNFT](https://etherscan.io/address/0x38d59a8070e955d282b48ab0509f25d2a66528a3#code) recover the signature with ECDSA and accept only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0x38d59a8070e955d282b48ab0509f25d2a66528a3#code) changes the signer; specialMint, also signed, is closed for good at its [supply cap](https://etherscan.io/address/0x38d59a8070e955d282b48ab0509f25d2a66528a3#code) with all 3333 tokens minted.
- The signer at the block is [0x00a5…8baf](https://etherscan.io/address/0x00a5bac26c0be6a598d0e524725c85ad8f188baf), an account without code.

## Reviewer notes

### Mechanism

setCustomBaseUri (Cryptopons.sol, line 121) recovers a signer on lines 123-126 and burnNFT (line 130) on lines 132-135, both tested against the signer it keeps in storage (signer() returns 0x00a5bac26c0be6a598d0e524725c85ad8f188baf); each is gated only by the owner or the token's holder (lines 122 and 131). specialMint (line 101) recovers on line 111 and tests on line 114 against the same signer, but its supply cap (line 110, MAX_SUPPLY 3333, a constant on line 26) is reached: totalSupply() is 3333. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Cryptopons.sol, line 186) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is live: setCustomBaseUri (line 121) and burnNFT (line 130) check the stored signer and run at the block, gated only by owner or token holder (lines 122 and 131); no sale flag or supply cap guards them. specialMint (line 101), also signed, is closed for good: its supply cap (line 110) is reached.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-09: a second reading of the #391 wording finds specialMint closed for good at its cap and two live signed functions, setCustomBaseUri and burnNFT; migration notice and rating stand.
