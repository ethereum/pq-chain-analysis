---
id: fumiesnft-c5a00cdc-rotate-signer-before-migrating
format: 2
title: 'FumiesNFT: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'AllowListMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  name: FumiesNFT
  code: verified
  code_url: https://etherscan.io/address/0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8078f50ebf946fb71fecfc694b4a88ce42a9a7ec'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the signer with setVerifier before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  file: contracts/FumiesNFT.sol
  line: 98
  has: addr2 = ecrecover(keccak256(abi.encodePacked('\x19Ethereum Signed Message:\n20', msg.sender)), v, r, s);
  says: allowListMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  file: contracts/FumiesNFT.sol
  line: 99
  has: require(addr2 == verifier, 'Unauthorised for Allow list');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  file: contracts/FumiesNFT.sol
  line: 54
  has: function setVerifier
  says: setVerifier changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  fn: verifier()(address)
  is: '0x5d17b9c69f458a435a406cd533e72ff58f71d7e1'
  says: The signer it keeps in storage is 0x5d17b9c69f458a435a406cd533e72ff58f71d7e1 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5d17b9c69f458a435a406cd533e72ff58f71d7e1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  file: 'FumiesNFT.sol'
  line: 90
  has: 'require(aLMint, ''Allowlist mint disabled'');'
  says: 'allowListMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  fn: 'aLMint()(bool)'
  is: false
  says: 'aLMint at the block: allowListMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  file: 'FumiesNFT.sol'
  lines: [58, 59]
  has: 'function toggleAL() external onlyOwner { aLMint = !aLMint;'
  says: 'the owner can turn it on with toggleAL'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c'
  fn: 'owner()(address)'
  is: '0x8078f50ebf946fb71fecfc694b4a88ce42a9a7ec'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: allowListMint is shut at the block (aLMint() read; FumiesNFT.sol:90); the owner can reopen it with toggleAL (line 58); recovery against the signer, no 1271 selector."
  claims: "b430c52b35eeb8aa04271251cfb7c5efc67012b60f4dc6fd2a69da18f53254b3"
related: []
---

## What happens

FumiesNFT's allowListMint checks the stored signer's ECDSA signature, and at the block allowListMint is shut: aLMint is off. The owner can turn it on; then a signer that takes real code breaks allowListMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [allowListMint](https://etherscan.io/address/0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setVerifier and toggleAL](https://etherscan.io/address/0xc5a00cdc2e73ebe6ca31e0fa28a06f8286b25d7c#code) change the signer and reopen allowListMint, which is shut at the block.
- The signer at the block is [0x5d17…d7e1](https://etherscan.io/address/0x5d17b9c69f458a435a406cd533e72ff58f71d7e1), an account without code.

## Reviewer notes

### Mechanism

allowListMint (contracts/FumiesNFT.sol, line 84) recovers a signer on line 98 and tests it on line 99 against the signer it keeps in storage (verifier() returns 0x5d17b9c69f458a435a406cd533e72ff58f71d7e1). Neither isValidSignature selector is in the code, so that account is never asked. setVerifier (contracts/FumiesNFT.sol, line 54) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: aLMint() is false at the block, so allowListMint reverts (line 90). The owner, an account without code that has sent transactions, can turn it on with toggleAL (line 58); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
