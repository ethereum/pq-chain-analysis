---
id: comkings-479dbfbc-rotate-signer-before-migrating
format: 2
title: 'ComKings: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The whitelist sale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  name: ComKings
  code: verified
  code_url: https://etherscan.io/address/0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9#code
  copies: 1
  admin: '0x39ae7fb043606ede0c908ef816f1eac422030754'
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
  source: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  file: ComKings.sol
  line: 1535
  has: address receivedAddress = ECDSA.recover(message, signature);
  says: _validateSignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  file: ComKings.sol
  line: 1536
  has: return (receivedAddress != address(0) && receivedAddress == signerAddress);
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  file: ComKings.sol
  line: 1505
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  fn: signerAddress()(address)
  is: '0x8fc931c5c477917b18551ab989ce89975c6defcb'
  says: The signer it keeps in storage is 0x8fc931c5c477917b18551ab989ce89975c6defcb at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x8fc931c5c477917b18551ab989ce89975c6defcb'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  file: 'ComKings.sol'
  line: 1467
  has: 'require( WLSaleIsActive, "Whitelist sale paused" );'
  says: 'mintCardsWL reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  fn: 'WLSaleIsActive()(bool)'
  is: false
  says: 'WLSaleIsActive at the block: mintCardsWL is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  file: 'ComKings.sol'
  lines: [1485, 1486]
  has: 'function updateWLSaleStatus(bool status) public onlyOwner { WLSaleIsActive = status;'
  says: 'the owner can turn it on with updateWLSaleStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9'
  fn: 'owner()(address)'
  is: '0x39ae7fb043606ede0c908ef816f1eac422030754'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: _validateSignature (ComKings.sol:1535-1536) compares ECDSA.recover with the stored signerAddress and has no 1271 path; the onlyOwner setSignerAddress (1505) rotates it; the signer is an account without code."
  claims: "acbbe2be3a6a625d94e9f30cf2a52e1e456ae25e7ebf221e4a75ce93d9d62f71"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintCardsWL is shut at the block (WLSaleIsActive() read; ComKings.sol:1467); the owner can reopen it with updateWLSaleStatus (line 1485); recovery against the signer, no 1271 selector."
  claims: "fe0ebabbcd871c2107551204f8ca50c6a2196e42e08ede56ab53953ff1169c6c"
related: []
---

## What happens

ComKings's mintCardsWL checks the stored signer's ECDSA signature, and at the block mintCardsWL is shut: the whitelist sale is off. The owner can turn it on; then a signer that takes real code breaks mintCardsWL. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and updateWLSaleStatus](https://etherscan.io/address/0x479dbfbc1eed6d1f9da99742b4b16c7f37ed87f9#code) change the signer and reopen mintCardsWL, which is shut at the block.
- The signer at the block is [0x8fc9…efcb](https://etherscan.io/address/0x8fc931c5c477917b18551ab989ce89975c6defcb), an account without code.

## Reviewer notes

### Mechanism

_validateSignature (ComKings.sol, line 1528) recovers a signer on line 1535 and tests it on line 1536 against the signer it keeps in storage (signerAddress() returns 0x8fc931c5c477917b18551ab989ce89975c6defcb). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (ComKings.sol, line 1505) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: WLSaleIsActive() is false at the block, so mintCardsWL reverts (line 1467). The owner, an account without code that has sent transactions, can turn it on with updateWLSaleStatus (line 1485); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
