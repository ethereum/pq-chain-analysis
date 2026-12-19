---
id: partyhorsespregame-1a7768f2-rotate-signer-before-migrating
format: 2
title: 'PartyHorsesPregame: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PrivateMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a7768f279666c808f3bbbc44955bd87560189b0'
  name: PartyHorsesPregame
  code: verified
  code_url: https://etherscan.io/address/0x1a7768f279666c808f3bbbc44955bd87560189b0#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5cd6a3715e675995904125664d9eb2b38c4e25bd'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 18
impact: liveness
action: Replace the signer with setSigningAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1a7768f279666c808f3bbbc44955bd87560189b0'
  file: contracts/PartyHorsesPregame.sol
  line: 82
  has: return hash.toEthSignedMessageHash().recover(signature) == signingAddress;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1a7768f279666c808f3bbbc44955bd87560189b0'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1a7768f279666c808f3bbbc44955bd87560189b0'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x1a7768f279666c808f3bbbc44955bd87560189b0'
  file: contracts/PartyHorsesPregame.sol
  line: 85
  has: function setSigningAddress
  says: setSigningAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x1a7768f279666c808f3bbbc44955bd87560189b0'
  fn: signingAddress()(address)
  is: '0xd3c49110f1eb223a6f918b57226d28ed1e1be35a'
  says: The signer it keeps in storage is 0xd3c49110f1eb223a6f918b57226d28ed1e1be35a at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xd3c49110f1eb223a6f918b57226d28ed1e1be35a'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x1a7768f279666c808f3bbbc44955bd87560189b0'
  file: 'PartyHorsesPregame.sol'
  line: 55
  has: 'require(privateSaleActive, "Private sale not currently active");'
  says: 'privateMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x1a7768f279666c808f3bbbc44955bd87560189b0'
  fn: 'privateSaleActive()(bool)'
  is: false
  says: 'privateSaleActive at the block: privateMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x1a7768f279666c808f3bbbc44955bd87560189b0'
  file: 'PartyHorsesPregame.sol'
  lines: [29, 30]
  has: 'function togglePrivateSaleActive() external onlyOwner { privateSaleActive = !privateSaleActive;'
  says: 'the owner can turn it on with togglePrivateSaleActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x1a7768f279666c808f3bbbc44955bd87560189b0'
  fn: 'owner()(address)'
  is: '0x5cd6a3715e675995904125664d9eb2b38c4e25bd'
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
  note: "tools/verify_card.py, another model, from --prepare: privateMint is shut at the block (privateSaleActive() read; PartyHorsesPregame.sol:55); the owner can reopen it with togglePrivateSaleActive (line 29); recovery against the signer, no 1271 selector."
  claims: "d7869f6ac59f87074786059e1eef66ea87d0a56c395825811d7a1a5ee5410a83"
related: []
---

## What happens

PartyHorsesPregame's privateMint checks the stored signer's ECDSA signature, and at the block privateMint is shut: privateSaleActive is off. The owner can turn it on; then a signer that takes real code breaks privateMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifySignature](https://etherscan.io/address/0x1a7768f279666c808f3bbbc44955bd87560189b0#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigningAddress and togglePrivateSaleActive](https://etherscan.io/address/0x1a7768f279666c808f3bbbc44955bd87560189b0#code) change the signer and reopen privateMint, which is shut at the block.
- The signer at the block is [0xd3c4…e35a](https://etherscan.io/address/0xd3c49110f1eb223a6f918b57226d28ed1e1be35a), an account without code.

## Reviewer notes

### Mechanism

verifySignature (contracts/PartyHorsesPregame.sol, line 81) recovers a signer on line 82 and tests it on line 82 against the signer it keeps in storage (signingAddress() returns 0xd3c49110f1eb223a6f918b57226d28ed1e1be35a). Neither isValidSignature selector is in the code, so that account is never asked. setSigningAddress (contracts/PartyHorsesPregame.sol, line 85) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateSaleActive() is false at the block, so privateMint reverts (line 55). The owner, an account without code that has sent transactions, can turn it on with togglePrivateSaleActive (line 29); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
