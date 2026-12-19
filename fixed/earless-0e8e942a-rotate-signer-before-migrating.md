---
id: earless-0e8e942a-rotate-signer-before-migrating
format: 2
title: 'Earless: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The signed mint has reached its cap. The owner can raise it and rotate the signer."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  name: Earless
  code: verified
  code_url: https://etherscan.io/address/0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82#code
  copies: 1
  upgradeable: 'no'
  admin: '0xccfeca4e811254b1630cdeccde5990f0df1d7fc2'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  file: contracts/Earless.sol
  line: 30
  has: return ECDSA.recover(ECDSA.toEthSignedMessageHash(abi.encodePacked(_msgSender())), signature_) == _signer;
  says: isInWhitelist recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  file: contracts/Earless.sol
  line: 78
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard-1
  source: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  file: contracts/Earless.sol
  line: 66
  has: qty + totalSupply() <= maxSupply
  says: 'Verified guard or reopening control: qty + totalSupply() <= maxSupply'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  file: contracts/Earless.sol
  line: 90
  has: function setMaxSupply(uint newSupply) external onlyOwner
  says: 'Verified guard or reopening control: function setMaxSupply(uint newSupply) external onlyOwner'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  file: contracts/Earless.sol
  line: 91
  has: maxSupply = newSupply
  says: 'Verified guard or reopening control: maxSupply = newSupply'
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  fn: totalSupply()(uint256)
  is: 2222
  says: totalSupply at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  fn: maxSupply()(uint256)
  is: 2222
  says: maxSupply at the card block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82'
  fn: owner()(address)
  is: '0xccfeca4e811254b1630cdeccde5990f0df1d7fc2'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: isInWhitelist (Earless.sol:30) compares the ECDSA-recovered address only with the stored _signer; no 1271 selector in code; setSigner (line 78) is onlyOwner, and the owner is a live EOA."
  claims: "99e625f42e9b4d9714ad70c056bc3820170163e7a70e367ee12dbf1d46a1ec6b"
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed mint has reached its cap. The owner can raise it and rotate the signer."
  claims: "c15fc1b27e359e12b657c74d0520d517ccf41e0e377d0d0cc003825c9faf28e5"
related: []
---

## What happens

Earless cannot mint another whitelist token: all 2,222 places are filled. The owner can raise the cap. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- The [whitelist mint](https://etherscan.io/address/0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82#code) checks the cap even while minting is switched on.
- [setSigner](https://etherscan.io/address/0x0e8e942a8f6ab65f69c58e81ae895b52998e6f82#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

isInWhitelist (contracts/Earless.sol, line 29) recovers a signer on line 30 and tests it on line 30 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Earless.sol, line 78) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The mint switch is on but the cap has no room.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
