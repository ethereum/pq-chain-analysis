---
id: yosiocha-a4170e88-rotate-signer-before-migrating
format: 2
title: 'YosiOcha: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4170e88383ca735690175c5b7f7f03886a8c079'
  name: YosiOcha
  code: verified
  code_url: https://etherscan.io/address/0xa4170e88383ca735690175c5b7f7f03886a8c079#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdf9bb8d8969789db4907ead4d5726f5ccac6b990'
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
  source: '0xa4170e88383ca735690175c5b7f7f03886a8c079'
  file: YosiOcha.sol
  line: 1896
  has: return signerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa4170e88383ca735690175c5b7f7f03886a8c079'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa4170e88383ca735690175c5b7f7f03886a8c079'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xa4170e88383ca735690175c5b7f7f03886a8c079'
  file: YosiOcha.sol
  line: 1857
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xa4170e88383ca735690175c5b7f7f03886a8c079'
  file: 'YosiOcha.sol'
  line: 1914
  has: 'require(isPresaleActive, "PRESALE_IS_NOT_ACTIVE");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xa4170e88383ca735690175c5b7f7f03886a8c079'
  fn: 'isPresaleActive()(bool)'
  is: false
  says: 'isPresaleActive at the block: presaleMint is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0xa4170e88383ca735690175c5b7f7f03886a8c079'
  file: 'YosiOcha.sol'
  lines: [1873, 1875]
  has: 'function setPresaleState(bool _saleActiveState) public onlyOwner { require(isPresaleActive != _saleActiveState, "NEW_STATE_IDENTICAL_TO_OLD_STATE"); isPresaleActive = _saleActiveState;'
  says: 'the owner can turn it on with setPresaleState'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xa4170e88383ca735690175c5b7f7f03886a8c079'
  fn: 'owner()(address)'
  is: '0xdf9bb8d8969789db4907ead4d5726f5ccac6b990'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyAddressSigner (YosiOcha.sol:1896) compares the ECDSA recovery only with stored signerAddress, no 1271 selector; owner-only setSignerAddress (1857) rotates it, and the owner is a live account"
  claims: "3489448cff18e31fb042dfb6951a1ece7ff7c90636bcd3769bed616fee52d645"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (isPresaleActive() read; YosiOcha.sol:1914); the owner can reopen it with setPresaleState (line 1873); recovery against the signer, no 1271 selector."
  claims: "d6b4aa0b9c05491f60d82c908ed0789e310dd680e15df8380104179296665bc3"
related: []
---

## What happens

YosiOcha's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: isPresaleActive is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0xa4170e88383ca735690175c5b7f7f03886a8c079#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0xa4170e88383ca735690175c5b7f7f03886a8c079#code) changes the signer; only the owner can call it.
- At the block isPresaleActive is off; the owner can turn it on with [setPresaleState](https://etherscan.io/address/0xa4170e88383ca735690175c5b7f7f03886a8c079#code).

## Reviewer notes

### Mechanism

verifyAddressSigner (YosiOcha.sol, line 1895) recovers a signer on line 1896 and tests it on line 1896 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (YosiOcha.sol, line 1857) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isPresaleActive() is false at the block, so presaleMint reverts (line 1914). The owner, an account without code that has sent transactions, can turn it on with setPresaleState (line 1873); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
