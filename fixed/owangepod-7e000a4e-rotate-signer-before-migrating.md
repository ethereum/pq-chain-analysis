---
id: owangepod-7e000a4e-rotate-signer-before-migrating
format: 2
title: 'OwangePod: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e000a4e2e840ca8ebd2a19738a67069bc04febe'
  name: OwangePod
  code: verified
  code_url: https://etherscan.io/address/0x7e000a4e2e840ca8ebd2a19738a67069bc04febe#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3675eed7fdad3e510efd6b4ddd8e127511fdd377'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x7e000a4e2e840ca8ebd2a19738a67069bc04febe'
  file: src/OwangePod.sol
  line: 171
  has: return hash.toEthSignedMessageHash().recover(signature) == signer;
  says: verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7e000a4e2e840ca8ebd2a19738a67069bc04febe'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7e000a4e2e840ca8ebd2a19738a67069bc04febe'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x7e000a4e2e840ca8ebd2a19738a67069bc04febe'
  file: src/OwangePod.sol
  line: 137
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x7e000a4e2e840ca8ebd2a19738a67069bc04febe'
  fn: signer()(address)
  is: '0x22bb7f78c51dc8283950ecd516e6da4e1f34ef9e'
  says: The signer it keeps in storage is 0x22bb7f78c51dc8283950ecd516e6da4e1f34ef9e at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x22bb7f78c51dc8283950ecd516e6da4e1f34ef9e'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x7e000a4e2e840ca8ebd2a19738a67069bc04febe'
  file: 'OwangePod.sol'
  line: 84
  has: 'require(saleStatus == SaleStatus.WHITELIST, "Sale is not active");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x7e000a4e2e840ca8ebd2a19738a67069bc04febe'
  fn: 'saleStatus()(uint8)'
  is: 0
  says: 'saleStatus at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x7e000a4e2e840ca8ebd2a19738a67069bc04febe'
  file: 'OwangePod.sol'
  lines: [128, 129]
  has: 'function setSaleStatus(SaleStatus _saleStatus) external onlyOwner { saleStatus = _saleStatus;'
  says: 'the owner can set the state it needs with setSaleStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x7e000a4e2e840ca8ebd2a19738a67069bc04febe'
  fn: 'owner()(address)'
  is: '0x3675eed7fdad3e510efd6b4ddd8e127511fdd377'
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
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (saleStatus() read; OwangePod.sol:84); the owner can reopen it with setSaleStatus (line 128); recovery against the signer, no 1271 selector."
  claims: "ee68b7737578ba51f506e9d5eb647374f3732d00e3e429c82dd5e18f96863f4d"
related: []
---

## What happens

OwangePod's whitelistMint checks the stored signer's ECDSA signature and is shut at the block: saleStatus is not in the state whitelistMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [verifySignature](https://etherscan.io/address/0x7e000a4e2e840ca8ebd2a19738a67069bc04febe#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and setSaleStatus](https://etherscan.io/address/0x7e000a4e2e840ca8ebd2a19738a67069bc04febe#code) change the signer and reopen whitelistMint, which is shut at the block.
- The signer at the block is [0x22bb…ef9e](https://etherscan.io/address/0x22bb7f78c51dc8283950ecd516e6da4e1f34ef9e), an account without code.

## Reviewer notes

### Mechanism

verifySignature (src/OwangePod.sol, line 170) recovers a signer on line 171 and tests it on line 171 against the signer it keeps in storage (signer() returns 0x22bb7f78c51dc8283950ecd516e6da4e1f34ef9e). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/OwangePod.sol, line 137) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleStatus() is 0 at the block, so whitelistMint reverts (line 84). The owner, an account without code that has sent transactions, can set the state it needs with setSaleStatus (line 128); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#394) states the shut signed path and how it reopens; migration notice and rating stand.
