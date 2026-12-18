---
id: digitz-92b3282d-rotate-signer-before-migrating
format: 2
title: 'Digitz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleBuy is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x92b3282dd1bfe571323cc1324177d0def2d4c218'
  name: Digitz
  code: verified
  code_url: https://etherscan.io/address/0x92b3282dd1bfe571323cc1324177d0def2d4c218#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5799f96991dedecd1200ddfbe5197f64725a24c7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x92b3282dd1bfe571323cc1324177d0def2d4c218'
  file: Digitz.sol
  line: 1696
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x92b3282dd1bfe571323cc1324177d0def2d4c218'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x92b3282dd1bfe571323cc1324177d0def2d4c218'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x92b3282dd1bfe571323cc1324177d0def2d4c218'
  file: Digitz.sol
  line: 1761
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x956231b802d9494296acde7b3ce3890c8b0438b8'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x92b3282dd1bfe571323cc1324177d0def2d4c218'
  file: 'Digitz.sol'
  line: 1726
  has: 'require(!saleLive && presaleLive, "PRESALE_CLOSED");'
  says: 'presaleBuy reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x92b3282dd1bfe571323cc1324177d0def2d4c218'
  fn: 'presaleLive()(bool)'
  is: false
  says: 'presaleLive at the block: presaleBuy is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x92b3282dd1bfe571323cc1324177d0def2d4c218'
  file: 'Digitz.sol'
  lines: [1753, 1754]
  has: 'function togglePresaleStatus() external onlyOwner { presaleLive = !presaleLive;'
  says: 'the owner can turn it on with togglePresaleStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x92b3282dd1bfe571323cc1324177d0def2d4c218'
  fn: 'owner()(address)'
  is: '0x5799f96991dedecd1200ddfbe5197f64725a24c7'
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
  note: "tools/verify_card.py, another model, from --prepare: presaleBuy is shut at the block (presaleLive() read; Digitz.sol:1726); the owner can reopen it with togglePresaleStatus (line 1753); recovery against the signer, no 1271 selector."
  claims: "2c7be2e2248493b4179ba7511a81b7381a2fc58677e88bb4c46aff8eb6fecba8"
related: []
---

## What happens

Digitz's presaleBuy checks the stored signer's ECDSA signature, and at the block presaleBuy is shut: presaleLive is off. The owner can turn it on; then a signer that takes real code breaks presaleBuy. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x92b3282dd1bfe571323cc1324177d0def2d4c218#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and togglePresaleStatus](https://etherscan.io/address/0x92b3282dd1bfe571323cc1324177d0def2d4c218#code) change the signer and reopen presaleBuy, which is shut at the block.
- The address recovered in its latest signature check on record is [0x9562…38b8](https://etherscan.io/address/0x956231b802d9494296acde7b3ce3890c8b0438b8), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (Digitz.sol, line 1691) recovers a signer on line 1696 and tests it on line 1696 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (Digitz.sol, line 1761) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleLive() is false at the block, so presaleBuy reverts (line 1726). The owner, an account without code that has sent transactions, can turn it on with togglePresaleStatus (line 1753); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
