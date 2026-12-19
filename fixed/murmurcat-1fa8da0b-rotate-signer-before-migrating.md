---
id: murmurcat-1fa8da0b-rotate-signer-before-migrating
format: 2
title: 'MurMurCat: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The limited sale is off. If the owner turns it on, a signer with real code breaks limited-sale mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1fa8da0b63c639a7b53bae343e5761d56f898bac'
  name: MurMurCat
  code: verified
  code_url: https://etherscan.io/address/0x1fa8da0b63c639a7b53bae343e5761d56f898bac#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4574a002fba39c46097cfd4063b722a28509481c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1fa8da0b63c639a7b53bae343e5761d56f898bac'
  file: contracts/MurMurCats.sol
  line: 192
  has: address recoveredAddr = ECDSA.recover(_hashTypedDataV4(keccak256(abi.encode(
  says: isLimitedSaleEligible recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x1fa8da0b63c639a7b53bae343e5761d56f898bac'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x1fa8da0b63c639a7b53bae343e5761d56f898bac'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x1fa8da0b63c639a7b53bae343e5761d56f898bac'
  file: contracts/MurMurCats.sol
  line: 199
  has: return _signer == recoveredAddr;
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x1fa8da0b63c639a7b53bae343e5761d56f898bac'
  file: contracts/MurMurCats.sol
  line: 366
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x3e7f691772793b62fefd968ead095330f6cfa4cf'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0x1fa8da0b63c639a7b53bae343e5761d56f898bac'
  file: 'contracts/MurMurCats.sol'
  line: 82
  has: 'require(isLimitedSaleActive, "LIMITED_SALE_NOT_ACTIVE");'
  says: 'mintLimitedSaleCAT, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0x1fa8da0b63c639a7b53bae343e5761d56f898bac'
  fn: 'isLimitedSaleActive()(bool)'
  is: false
  says: 'At the block isLimitedSaleActive() is false, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0x1fa8da0b63c639a7b53bae343e5761d56f898bac'
  file: 'contracts/MurMurCats.sol'
  lines:
  - 135
  - 137
  has: 'function setLimitedSaleStatus(bool _isLimitedSaleActive) external onlyOwner {'
  says: 'The owner can turn it on with setLimitedSaleStatus'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0x1fa8da0b63c639a7b53bae343e5761d56f898bac'
  fn: 'owner()(address)'
  is: '0x4574a002fba39c46097cfd4063b722a28509481c'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(isLimitedSaleActive, \"LIMITED_SALE_NOT_ACTIVE\");') that fails at the block ( fn: 'isLimitedSaleActive()(bool)'  is: false ); the owner, an account without code, can reopen it ('function setLimitedSaleStatus(bool _isLimitedSaleActive) external onlyOwner {'). Every claim is backed by a check that passed on the node."
  claims: "a558aecd84cb699e9b4cf6673fe1946a27cdab0de6dbcd333278976d71a8e23b"
related: []
---

## What happens

MurMurCat checks the signer's ECDSA signature for limited-sale mints, but the limited sale is off. The owner can turn it on; then a signer that takes real code breaks limited-sale mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [isLimitedSaleEligible](https://etherscan.io/address/0x1fa8da0b63c639a7b53bae343e5761d56f898bac#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setLimitedSaleStatus](https://etherscan.io/address/0x1fa8da0b63c639a7b53bae343e5761d56f898bac#code) change the signer and turn the limited sale on, which is off; only the owner can call them.
- The address recovered in its latest signature check on record is [0x3e7f…a4cf](https://etherscan.io/address/0x3e7f691772793b62fefd968ead095330f6cfa4cf), an account without code.

## Reviewer notes

### Mechanism

isLimitedSaleEligible (contracts/MurMurCats.sol, line 191) recovers a signer on line 192 and tests it on line 199 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/MurMurCats.sol, line 366) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: isLimitedSaleActive() is false, so mintLimitedSaleCAT, the signed entry, reverts at line 82. The owner, an account without code that has sent transactions, can turn it on with setLimitedSaleStatus (line 135); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
