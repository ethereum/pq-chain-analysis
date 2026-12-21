---
id: dogs-9b4c64a7-rotate-signer-before-migrating
format: 2
title: 'DOGS: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleBuy is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b4c64a7e4b76dc83999d9c517db909a6d39648e'
  name: DOGS
  code: verified
  code_url: https://etherscan.io/address/0x9b4c64a7e4b76dc83999d9c517db909a6d39648e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x65693c827baf07fe8583dcacad1b33b4d2be20c3'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9b4c64a7e4b76dc83999d9c517db909a6d39648e'
  file: DOGS.sol
  line: 1670
  has: return _signerAddress == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9b4c64a7e4b76dc83999d9c517db909a6d39648e'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9b4c64a7e4b76dc83999d9c517db909a6d39648e'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9b4c64a7e4b76dc83999d9c517db909a6d39648e'
  file: DOGS.sol
  line: 1753
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x9b4c64a7e4b76dc83999d9c517db909a6d39648e'
  file: 'DOGS.sol'
  line: 1710
  has: 'require(presaleLive, "PRESALE_CLOSED");//DOGS_WALLET_PRESALE_LIMIT'
  says: 'presaleBuy reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x9b4c64a7e4b76dc83999d9c517db909a6d39648e'
  fn: 'presaleLive()(bool)'
  is: false
  says: 'presaleLive at the block: presaleBuy is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x9b4c64a7e4b76dc83999d9c517db909a6d39648e'
  file: 'DOGS.sol'
  lines: [1744, 1745]
  has: 'function togglePresaleStatus() external onlyOwner { presaleLive = !presaleLive;'
  says: 'the owner can turn it on with togglePresaleStatus'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x9b4c64a7e4b76dc83999d9c517db909a6d39648e'
  fn: 'owner()(address)'
  is: '0x65693c827baf07fe8583dcacad1b33b4d2be20c3'
  says: 'the owner is an account without code'
  for: [what, evidence-3, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: DOGS.sol:1670 checks hash.recover against the stored _signerAddress, the code has no 1271 selector, and the owner (live EOA) can replace the signer with setSignerAddress (line 1753)."
  claims: "b1b919f6b49875a93f17545f3bdeca3996dda9499cc4896cef8960481c62dd6e"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleBuy is shut at the block (presaleLive() read; DOGS.sol:1710); the owner can reopen it with togglePresaleStatus (line 1744); recovery against the signer, no 1271 selector."
  claims: "4385052628f8d061357508bcd7011dd953ecd996631ac13f578cfc78a99fe380"
related: []
---

## What happens

DOGS's presaleBuy checks the stored signer's ECDSA signature, and at the block presaleBuy is shut: presaleLive is off. The owner can turn it on; then a signer that takes real code breaks presaleBuy. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x9b4c64a7e4b76dc83999d9c517db909a6d39648e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x9b4c64a7e4b76dc83999d9c517db909a6d39648e#code) changes the signer; only the owner can call it.
- At the block presaleLive is off; the owner can turn it on with [togglePresaleStatus](https://etherscan.io/address/0x9b4c64a7e4b76dc83999d9c517db909a6d39648e#code).

## Reviewer notes

### Mechanism

matchAddresSigner (DOGS.sol, line 1665) recovers a signer on line 1670 and tests it on line 1670 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (DOGS.sol, line 1753) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleLive() is false at the block, so presaleBuy reverts (line 1710). The owner, an account without code that has sent transactions, can turn it on with togglePresaleStatus (line 1744); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
