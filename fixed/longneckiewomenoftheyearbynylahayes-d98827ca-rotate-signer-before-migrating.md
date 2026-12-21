---
id: longneckiewomenoftheyearbynylahayes-d98827ca-rotate-signer-before-migrating
format: 2
title: 'This contract: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: All tokens are minted. If the owner raises the token total, a signer with real code breaks signed mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  name: LongNeckieWomenOfTheYearByNylaHayes
  code: verified
  code_url: https://etherscan.io/address/0xd98827cad6c190ecc5bff92cdceae8b167f468c2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x029d9e6d5f1391437b21469a7dbd5527fc016e06'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  file: contracts/LongNeckieWomenOfTheYearByNylaHayes.sol
  line: 155
  has: address recoveredWallet = ECDSA.recover(messageHash, _signature);
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  file: contracts/LongNeckieWomenOfTheYearByNylaHayes.sol
  line: 157
  has: recoveredWallet == signerAddress,
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  file: contracts/LongNeckieWomenOfTheYearByNylaHayes.sol
  line: 126
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  fn: signerAddress()(address)
  is: '0x2b8cb83a6f86acc3ffe5897a02429446c7e2078e'
  says: The signer it keeps in storage is 0x2b8cb83a6f86acc3ffe5897a02429446c7e2078e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x2b8cb83a6f86acc3ffe5897a02429446c7e2078e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  file: '/contracts/LongNeckieWomenOfTheYearByNylaHayes.sol'
  line: 163
  has: 'require(getAvailableTokens() > 0, "No tokens left to be minted");'
  says: 'mint, the signed entry, reverts unless this guard holds'
  for:
  - what
  - justification
  - notes
- id: guard-state
  call: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  fn: 'getAvailableTokens()(uint16)'
  is: 0
  says: 'At the block getAvailableTokens() is 0, so the guard fails'
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  file: '/contracts/LongNeckieWomenOfTheYearByNylaHayes.sol'
  lines:
  - 101
  - 106
  has: 'function setTotalTokens(uint16 _totalTokens)'
  says: 'The owner can raise the token total with setTotalTokens'
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  fn: 'owner()(address)'
  is: '0x029d9e6d5f1391437b21469a7dbd5527fc016e06'
  says: 'The owner is an account without code that can reopen it'
  for:
  - what
  - evidence-2
  - notes
- id: raise-owner
  call: '0xd98827cad6c190ecc5bff92cdceae8b167f468c2'
  data: '0xd31dd6b000000000000000000000000000000000000000000000000000000000000007d0'
  from: '0x029d9e6d5f1391437b21469a7dbd5527fc016e06'
  is: '0x'
  says: 'The owner can still raise the total: the contract is not frozen'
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
  note: "tools/verify_card.py, another model, from --prepare: The signed entry needs a guard ('require(getAvailableTokens() > 0, \"No tokens left to be minted\");') that fails at the block ( fn: 'getAvailableTokens()(uint16)'  is: 0 ); the owner, an account without code, can reopen it ('function setTotalTokens(uint16 _totalTokens)'). Every claim is backed by a check that passed on the node."
  claims: "fd06b1e5ae4dfe60c42d1216b78a1cf5167e07eef3e4072527b2c304dac1dad2"
related: []
---

## What happens

LongNeckieWomenOfTheYearByNylaHayes checks the signer's ECDSA signature for signed mints, but all tokens are minted. The owner can raise the token total; then a signer that takes real code breaks signed mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [mint](https://etherscan.io/address/0xd98827cad6c190ecc5bff92cdceae8b167f468c2#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setTotalTokens](https://etherscan.io/address/0xd98827cad6c190ecc5bff92cdceae8b167f468c2#code) change the signer and raise the token total, which is reached; only the owner can call them.
- The signer at the block is [0x2b8c…078e](https://etherscan.io/address/0x2b8cb83a6f86acc3ffe5897a02429446c7e2078e), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/LongNeckieWomenOfTheYearByNylaHayes.sol, line 142) recovers a signer on line 155 and tests it on line 157 against the signer it keeps in storage (signerAddress() returns 0x2b8cb83a6f86acc3ffe5897a02429446c7e2078e). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/LongNeckieWomenOfTheYearByNylaHayes.sol, line 126) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: getAvailableTokens() is 0, so mint, the signed entry, reverts at line 163. The owner, an account without code that has sent transactions, can raise the token total with setTotalTokens (line 101); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: the sweep's reading states the shut signed path and the owner's way to reopen it; migration notice and rating stand.
