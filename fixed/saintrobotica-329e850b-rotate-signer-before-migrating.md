---
id: saintrobotica-329e850b-rotate-signer-before-migrating
format: 2
title: 'SaintRobotica: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale window has closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x329e850bf9be06b6e2452e98449a8af74d9e74dc'
  name: SaintRobotica
  code: verified
  code_url: https://etherscan.io/address/0x329e850bf9be06b6e2452e98449a8af74d9e74dc#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
value:
  usd: 43
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x329e850bf9be06b6e2452e98449a8af74d9e74dc'
  file: SaintRobotica.sol
  line: 2138
  has: recoverAddress(msg.sender, signature) == _signerAddress,
  says: presaleMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x329e850bf9be06b6e2452e98449a8af74d9e74dc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x329e850bf9be06b6e2452e98449a8af74d9e74dc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x329e850bf9be06b6e2452e98449a8af74d9e74dc'
  file: SaintRobotica.sol
  line: 2250
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x105727dc52481abc7316eb29711f9bcf1f18f7c6'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x329e850bf9be06b6e2452e98449a8af74d9e74dc'
  file: 'SaintRobotica.sol'
  line: 2136
  has: 'require(isPresaleActive(), "The presale is not active.");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x329e850bf9be06b6e2452e98449a8af74d9e74dc'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: 'isPresaleActive at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x329e850bf9be06b6e2452e98449a8af74d9e74dc'
  file: 'SaintRobotica.sol'
  lines: [2211, 2225]
  has: 'function setSaleDates('
  says: 'the owner can set new dates with setSaleDates'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x329e850bf9be06b6e2452e98449a8af74d9e74dc'
  fn: 'owner()(address)'
  is: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (isPresaleActive() read; SaintRobotica.sol:2136); the owner can reopen it with setSaleDates (line 2211); recovery against the signer, no 1271 selector."
  claims: "119202a81931a9bd88a2c574cff44d3e08ffca39a9211a466e4980722fc51a33"
related: []
---

## What happens

SaintRobotica's presaleMint checks the stored signer's ECDSA signature and is shut at the block: the presale window closed when the sale started. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [presaleMint](https://etherscan.io/address/0x329e850bf9be06b6e2452e98449a8af74d9e74dc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setSaleDates](https://etherscan.io/address/0x329e850bf9be06b6e2452e98449a8af74d9e74dc#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x1057…f7c6](https://etherscan.io/address/0x105727dc52481abc7316eb29711f9bcf1f18f7c6), an account without code.

## Reviewer notes

### Mechanism

presaleMint (SaintRobotica.sol, line 2132) recovers a signer on line 2138 and tests it on line 2138 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (SaintRobotica.sol, line 2250) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false, since saleStartTimestamp() has passed, so presaleMint reverts at line 2136. The owner, an account without code that has sent transactions, can set new dates with setSaleDates (line 2211); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
