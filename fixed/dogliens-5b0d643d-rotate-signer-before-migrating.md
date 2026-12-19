---
id: dogliens-5b0d643d-rotate-signer-before-migrating
format: 2
title: 'DOGLIENS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'MintWhitelist is off, paused and out of supply at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  name: DOGLIENS
  code: verified
  code_url: https://etherscan.io/address/0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea#code
  copies: 1
  upgradeable: 'no'
  admin: '0x00ffb2153e8f2475328898fdf9df0ee9d3cd92f4'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 24
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  file: DOGLIENS.sol
  line: 1270
  has: return (recoverSigner(message, sig) == signerAddress);
  says: isValidData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  file: DOGLIENS.sol
  line: 1339
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  fn: signerAddress()(address)
  is: '0x87abbcd352f36d88c3763ff53bf96063f432f6c5'
  says: The signer it keeps in storage is 0x87abbcd352f36d88c3763ff53bf96063f432f6c5 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x87abbcd352f36d88c3763ff53bf96063f432f6c5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  file: 'DOGLIENS.sol'
  line: 1242
  has: 'require(whitelistMintEnabled, "Whitelist mint is not active yet!");'
  says: 'mintWhitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  fn: 'whitelistMintEnabled()(bool)'
  is: false
  says: 'whitelistMintEnabled at the block: mintWhitelist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  file: 'DOGLIENS.sol'
  lines: [1389, 1390]
  has: 'function setWLMintState(bool _state) public onlyOwner { whitelistMintEnabled = _state;'
  says: 'the owner can turn it on with setWLMintState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  fn: 'owner()(address)'
  is: '0x00ffb2153e8f2475328898fdf9df0ee9d3cd92f4'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: pause-condition
  source: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  file: 'DOGLIENS.sol'
  line: 1213
  has: 'require(!paused, "The contract is paused!");'
  says: 'every non-owner mint reverts unless the contract is unpaused'
  for: [what, justification, notes]
- id: pause-flag
  call: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  fn: 'paused()(bool)'
  is: true
  says: 'paused at the block: mintWhitelist is shut'
  for: [what, evidence-2, notes]
- id: pause-setter
  source: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  file: 'DOGLIENS.sol'
  lines: [1349, 1350]
  has: 'function setPaused(bool _state) public onlyOwner { paused = _state;'
  says: 'the owner can unpause it with setPaused'
  for: [what, evidence-2, notes]
- id: supply-condition
  source: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  file: 'DOGLIENS.sol'
  line: 1219
  has: 'require(totalSupply() + _mintAmount <= maxSupply, "Mint amount exceeds max supply!");'
  says: 'every mint reverts unless the supply cap allows it'
  for: [what, justification, notes]
- id: supply-cap
  call: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  fn: 'maxSupply()(uint256)'
  is: 2000
  says: 'the supply cap is 2000'
  for: [what, evidence-2, notes]
- id: supply-now
  call: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  fn: 'totalSupply()(uint256)'
  is: 2000
  says: 'the cap is reached at the block: mintWhitelist is shut'
  for: [what, evidence-2, notes]
- id: supply-setter
  source: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  file: 'DOGLIENS.sol'
  lines: [1359, 1360]
  has: 'function setMaxSupply(uint256 _MaxSupply) public onlyOwner { maxSupply = _MaxSupply;'
  says: 'the owner can raise the cap with setMaxSupply'
  for: [what, evidence-2, notes]
- id: supply-default
  source: '0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea'
  file: 'DOGLIENS.sol'
  line: 1182
  has: 'uint256 public maxSupply = 600;'
  says: 'the cap was 600 at deployment'
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist is shut at the block (whitelistMintEnabled() read; DOGLIENS.sol:1242); the owner can reopen it with setWLMintState (line 1389); recovery against the signer, no 1271 selector."
  claims: "aed94359534269a66ee76ce7976ea40cec127ab9ae8a8d3548647efbcdcbb0b6"
- who: "parithosh:01a25aa1-836b, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist is shut three ways (sale off, paused, supply 2000 of 2000); setWLMintState, setPaused and setMaxSupply are onlyOwner and the owner holds no code; setSigner replaces the signer."
  claims: "0a433fc2648c0d0225ffb1bbe7191aac233efd9a11d11c8b895614370ec7fafd"
related: []
---

## What happens

DOGLIENS's mintWhitelist checks the stored signer's ECDSA signature and is shut at the block three ways: the sale is off, it is paused and the supply is full. The owner can turn the sale on, unpause and raise the cap; a signer with real code breaks mintWhitelist. EIP-7702 delegations still work.

## Evidence

- [isValidData](https://etherscan.io/address/0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner, setWLMintState, setPaused and setMaxSupply](https://etherscan.io/address/0x5b0d643def5fa4b07c37dc5e5c9faacc0e1422ea#code) change the signer and clear the three shuts.
- The signer at the block is [0x87ab…f6c5](https://etherscan.io/address/0x87abbcd352f36d88c3763ff53bf96063f432f6c5), an account without code.

## Reviewer notes

### Mechanism

isValidData (DOGLIENS.sol, line 1268) recovers a signer on line 1270 and tests it on line 1270 against the signer it keeps in storage (signerAddress() returns 0x87abbcd352f36d88c3763ff53bf96063f432f6c5). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (DOGLIENS.sol, line 1339) writes it. mintWhitelist (line 1241) runs under the mintCompliance modifier, which for a non-owner requires an unpaused contract (line 1213) and for everyone a supply cap (line 1219); the cap is 2000 at the block and reached, and the owner has used setMaxSupply before (the cap was 600 at deployment). Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: whitelistMintEnabled() is false, paused() is true and totalSupply() equals maxSupply() (2000) at the block, so mintWhitelist reverts (lines 1242, 1213 and 1219). The owner, an account without code that has sent transactions, can turn it on with setWLMintState (line 1389), setPaused (line 1349) and setMaxSupply (line 1359); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
- 2026-12-09: a second reading of the #391 wording adds the pause flag and the reached supply cap, both settable; migration notice and rating stand.
