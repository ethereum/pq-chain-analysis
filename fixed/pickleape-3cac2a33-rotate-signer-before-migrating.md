---
id: pickleape-3cac2a33-rotate-signer-before-migrating
format: 2
title: 'PickleApe: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Mint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cac2a33195030a2dbe60d55b495f426aa408ebe'
  name: PickleApe
  code: verified
  code_url: https://etherscan.io/address/0x3cac2a33195030a2dbe60d55b495f426aa408ebe#code
  copies: 2
  family: 6cfa53d24da768386271987508d461f1
  upgradeable: 'no'
  admin: '0x5a0fc981ea5e022380fc436dada2f73c42ad4602'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3cac2a33195030a2dbe60d55b495f426aa408ebe'
  file: contracts/PickleApe.sol
  line: 106
  has: if (ECDSA.recover(ethSignedMessageHash, signature) != signerAddress) {
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3cac2a33195030a2dbe60d55b495f426aa408ebe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3cac2a33195030a2dbe60d55b495f426aa408ebe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3cac2a33195030a2dbe60d55b495f426aa408ebe'
  file: contracts/PickleApe.sol
  line: 175
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3cac2a33195030a2dbe60d55b495f426aa408ebe'
  fn: signerAddress()(address)
  is: '0xf80833c2d48c907d7f0208b8389a335f86ab9a31'
  says: The signer it keeps in storage is 0xf80833c2d48c907d7f0208b8389a335f86ab9a31 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xf80833c2d48c907d7f0208b8389a335f86ab9a31'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x3cac2a33195030a2dbe60d55b495f426aa408ebe'
  file: 'PickleApe.sol'
  line: 92
  has: 'if (currentPhase != Phase.MINT) revert InvalidPhase();'
  says: 'mint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x3cac2a33195030a2dbe60d55b495f426aa408ebe'
  fn: 'currentPhase()(uint8)'
  is: 3
  says: 'currentPhase at the block: mint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x3cac2a33195030a2dbe60d55b495f426aa408ebe'
  file: 'PickleApe.sol'
  lines: [165, 167]
  has: 'function setPhase(Phase newPhase) external onlyOwner { Phase oldPhase = currentPhase; currentPhase = newPhase;'
  says: 'the owner can set the state it needs with setPhase'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x3cac2a33195030a2dbe60d55b495f426aa408ebe'
  fn: 'owner()(address)'
  is: '0x5a0fc981ea5e022380fc436dada2f73c42ad4602'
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
  note: "tools/verify_card.py, another model, from --prepare: mint is shut at the block (currentPhase() read; PickleApe.sol:92); the owner can reopen it with setPhase (line 165); recovery against the signer, no 1271 selector."
  claims: "822f96d3aebd690d79c908258374e130b3b1a3bd7b7682cf2932591eb57518b4"
related: []
---

## What happens

PickleApe's mint checks the stored signer's ECDSA signature, and at the block mint is shut: currentPhase is not in the state mint needs. The owner can set the state it needs; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0x3cac2a33195030a2dbe60d55b495f426aa408ebe#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setPhase](https://etherscan.io/address/0x3cac2a33195030a2dbe60d55b495f426aa408ebe#code) change the signer and reopen mint, which is shut at the block.
- The signer at the block is [0xf808…9a31](https://etherscan.io/address/0xf80833c2d48c907d7f0208b8389a335f86ab9a31), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/PickleApe.sol, line 90) recovers a signer on line 106 and tests it on line 106 against the signer it keeps in storage (signerAddress() returns 0xf80833c2d48c907d7f0208b8389a335f86ab9a31). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/PickleApe.sol, line 175) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: currentPhase() is 3 at the block, so mint reverts (line 92). The owner, an account without code that has sent transactions, can set the state it needs with setPhase (line 165); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
