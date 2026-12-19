---
id: halloweenfroggie-2b55f85a-rotate-signer-before-migrating
format: 2
title: 'HalloweenFroggie: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The presale is off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  name: HalloweenFroggie
  code: verified
  code_url: https://etherscan.io/address/0x2b55f85a8fc39a893dae7cfea60e89353eb53321#code
  copies: 1
  upgradeable: 'no'
  admin: '0x06605df73bb163fa9efa8d3779bcf6fcc7012b5e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  file: contracts/HalloweenFroggie.sol
  line: 209
  has: .recover(signature) == signerAddress;
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  file: contracts/HalloweenFroggie.sol
  line: 94
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x06605df73bb163fa9efa8d3779bcf6fcc7012b5e'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  file: 'HalloweenFroggie.sol'
  line: 130
  has: 'require(presale, "Presale disabled");'
  says: 'presaleMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  fn: 'presale()(bool)'
  is: false
  says: 'presale at the block: presaleMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  file: 'HalloweenFroggie.sol'
  lines: [80, 82]
  has: 'function updateSale(bool _sale, bool _presale, bool _airdrop) external onlyOwner { sale = _sale; presale = _presale;'
  says: 'the owner can turn it on with updateSale'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  fn: 'owner()(address)'
  is: '0x06605df73bb163fa9efa8d3779bcf6fcc7012b5e'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
- id: shut-also-1
  source: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  file: 'HalloweenFroggie.sol'
  line: 161
  has: 'require(airdrop, "Airdrop disabled");'
  says: 'airdropMint, another signed entry, reverts unless this holds'
  for: [what, notes]
- id: shut-also-1-flag
  call: '0x2b55f85a8fc39a893dae7cfea60e89353eb53321'
  fn: 'airdrop()(bool)'
  is: false
  says: 'the switch airdropMint needs is off at the block'
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: presaleMint is shut at the block (presale() read; HalloweenFroggie.sol:130); the owner can reopen it with updateSale (line 80); recovery against the signer, no 1271 selector."
  claims: "d4870872a1758d7e0f615fa828dff5f2b9387183fe5bf0cd91b2ce991e6e01a5"
related: []
---

## What happens

HalloweenFroggie's presaleMint checks the stored signer's ECDSA signature, and at the block presaleMint is shut: the presale is off. The owner can turn it on; then a signer that takes real code breaks presaleMint. The signer can be replaced first. Its other signed function, airdropMint, is shut too.

## Evidence

- [_verifySignature](https://etherscan.io/address/0x2b55f85a8fc39a893dae7cfea60e89353eb53321#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [updateSignerAddress and updateSale](https://etherscan.io/address/0x2b55f85a8fc39a893dae7cfea60e89353eb53321#code) change the signer and reopen presaleMint, which is shut at the block.
- The address recovered in its latest signature check on record is [0x0660…2b5e](https://etherscan.io/address/0x06605df73bb163fa9efa8d3779bcf6fcc7012b5e), an account without code.

## Reviewer notes

### Mechanism

_verifySignature (contracts/HalloweenFroggie.sol, line 206) recovers a signer on line 209 and tests it on line 209 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/HalloweenFroggie.sol, line 94) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: presale() is false at the block, so presaleMint reverts (line 130). The owner, an account without code that has sent transactions, can turn it on with updateSale (line 80); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
