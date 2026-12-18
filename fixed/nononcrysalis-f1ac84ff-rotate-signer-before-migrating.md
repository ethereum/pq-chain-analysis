---
id: nononcrysalis-f1ac84ff-rotate-signer-before-migrating
format: 2
title: 'NononCrysalis: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Minting is off at the block for all but the owner. If the owner turns it on, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  name: NononCrysalis
  code: verified
  code_url: https://etherscan.io/address/0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380#code
  copies: 1
  upgradeable: 'no'
  admin: '0x376d6db7fbd580d2e4cfd2a80d2d2550d561e9cd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 38
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  file: src/NononCrysalis.sol
  line: 338
  has: address recovered = ecrecover(ethSignedMessageHash, v, r, s);
  says: _verifySignature recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  file: src/NononCrysalis.sol
  line: 340
  has: if (recovered != signer) {
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  file: src/NononCrysalis.sol
  line: 259
  has: function setSigner
  says: setSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: shut-condition
  source: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  file: 'src/NononCrysalis.sol'
  lines: [87, 89]
  has: 'if (owner() != msg.sender) { require(mintActive, MintNotActive()); }'
  says: 'mint reverts for every caller but the owner unless mintActive is on'
  for: [what, justification, notes]
- id: shut-flag
  storage: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  slot: 20
  is: 30327
  says: 'slot 20 holds partnerChainEid (30327) and, in the next byte, mintActive, which is 0: minting is off'
  for: [what, evidence-3, notes]
- id: shut-flag-2
  call: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  fn: 'partnerChainEid()(uint32)'
  is: 30327
  says: 'partnerChainEid is 30327, so slot 20 is the slot that packs it with mintActive'
  for: [what, notes]
- id: shut-flag-3
  call: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  data: '0xdd1611fa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x914edb0f'
  says: 'a mint call from another address reverts with MintNotActive at the block'
  for: [what, evidence-3, notes]
- id: shut-flag-owner
  call: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  data: '0xdd1611fa00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  from: '0x376d6db7fbd580d2e4cfd2a80d2d2550d561e9cd'
  reverts_with: '0x8baa579f'
  says: 'the same call from the owner passes the gate and stops at the signature check (InvalidSignature)'
  for: [what, notes]
- id: shut-setter
  source: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  file: 'src/NononCrysalis.sol'
  lines: [251, 253]
  has: 'function enableMint() external onlyOwner { mintActive = true; }'
  says: 'the owner can turn minting on with enableMint'
  for: [what, evidence-3, notes]
- id: shut-owner
  call: '0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380'
  fn: 'owner()(address)'
  is: '0x376d6db7fbd580d2e4cfd2a80d2d2550d561e9cd'
  says: 'the owner at the block'
  for: [what, evidence-3, notes]
- id: shut-owner-code
  code: '0x376d6db7fbd580d2e4cfd2a80d2d2550d561e9cd'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: 'the owner is an EIP-7702 account'
  for: [what, notes]
- id: shut-owner-nonce
  nonce: '0x376d6db7fbd580d2e4cfd2a80d2d2550d561e9cd'
  min: 136
  says: 'the owner has sent transactions'
  for: [what, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "fradamt-agent:01a25ac4-782a"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint checks ecrecover == stored signer (src/NononCrysalis.sol:338-340), no 1271; mintActive off at the block, enableMint and setSigner are onlyOwner and the owner is live"
  claims: "7b3096a9d04f483b7b7756ab8f31b3a1a1aaca9e0901cd8f468b36a320855858"
related: []
---

## What happens

NononCrysalis's mint checks the stored signer's ECDSA signature, and at the block mint is shut for everyone but the owner: minting is off. The owner can turn it on; then a signer that takes real code breaks mint. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSigner](https://etherscan.io/address/0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380#code) changes the signer; only the owner can call it.
- At the block minting is off for all but the owner; the owner can turn it on with [enableMint](https://etherscan.io/address/0xf1ac84ff3ce0a8ecd19918c3cc4f0464cce8f380#code).

## Reviewer notes

### Mechanism

_verifySignature (src/NononCrysalis.sol, line 332) recovers a signer on line 338 and tests it on line 340 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSigner (src/NononCrysalis.sol, line 259) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: mintActive (slot 20, the byte after partnerChainEid) is 0 at the block, so mint reverts with MintNotActive for every caller but the owner (line 88); the owner's own call still reaches the signature check. The owner, an EIP-7702 account that has sent transactions, can turn minting on with enableMint (line 251); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
