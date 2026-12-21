---
id: grails-only-fa1d36c2-rotate-signer-before-migrating
format: 2
title: 'GRAILS_ONLY: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The collection is sold out at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  name: GRAILS_ONLY
  code: verified
  code_url: https://etherscan.io/address/0xfa1d36c234306c6eb273c3cd30a159ba899982b9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6f3a8fad651464d4e6cd18fc82892fd37cedeb57'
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
  source: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  file: GRAILS_ONLY.sol
  line: 1945
  has: return (recoverSigner(message, sig) == signerAddress);
  says: isValidData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  file: GRAILS_ONLY.sol
  line: 1981
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  fn: signerAddress()(address)
  is: '0x25ad96efe1e48a15cf95d1f1b1fde6cc7a940ce5'
  says: The signer it keeps in storage is 0x25ad96efe1e48a15cf95d1f1b1fde6cc7a940ce5 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x25ad96efe1e48a15cf95d1f1b1fde6cc7a940ce5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  file: 'GRAILS_ONLY.sol'
  line: 1922
  has: 'require(totalSupply() + 1 <= maxSupply, "Max supply exceeded!");'
  says: 'mintWhitelist reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  fn: 'maxSupply()(uint256)'
  is: 666
  says: 'maxSupply at the block: mintWhitelist is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  file: 'GRAILS_ONLY.sol'
  lines: [1986, 1987]
  has: 'function setMaxSupply(uint256 _MaxSupply) public onlyOwner { maxSupply = _MaxSupply;'
  says: 'the owner can raise the supply with setMaxSupply'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  fn: 'owner()(address)'
  is: '0x6f3a8fad651464d4e6cd18fc82892fd37cedeb57'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-supply
  call: '0xfa1d36c234306c6eb273c3cd30a159ba899982b9'
  fn: 'totalSupply()(uint256)'
  is: 666
  says: '666 tokens are minted'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isValidData (GRAILS_ONLY.sol:1945) checks ecrecover against stored signerAddress only, no 1271; owner-only setSigner (1981) replaces it; signer 0x25ad\u20260ce5 has no code."
  claims: "cf2176dade673754b73f36d8ce0a3faaf082bef497c7647d1fd1487988df69ab"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintWhitelist is shut at the block (maxSupply() read; GRAILS_ONLY.sol:1922); the owner can reopen it with setMaxSupply (line 1986); recovery against the signer, no 1271 selector."
  claims: "2b974f1a4d077f34c02ee32d85af936685d7bff610e174a689ca1f8a588087eb"
related: []
---

## What happens

GRAILS_ONLY's mintWhitelist checks the stored signer's ECDSA signature, and at the block mintWhitelist is shut: all 666 tokens are minted. The owner can raise the supply; then a signer that takes real code breaks mintWhitelist. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isValidData](https://etherscan.io/address/0xfa1d36c234306c6eb273c3cd30a159ba899982b9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setMaxSupply](https://etherscan.io/address/0xfa1d36c234306c6eb273c3cd30a159ba899982b9#code) change the signer and reopen mintWhitelist, which is shut at the block.
- The signer at the block is [0x25ad…0ce5](https://etherscan.io/address/0x25ad96efe1e48a15cf95d1f1b1fde6cc7a940ce5), an account without code.

## Reviewer notes

### Mechanism

isValidData (GRAILS_ONLY.sol, line 1943) recovers a signer on line 1945 and tests it on line 1945 against the signer it keeps in storage (signerAddress() returns 0x25ad96efe1e48a15cf95d1f1b1fde6cc7a940ce5). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (GRAILS_ONLY.sol, line 1981) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: totalSupply() equals maxSupply(), 666, so mintWhitelist reverts at line 1922. The owner, an account without code that has sent transactions, can raise the cap with setMaxSupply (line 1986); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#588) states the shut signed path and how it reopens; migration notice and rating stand.
