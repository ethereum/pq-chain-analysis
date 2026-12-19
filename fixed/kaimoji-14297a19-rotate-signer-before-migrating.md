---
id: kaimoji-14297a19-rotate-signer-before-migrating
format: 2
title: 'Kaimoji: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'PrivateMint is switched off at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14297a19f72095420d4968ed621cdc5ae6f34d87'
  name: Kaimoji
  code: verified
  code_url: https://etherscan.io/address/0x14297a19f72095420d4968ed621cdc5ae6f34d87#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9cb280454a00c6b3d3b4f071edc61947a2c40df0'
value:
  usd: 650
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x14297a19f72095420d4968ed621cdc5ae6f34d87'
  file: Kaimoji.sol
  line: 2094
  has: return privateSigner == hash.recover(signature);
  says: matchAddresSigner recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x14297a19f72095420d4968ed621cdc5ae6f34d87'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x14297a19f72095420d4968ed621cdc5ae6f34d87'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x14297a19f72095420d4968ed621cdc5ae6f34d87'
  file: Kaimoji.sol
  line: 2214
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x14297a19f72095420d4968ed621cdc5ae6f34d87'
  fn: privateSigner()(address)
  is: '0x4651b58e2259437e6d1c51a064b351ea2ebfbc7c'
  says: The signer it keeps in storage is 0x4651b58e2259437e6d1c51a064b351ea2ebfbc7c at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x4651b58e2259437e6d1c51a064b351ea2ebfbc7c'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x14297a19f72095420d4968ed621cdc5ae6f34d87'
  file: 'Kaimoji.sol'
  line: 2125
  has: 'require(privateLive, "MINT_CLOSED");'
  says: 'privateMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x14297a19f72095420d4968ed621cdc5ae6f34d87'
  fn: 'privateLive()(bool)'
  is: false
  says: 'privateLive at the block: privateMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x14297a19f72095420d4968ed621cdc5ae6f34d87'
  file: 'Kaimoji.sol'
  lines: [2182, 2183]
  has: 'function togglePrivateStatus() external onlyOwner { privateLive = !privateLive;'
  says: 'the owner can turn it on with togglePrivateStatus'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x14297a19f72095420d4968ed621cdc5ae6f34d87'
  fn: 'owner()(address)'
  is: '0x9cb280454a00c6b3d3b4f071edc61947a2c40df0'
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
  note: "tools/verify_card.py, another model, from --prepare: privateMint is shut at the block (privateLive() read; Kaimoji.sol:2125); the owner can reopen it with togglePrivateStatus (line 2182); recovery against the signer, no 1271 selector."
  claims: "c1e9636cae57b9ebda0110aa9f5e3f56703523f00b25dcc1d91a240f2f6fa05a"
related: []
---

## What happens

Kaimoji's privateMint checks the stored signer's ECDSA signature, and at the block privateMint is shut: privateLive is off. The owner can turn it on; then a signer that takes real code breaks privateMint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [matchAddresSigner](https://etherscan.io/address/0x14297a19f72095420d4968ed621cdc5ae6f34d87#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner and togglePrivateStatus](https://etherscan.io/address/0x14297a19f72095420d4968ed621cdc5ae6f34d87#code) change the signer and reopen privateMint, which is shut at the block.
- The signer at the block is [0x4651…bc7c](https://etherscan.io/address/0x4651b58e2259437e6d1c51a064b351ea2ebfbc7c), an account without code.

## Reviewer notes

### Mechanism

matchAddresSigner (Kaimoji.sol, line 2083) recovers a signer on line 2094 and tests it on line 2094 against the signer it keeps in storage (privateSigner() returns 0x4651b58e2259437e6d1c51a064b351ea2ebfbc7c). Neither isValidSignature selector is in the code, so that account is never asked. setSigner (Kaimoji.sol, line 2214) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: privateLive() is false at the block, so privateMint reverts (line 2125). The owner, an account without code that has sent transactions, can turn it on with togglePrivateStatus (line 2182); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#392) states the shut signed path and how it reopens; migration notice and rating stand.
