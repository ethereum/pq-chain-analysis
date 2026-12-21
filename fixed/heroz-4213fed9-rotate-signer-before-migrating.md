---
id: heroz-4213fed9-rotate-signer-before-migrating
format: 2
title: 'HEROZ: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PresaleBuy is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  name: HEROZ
  code: verified
  code_url: https://etherscan.io/address/0x4213fed91421c969f15690fbf8ffdc75b5af758c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8173c53598ed874edb97bb8b81c860d1a8fd702b'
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
  source: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  file: contracts/HEROZ.sol
  line: 135
  has: return _signerAddress == getSignatureAddress(hash, signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  file: contracts/HEROZ.sol
  line: 87
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  file: 'HEROZ.sol'
  line: 62
  has: 'require(presaleLive, "presale is not live");'
  says: 'presaleBuy reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  fn: 'presaleLive()(bool)'
  is: false
  says: 'presaleLive at the block: presaleBuy is shut'
  for: [what, evidence-3, notes]
- id: shut-setter
  source: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  file: 'HEROZ.sol'
  lines: [206, 207]
  has: 'function presaleOnOff() external onlyOwner { presaleLive = !presaleLive;'
  says: 'the owner can turn it on with presaleOnOff'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0x4213fed91421c969f15690fbf8ffdc75b5af758c'
  fn: 'owner()(address)'
  is: '0x8173c53598ed874edb97bb8b81c860d1a8fd702b'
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: matchAddresSigner (HEROZ.sol:135) checks the ECDSA result against stored _signerAddress, neither 1271 selector is in the code, and live owner can rotate via setSignerAddress (line 87)."
  claims: "dea7656f799c919f0b8e80f0063d564d5f02a4a0ee0b3609b3113d18870a6c28"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleBuy is shut at the block (presaleLive() read; HEROZ.sol:62); the owner can reopen it with presaleOnOff (line 206); recovery against the signer, no 1271 selector."
  claims: "bda363c8143c3c6861af24dafad988953e240e9889d9715672e75b9a50bc8dc6"
related: []
---

## What happens

HEROZ's presaleBuy checks the stored signer's ECDSA signature, and at the block presaleBuy is shut: presaleLive is off. The owner can turn it on; then a signer that takes real code breaks presaleBuy. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x4213fed91421c969f15690fbf8ffdc75b5af758c#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress](https://etherscan.io/address/0x4213fed91421c969f15690fbf8ffdc75b5af758c#code) changes the signer; only the owner can call it.
- At the block presaleLive is off; the owner can turn it on with [presaleOnOff](https://etherscan.io/address/0x4213fed91421c969f15690fbf8ffdc75b5af758c#code).

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/HEROZ.sol, line 130) recovers a signer on line 135 and tests it on line 135 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/HEROZ.sol, line 87) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleLive() is false at the block, so presaleBuy reverts (line 62). The owner, an account without code that has sent transactions, can turn it on with presaleOnOff (line 206); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
