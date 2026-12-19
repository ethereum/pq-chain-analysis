---
id: kb9metaclub-2ee68dea-rotate-signer-before-migrating
format: 2
title: 'KB9MetaClub: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The signed whitelist sale ended in 2022. A new signed sale breaks for a signer with real code; replace it first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2ee68deafca82cd489fe9a55829f9b28ed345a92'
  name: KB9MetaClub
  code: verified
  code_url: https://etherscan.io/address/0x2ee68deafca82cd489fe9a55829f9b28ed345a92#code
  copies: 1
  upgradeable: 'no'
  admin: '0x73004926215834c1bae73565b5e3e62d773a4327'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with changeDeployer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2ee68deafca82cd489fe9a55829f9b28ed345a92'
  file: contracts/KB9MetaClub.sol
  line: 132
  has: return deployer == _messageHash.toEthSignedMessageHash().recover(_signature);
  says: verifyAddressSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2ee68deafca82cd489fe9a55829f9b28ed345a92'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2ee68deafca82cd489fe9a55829f9b28ed345a92'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2ee68deafca82cd489fe9a55829f9b28ed345a92'
  file: contracts/KB9MetaClub.sol
  line: 126
  has: function changeDeployer
  says: changeDeployer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: d-window
  source: '0x2ee68deafca82cd489fe9a55829f9b28ed345a92'
  file: contracts/KB9MetaClub.sol
  line: 83
  has: 'block.timestamp > _sale.startTime && block.timestamp < _sale.endTime'
  says: saleMint runs only inside the sale's window
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: d-sale0
  call: '0x2ee68deafca82cd489fe9a55829f9b28ed345a92'
  fn: 'sales(uint32)(string,uint256,uint64,uint64,uint64,uint32,bool)'
  args:
  - 0
  is: 
  - Supporters Whitelist
  - '250000000000000000'
  - '1656518403'
  - '1656604503'
  - '1999'
  - '0'
  - true
  says: Sale 0 requires a signature and ends at 1656604503 (2022-06-30)
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: d-sale1
  call: '0x2ee68deafca82cd489fe9a55829f9b28ed345a92'
  fn: 'sales(uint32)(string,uint256,uint64,uint64,uint64,uint32,bool)'
  args:
  - 1
  is: 
  - Supporters Public
  - '250000000000000000'
  - '1656604505'
  - '1659196800'
  - '1999'
  - '5'
  - false
  says: Sale 1 requires no signature
  for:
  - notes
- id: d-setter
  source: '0x2ee68deafca82cd489fe9a55829f9b28ed345a92'
  file: contracts/KB9MetaClub.sol
  lines:
  - 52
  - 63
  has: 'sales[_id] = saleParams(_name, _price, _startTime, _endTime, _supply, _claimable, _requireSignature);'
  says: The owner can configure a sale
  for:
  - what
  - evidence-2
  - notes
- id: d-owner
  call: '0x2ee68deafca82cd489fe9a55829f9b28ed345a92'
  fn: owner()(address)
  is: '0x73004926215834c1bae73565b5e3e62d773a4327'
  says: The owner
  for:
  - what
  - evidence-3
  - notes
- id: d-owner-code
  code: '0x73004926215834c1bae73565b5e3e62d773a4327'
  is: empty
  says: The owner's code at the block
  for:
  - evidence-3
  - notes
- id: d-owner-nonce
  nonce: '0x73004926215834c1bae73565b5e3e62d773a4327'
  min: 13
  says: The owner has sent transactions
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: verifyAddressSigner (KB9MetaClub.sol:132) compares recover() with stored deployer; no 1271 selectors; changeDeployer (line 126) onlyOwner, owner is a live EOA (nonce 13)"
  claims: "6f086f9ffea7e06828635ec8f059977f570d382dae39e6c3242e49648f59e07c"
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: verifyAddressSigner (KB9MetaClub.sol:132) is the only recovery; sale 0 (signed) ended 2022, sale 1 needs none; configureSale and changeDeployer are onlyOwner"
  claims: "1c5a9de830ffa56efa6198e565927c5b4ca8bba4d22cc74935955e08f1554a89"
related: []
---

## What happens

KB9MetaClub's saleMint checks a signature only for a sale that requires one: sale 0, the whitelist, ended in 2022; sale 1 needs none. The owner can configure a new signed sale; it then needs the stored signer's ECDSA signature and fails if that signer takes real code. EIP-7702 delegations work.

## Evidence

- [saleMint](https://etherscan.io/address/0x2ee68deafca82cd489fe9a55829f9b28ed345a92#code) checks an ECDSA signature against the stored signer when the sale requires one, and runs only inside the sale's time window.
- [configureSale and changeDeployer](https://etherscan.io/address/0x2ee68deafca82cd489fe9a55829f9b28ed345a92#code) set a sale and replace the signer; only the owner can call them.
- The whitelist sale ended in June 2022; the owner is [0x7300…4327](https://etherscan.io/address/0x73004926215834c1bae73565b5e3e62d773a4327), an account without code.

## Reviewer notes

### Mechanism

verifyAddressSigner (contracts/KB9MetaClub.sol, line 131) recovers a signer on line 132 and tests it on line 132 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. changeDeployer (contracts/KB9MetaClub.sol, line 126) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleMint (line 83) runs only between a sale's start and end; sale 0 (the only one requiring a signature) ends at 1656604503 (June 2022) and sale 1 needs none. Sale ids above 1 do not fit the per-wallet record. The owner, an account without code that has sent transactions, can set a sale with configureSale (line 52); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the signed whitelist sale that ended in June 2022, and the owner's configureSale that reopens it; migration notice and rating stand.
