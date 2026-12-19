---
id: gotterhavnrenaissance-87670285-rotate-signer-before-migrating
format: 2
title: 'GotterhavnRenaissance: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PrivateMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x87670285fd67bff278003eb35b9a7850a8c33623'
  name: GotterhavnRenaissance
  code: verified
  code_url: https://etherscan.io/address/0x87670285fd67bff278003eb35b9a7850a8c33623#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcf8e8b9ebffed3706dffdb71043fd31a80d7d6d2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x87670285fd67bff278003eb35b9a7850a8c33623'
  file: GotterhavnRenaissance.sol
  line: 85
  has: signerAddress == ECDSA.recover(_messageHash, _signature),
  says: isPrivateList recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x87670285fd67bff278003eb35b9a7850a8c33623'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x87670285fd67bff278003eb35b9a7850a8c33623'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x87670285fd67bff278003eb35b9a7850a8c33623'
  file: GotterhavnRenaissance.sol
  line: 66
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xc6105f19e006cc11b5f553e89fa705e9f870a091'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x87670285fd67bff278003eb35b9a7850a8c33623'
  file: 'GotterhavnRenaissance.sol'
  line: 59
  has: 'require(privateSale, "Private sale not open yet");'
  says: 'privateMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x87670285fd67bff278003eb35b9a7850a8c33623'
  fn: 'privateSale()(bool)'
  is: false
  says: 'privateSale at the block: privateMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x87670285fd67bff278003eb35b9a7850a8c33623'
  file: 'GotterhavnRenaissance.sol'
  lines: [34, 35]
  has: 'function toggleSale(bool _private, bool _public) external onlyOwner { privateSale = _private;'
  says: 'the owner can turn it on with toggleSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x87670285fd67bff278003eb35b9a7850a8c33623'
  fn: 'owner()(address)'
  is: '0xcf8e8b9ebffed3706dffdb71043fd31a80d7d6d2'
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
  note: "tools/verify_card.py, another model, from --prepare: privateMint is shut at the block (privateSale() read; GotterhavnRenaissance.sol:59); the owner can reopen it with toggleSale (line 34); recovery against the signer, no 1271 selector."
  claims: "c11991c065a4be45d0794f6298d59800693518b148541772a2eccc4672103eca"
related: []
---

## What happens

GotterhavnRenaissance's privateMint checks the stored signer's ECDSA signature, and at the block privateMint is shut: privateSale is off. The owner can turn it on; then a signer that takes real code breaks privateMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isPrivateList](https://etherscan.io/address/0x87670285fd67bff278003eb35b9a7850a8c33623#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and toggleSale](https://etherscan.io/address/0x87670285fd67bff278003eb35b9a7850a8c33623#code) change the signer and reopen privateMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0xc610…a091](https://etherscan.io/address/0xc6105f19e006cc11b5f553e89fa705e9f870a091), an account without code.

## Reviewer notes

### Mechanism

isPrivateList (GotterhavnRenaissance.sol, line 70) recovers a signer on line 85 and tests it on line 85 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (GotterhavnRenaissance.sol, line 66) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateSale() is false at the block, so privateMint reverts (line 59). The owner, an account without code that has sent transactions, can turn it on with toggleSale (line 34); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
