---
id: bricktopians-9eeeaf68-rotate-signer-before-migrating
format: 2
title: 'Bricktopians: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The presale is off. If the owner turns it on, a signer with real code breaks presale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9eeeaf684e228c2d5c89435e010acc02c41dc86b'
  name: Bricktopians
  code: verified
  code_url: https://etherscan.io/address/0x9eeeaf684e228c2d5c89435e010acc02c41dc86b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x096847228f3b6edb9ad575437a99cb89285f19f6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 425
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x9eeeaf684e228c2d5c89435e010acc02c41dc86b'
  file: contracts/Bricktopians.sol
  line: 132
  has: return _signerAddress == getSignatureAddress(hash, signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x9eeeaf684e228c2d5c89435e010acc02c41dc86b'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x9eeeaf684e228c2d5c89435e010acc02c41dc86b'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x9eeeaf684e228c2d5c89435e010acc02c41dc86b'
  file: contracts/Bricktopians.sol
  line: 84
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x10e322a06d18f437cac66f9ff4cfd8c56890475e'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x9eeeaf684e228c2d5c89435e010acc02c41dc86b'
  file: 'contracts/Bricktopians.sol'
  line: 59
  has: 'require(presaleLive, "presale is not live");'
  says: presaleBuy, the signed entry, reverts unless this guard holds
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x9eeeaf684e228c2d5c89435e010acc02c41dc86b'
  fn: 'presaleLive()(bool)'
  is: false
  says: At the block presaleLive() is false, so the guard fails
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x9eeeaf684e228c2d5c89435e010acc02c41dc86b'
  file: 'contracts/Bricktopians.sol'
  lines:
  - 197
  - 198
  has: 'function presaleOnOff() external onlyOwner {'
  says: The owner can turn it on with presaleOnOff
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x9eeeaf684e228c2d5c89435e010acc02c41dc86b'
  fn: 'owner()(address)'
  is: '0x096847228f3b6edb9ad575437a99cb89285f19f6'
  says: The owner is an account without code that can reopen it
  for:
  - what
  - evidence-2
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-5531, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(presaleLive, \"presale is not live\");') that fails at the block ( fn: 'presaleLive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function presaleOnOff() external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "a210b6e0741dc9df0fd0a30bded5d38db399070483419ff7845af51dcbb80a15"
related: []
---

## What happens

Bricktopians checks the signer's ECDSA signature for presale mints, but the presale is off. The owner can turn it on; then a signer that takes real code breaks presale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x9eeeaf684e228c2d5c89435e010acc02c41dc86b#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and presaleOnOff](https://etherscan.io/address/0x9eeeaf684e228c2d5c89435e010acc02c41dc86b#code) change the signer and turn the presale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x10e3…475e](https://etherscan.io/address/0x10e322a06d18f437cac66f9ff4cfd8c56890475e), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (contracts/Bricktopians.sol, line 127) recovers a signer on line 132 and tests it on line 132 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/Bricktopians.sol, line 84) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presaleLive() is false, so presaleBuy, the signed entry, reverts at line 59. The owner, an account without code that has sent transactions, can turn it on with presaleOnOff (line 197); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
