---
id: phtoexhibit-e85d7a47-rotate-signer-before-migrating
format: 2
title: 'PhtoExhibit: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Sales are off. If the owner turns a sale on, a signer with real code breaks presale and public mints.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  name: PhtoExhibit
  code: verified
  code_url: https://etherscan.io/address/0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8#code
  copies: 1
  upgradeable: 'no'
  admin: '0xda4adb0fc335a203792d645ceb138a9510eec7b8'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  file: contracts/Exhibit.sol
  line: 142
  has: return (recoverSigner(_message, _sig) == signer);
  says: isValidData recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  file: contracts/Exhibit.sol
  line: 68
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  fn: signer()(address)
  is: '0x57359ab309f8a3f2af4d02a7c5f68a9d210fac24'
  says: The signer it keeps in storage is 0x57359ab309f8a3f2af4d02a7c5f68a9d210fac24 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x57359ab309f8a3f2af4d02a7c5f68a9d210fac24'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-condition
  source: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  file: contracts/Exhibit.sol
  line: 271
  has: 'require(_coll.status == SaleStatus.Public, "Sale is not yet active.");'
  says: mint, a signed entry, reverts unless the current collection's sale is public
  for:
  - what
  - justification
  - notes
- id: guard-condition-presale
  source: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  file: contracts/Exhibit.sol
  line: 252
  has: 'require(_coll.status == SaleStatus.Presale, "Presale is not yet active.");'
  says: preMint, the other signed entry, reverts unless the current collection is in presale
  for:
  - what
  - justification
  - notes
- id: guard-collections
  storage: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  slot: 12
  is: 1
  says: There is one collection, so it is the current one
  for:
  - what
  - evidence-2
  - notes
- id: guard-state
  storage: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  slot: '0xdf6966c971051c3d54ec59162606531493a51404a002842f56009d7e5cf4a8cc'
  is: 0
  says: At the block the current collection's status is 0, Inactive, so both guards fail
  for:
  - what
  - evidence-2
  - notes
- id: guard-state-presale
  call: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  data: '0xc4f2d27f00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: Presale is not yet active.
  says: At the block preMint reverts with this reason before the signature is read
  for:
  - what
  - evidence-2
  - notes
- id: guard-setter
  source: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  file: contracts/Exhibit.sol
  line: 61
  has: 'function setSaleStatus(SaleStatus _val) external onlyOwner {'
  says: The owner can turn the sale on with setSaleStatus
  for:
  - what
  - evidence-2
  - notes
- id: owner
  call: '0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8'
  fn: owner()(address)
  is: '0xda4adb0fc335a203792d645ceb138a9510eec7b8'
  says: The owner can reopen the sale
  for:
  - what
  - evidence-2
  - notes
- id: owner-code
  code: '0xda4adb0fc335a203792d645ceb138a9510eec7b8'
  is: empty
  says: The owner is an account without code
  for:
  - what
  - notes
- id: owner-nonce
  nonce: '0xda4adb0fc335a203792d645ceb138a9510eec7b8'
  min: 1
  says: The owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25c0f-b79c, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: preMint and mint (Exhibit.sol:249-271) need an ecrecover match to signer; the collection status is 0 (Inactive), and the owner EOA can reopen with setSaleStatus (61) and rotate with setSigner"
  claims: "5d9d419db64bac7c54b501b31065cdab67745029fc5c0d62d766e9acab5d4275"
related: []
---

## What happens

PhtoExhibit checks the signer's ECDSA signature for presale and public mints, but sales are off. The owner can turn a sale on; then a signer that takes real code breaks those mints. EIP-7702 delegations still work. setSigner changes the signer.

## Evidence

- [isValidData](https://etherscan.io/address/0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleStatus](https://etherscan.io/address/0xe85d7a471d1dbcd0403cd305c88b3a89aa9654a8#code) change the signer and turn the sale on, which is off; only the owner can call them.
- The signer at the block is [0x5735…ac24](https://etherscan.io/address/0x57359ab309f8a3f2af4d02a7c5f68a9d210fac24), an account without code.

## Reviewer notes

### Mechanism

isValidData (contracts/Exhibit.sol, line 140) recovers a signer on line 142 and tests it on line 142 against the signer it keeps in storage (signer() returns 0x57359ab309f8a3f2af4d02a7c5f68a9d210fac24). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (contracts/Exhibit.sol, line 68) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the one collection's status is 0, Inactive (read from storage), so mint reverts at line 271 and preMint at line 252 of contracts/Exhibit.sol. The owner, an account without code that has sent transactions, can turn a sale on with setSaleStatus (line 61, onlyOwner); the path is not closed for good. It last recovered a signature on record on 2022-04-28, recovering 0x5735…ac24; 11 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: the sweep's reading states the shut signed path and the way to reopen it; migration notice and rating stand.
