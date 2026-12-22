---
id: nftnato-044ec015-rotate-signer-before-migrating
format: 2
title: 'NFTNato: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The free Platinum sale is off. If the owner turns it on, a signer with real code breaks free Platinum mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x044ec0152b9f253f0e71e567aaf40b37297886a6'
  name: NFTNato
  code: verified
  code_url: https://etherscan.io/address/0x044ec0152b9f253f0e71e567aaf40b37297886a6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb1555ddb19a422ffbd99d066f919b46572cfb3fc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Replace the signer with setFreeSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x044ec0152b9f253f0e71e567aaf40b37297886a6'
  file: contracts/NFTNato.sol
  line: 106
  has: return freeSignerAddress == messageHash.toEthSignedMessageHash().recover(signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x044ec0152b9f253f0e71e567aaf40b37297886a6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x044ec0152b9f253f0e71e567aaf40b37297886a6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x044ec0152b9f253f0e71e567aaf40b37297886a6'
  file: contracts/NFTNato.sol
  line: 92
  has: function setFreeSignerAddress
  says: setFreeSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x1e2646181a24e2eeef56ad7fa29aaa260d35544c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x044ec0152b9f253f0e71e567aaf40b37297886a6'
  file: 'contracts/NFTNato.sol'
  line: 166
  has: 'require(saleIsActivePlatinumFree, "SALE_NOT_ACTIVE");'
  says: 'mintPlatinumFree, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x044ec0152b9f253f0e71e567aaf40b37297886a6'
  fn: 'saleIsActivePlatinumFree()(bool)'
  is: false
  says: 'At the block saleIsActivePlatinumFree() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x044ec0152b9f253f0e71e567aaf40b37297886a6'
  file: 'contracts/NFTNato.sol'
  lines:
  - 82
  - 84
  has: 'function setPlatinumFreeSaleState(bool newState) public onlyOwner {'
  says: 'The owner can turn it on with setPlatinumFreeSaleState'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x044ec0152b9f253f0e71e567aaf40b37297886a6'
  fn: 'owner()(address)'
  is: '0xb1555ddb19a422ffbd99d066f919b46572cfb3fc'
  says: 'The owner is an account without code that can reopen it'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(saleIsActivePlatinumFree, \"SALE_NOT_ACTIVE\");') that fails at the block ( fn: 'saleIsActivePlatinumFree()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setPlatinumFreeSaleState(bool newState) public onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "98cfe5e1b2eb0aacb19137f39af9b7d698b6e338b9b174937d944b36d8c6318e"
related: []
---

## What happens

NFTNato checks the signer's ECDSA signature for free Platinum mints, but the free Platinum sale is off. The owner can turn it on; then a signer that takes real code breaks free Platinum mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verifyAddressSigner](https://etherscan.io/address/0x044ec0152b9f253f0e71e567aaf40b37297886a6#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setFreeSignerAddress and setPlatinumFreeSaleState](https://etherscan.io/address/0x044ec0152b9f253f0e71e567aaf40b37297886a6#code) change the signer and turn the free Platinum sale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x1e26…544c](https://etherscan.io/address/0x1e2646181a24e2eeef56ad7fa29aaa260d35544c), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/NFTNato.sol, line 105) recovers a signer on line 106 and tests it on line 106 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setFreeSignerAddress (contracts/NFTNato.sol, line 92) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleIsActivePlatinumFree() is false, so mintPlatinumFree, the signed entry, reverts at line 166. The owner, an account without code that has sent transactions, can turn it on with setPlatinumFreeSaleState (line 82); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
