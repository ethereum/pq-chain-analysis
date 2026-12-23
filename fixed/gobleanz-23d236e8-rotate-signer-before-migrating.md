---
id: gobleanz-23d236e8-rotate-signer-before-migrating
format: 2
title: 'Gobleanz: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'GetzOne is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x23d236e8eff192ebfafa73ff153067240da6c500'
  name: Gobleanz
  code: verified
  code_url: https://etherscan.io/address/0x23d236e8eff192ebfafa73ff153067240da6c500#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a1cb8ae36a0af27e90c9cc48d7f4f2065296f25'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x23d236e8eff192ebfafa73ff153067240da6c500'
  file: contracts/Gobleanz.sol
  line: 110
  has: return signerAddress == hash.toEthSignedMessageHash().recover(signature);
  says: noBotz recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x23d236e8eff192ebfafa73ff153067240da6c500'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x23d236e8eff192ebfafa73ff153067240da6c500'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x23d236e8eff192ebfafa73ff153067240da6c500'
  file: contracts/Gobleanz.sol
  line: 125
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x23d236e8eff192ebfafa73ff153067240da6c500'
  fn: signerAddress()(address)
  is: '0x5a1cb8ae36a0af27e90c9cc48d7f4f2065296f25'
  says: The signer it keeps in storage is 0x5a1cb8ae36a0af27e90c9cc48d7f4f2065296f25 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x5a1cb8ae36a0af27e90c9cc48d7f4f2065296f25'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x23d236e8eff192ebfafa73ff153067240da6c500'
  file: 'Gobleanz.sol'
  line: 78
  has: 'require(isActive, "Sorry Gobleanz: Mint is not active");'
  says: 'getzOne reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x23d236e8eff192ebfafa73ff153067240da6c500'
  fn: 'isActive()(bool)'
  is: false
  says: 'isActive at the block: getzOne is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x23d236e8eff192ebfafa73ff153067240da6c500'
  file: 'Gobleanz.sol'
  lines: [121, 122]
  has: 'function setIsActive(bool _isActive) public onlyOwner { isActive = _isActive;'
  says: 'the owner can turn it on with setIsActive'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x23d236e8eff192ebfafa73ff153067240da6c500'
  fn: 'owner()(address)'
  is: '0x5a1cb8ae36a0af27e90c9cc48d7f4f2065296f25'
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
  note: "tools/verify_card.py, another model, from --prepare: getzOne is shut at the block (isActive() read; Gobleanz.sol:78); the owner can reopen it with setIsActive (line 121); recovery against the signer, no 1271 selector."
  claims: "98e12d90950fa36fad011d26482fb6cb6c83fc216406e31b4bf3e5a9f26cdd13"
related: []
---

## What happens

Gobleanz's getzOne checks the stored signer's ECDSA signature, and at the block getzOne is shut: isActive is off. The owner can turn it on; then a signer that takes real code breaks getzOne. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [noBotz](https://etherscan.io/address/0x23d236e8eff192ebfafa73ff153067240da6c500#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setIsActive](https://etherscan.io/address/0x23d236e8eff192ebfafa73ff153067240da6c500#code) change the signer and reopen getzOne, which is shut at the block.
- The signer at the block is [0x5a1c…6f25](https://etherscan.io/address/0x5a1cb8ae36a0af27e90c9cc48d7f4f2065296f25), an account without code.

## Reviewer notes

### Mechanism

noBotz (contracts/Gobleanz.sol, line 105) recovers a signer on line 110 and tests it on line 110 against the signer it keeps in storage (signerAddress() returns 0x5a1cb8ae36a0af27e90c9cc48d7f4f2065296f25). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/Gobleanz.sol, line 125) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isActive() is false at the block, so getzOne reverts (line 78). The owner, an account without code that has sent transactions, can turn it on with setIsActive (line 121); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
