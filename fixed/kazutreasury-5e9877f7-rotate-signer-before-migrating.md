---
id: kazutreasury-5e9877f7-rotate-signer-before-migrating
format: 2
title: 'KazuTreasury: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'No signer, signature or token is set, so unlock can''t run. If the owner sets them, a real-code signer breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  name: KazuTreasury
  code: verified
  code_url: https://etherscan.io/address/0x5e9877f74a3734ef8cb0cd44e1d710c937188370#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc19bf9bfd4463d3976a209da73e8db4f14f25468'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSource before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  file: KazuTreasury.sol
  line: 470
  has: address receivedAddress = ECDSA.recover(signedMessageHash, message);
  says: validate recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  file: KazuTreasury.sol
  line: 471
  has: return (receivedAddress != address(0) && receivedAddress == source);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  file: KazuTreasury.sol
  line: 449
  has: function setSource
  says: setSource changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: d-token-cond
  source: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  file: KazuTreasury.sol
  line: 461
  has: 'require(IERC20(kazu).balanceOf(sender) >= MIN_THRESHOLD'
  says: unlock reads the caller's balance of the token kazu
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: d-signer-cond
  source: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  file: KazuTreasury.sol
  line: 471
  has: 'return (receivedAddress != address(0) && receivedAddress == source);'
  says: validate needs a nonzero recovery equal to source
  for:
  - what
  - evidence-1
  - notes
- id: d-source
  storage: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  slot: 2
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: source (slot 2) is unset
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: d-message
  storage: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  slot: 3
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: The stored signature (slot 3) is empty
  for:
  - what
  - evidence-3
  - notes
- id: d-kazu
  storage: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  slot: 4
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: kazu (slot 4) is the zero address
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: d-set-kazu
  source: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  file: KazuTreasury.sol
  line: 441
  has: 'function setKazu(address newKazu) external onlyOwner'
  says: The owner can set the token
  for:
  - what
  - evidence-2
  - notes
- id: d-set-source
  source: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  file: KazuTreasury.sol
  line: 449
  has: 'function setSource(address newSource) external onlyOwner'
  says: The owner can set the signer
  for:
  - what
  - evidence-2
  - notes
- id: d-set-message
  source: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  file: KazuTreasury.sol
  line: 453
  has: 'function setMessage(bytes calldata newMessage) external onlyOwner'
  says: The owner can set the signature
  for:
  - what
  - evidence-2
  - notes
- id: d-owner
  call: '0x5e9877f74a3734ef8cb0cd44e1d710c937188370'
  fn: owner()(address)
  is: '0xc19bf9bfd4463d3976a209da73e8db4f14f25468'
  says: The owner
  for:
  - what
  - evidence-3
  - notes
- id: d-owner-code
  code: '0xc19bf9bfd4463d3976a209da73e8db4f14f25468'
  is: empty
  says: The owner's code at the block
  for:
  - evidence-3
  - notes
- id: d-owner-nonce
  nonce: '0xc19bf9bfd4463d3976a209da73e8db4f14f25468'
  min: 66
  says: The owner has sent transactions
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: validate (KazuTreasury.sol:470-471) recovers with ECDSA and requires the stored source; no 1271 selector; owner-only setSource (line 449) and the owner is a live code-less account"
  claims: "c844081efe65bd312605787fd1764387a16b887af6c108e38ad105d8d6d8ecf7"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: unlock's validate (KazuTreasury.sol:470) is the only recovery; source, message and kazu are zero at the block and setSource/setMessage/setKazu are onlyOwner"
  claims: "5b80e124365147e41ad637725a8dc648d1ba6f8ee5f8e58f967a1cc27b5f5f13"
related: []
---

## What happens

KazuTreasury's unlock, its only signed function, is dormant: the signer (source), the stored signature and the token it checks are all unset. The owner can set them; unlock then needs a signature recovering to that signer and fails if it has real code. EIP-7702 delegations still work.

## Evidence

- [unlock](https://etherscan.io/address/0x5e9877f74a3734ef8cb0cd44e1d710c937188370#code) calls the token set by setKazu, then needs the stored signature to recover to the stored signer.
- [setSource, setMessage and setKazu](https://etherscan.io/address/0x5e9877f74a3734ef8cb0cd44e1d710c937188370#code) set the signer, the signature and the token; only the owner can call them.
- The signer, signature and token are unset; the owner is [0xc19b…5468](https://etherscan.io/address/0xc19bf9bfd4463d3976a209da73e8db4f14f25468), an account without code.

## Reviewer notes

### Mechanism

validate (KazuTreasury.sol, line 466) recovers a signer on line 470 and tests it on line 471 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSource (KazuTreasury.sol, line 449) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: unlock (line 461) calls balanceOf on kazu, which is the zero address (slot 4), and validate (line 471) needs a recovery equal to source, which is zero (slot 2); the stored signature (slot 3) is empty. The owner, an account without code that has sent transactions, can set all three (lines 441, 449, 453); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the unset signer, signature and token that keep unlock from running, and the owner's setters that reopen it; migration notice and rating stand.
