---
id: appbeasts-70ecce04-rotate-signer-before-migrating
format: 2
title: 'APPBEASTS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  name: APPBEASTS
  code: verified
  code_url: https://etherscan.io/address/0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02#code
  copies: 1
  upgradeable: 'no'
  admin: '0x932f8571e23108abbab34953774ab2f91ef49ea4'
value:
  usd: 57
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setInternalSigner if a token burn reopens presale minting and the current signer plans to move to real code.
evidence_level: source
checks:
- id: recover
  source: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  file: contracts/APPBEASTS.sol
  line: 201
  has: return _internalSignerAddress == hash.recover(signature);
  says: isInternalSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  file: contracts/APPBEASTS.sol
  line: 204
  has: function setInternalSigner
  says: setInternalSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x932f8571e23108abbab34953774ab2f91ef49ea4'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: mint-id
  source: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  file: contracts/APPBEASTS.sol
  lines: [81, 83]
  has: 'uint256 tokenId = totalSupply() + 1;'
  says: The presale tries to mint the current supply plus one as the token ID.
  for: [what, evidence-3, notes]
- id: live-supply
  call: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  fn: totalSupply()(uint256)
  is: 7
  says: The presale picks token 8.
  for: [what, evidence-3, notes]
- id: next-id-occupied
  call: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  fn: tokenExists(uint256)(bool)
  args: [8]
  is: true
  says: Token 8 already exists, so a positive presale mint reverts.
  for: [what, evidence-3, notes]
- id: id-four-empty
  call: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  fn: tokenExists(uint256)(bool)
  args: [4]
  is: false
  says: Token 4 is free. Burning four of the seven existing tokens makes it the next mint ID.
  for: [what, evidence-3, action, notes]
- id: owner-holdings
  call: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  fn: balanceOf(address)(uint256)
  args: ['0x932f8571e23108abbab34953774ab2f91ef49ea4']
  is: 7
  says: The owner's address holds all seven tokens.
  for: [what, evidence-3, action, notes]
- id: owner
  call: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  fn: owner()(address)
  is: '0x932f8571e23108abbab34953774ab2f91ef49ea4'
  says: The token holder is also the contract owner.
  for: [what, action, notes]
- id: holder-burn
  source: '0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02'
  file: contracts/APPBEASTS.sol
  lines: [97, 102]
  has: _isApprovedOrOwner(_msgSender(), tokenId)
  says: A holder may burn its tokens.
  for: [what, evidence-3, action, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The next derived ID is occupied; the owner holds all seven live tokens and can burn enough to make unused ID 4 next."
  claims: "6c575a41a1c36e09c08d3e1549d5593df320bbde56e3bbce0051ddc2c08e80ba"
related: []
---

## What happens

APPBEASTS presale minting stalls because its next token ID already exists. The owner holds enough tokens to burn and reopen minting. A reopened presale still needs the stored signer's ECDSA signature, which fails if the signer moves to real code.

## Evidence

- [isInternalSigner](https://etherscan.io/address/0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setInternalSigner](https://etherscan.io/address/0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02#code) changes the signer; only the owner can call it.
- [Presale mint](https://etherscan.io/address/0x70ecce04ec9268a1b9866488e45cd6fa3aa7dc02#code) derives token ID 8 from a supply of seven, but token 8 already exists.

## Reviewer notes

### Mechanism

isInternalSigner (contracts/APPBEASTS.sol, line 196) recovers a signer on line 201 and tests it on line 201 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setInternalSigner (contracts/APPBEASTS.sol, line 204) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Presale is on, with caps of 3,100 total and two per buyer. Minting derives the next ID from live supply plus one. With seven live tokens and ID 8 occupied, every positive quantity reverts on the first token. The live owner holds all seven and can burn four to make the unused ID 4 next.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: signer-guard sweep checked the occupied ID and the holder burn that can reopen minting.
