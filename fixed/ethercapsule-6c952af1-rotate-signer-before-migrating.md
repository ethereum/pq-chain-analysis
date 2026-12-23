---
id: ethercapsule-6c952af1-rotate-signer-before-migrating
format: 2
title: 'EtherCapsule: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'FreeAllowlistMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c952af158ec8d0fd94908e389c084394d9aebbb'
  name: EtherCapsule
  code: verified
  code_url: https://etherscan.io/address/0x6c952af158ec8d0fd94908e389c084394d9aebbb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x113cdcf0f439b698fd2b56f92b7a3ae07bf6d51e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 82
impact: liveness
action: Replace the signer with setMintSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x6c952af158ec8d0fd94908e389c084394d9aebbb'
  file: src/EtherCapsule.sol
  line: 116
  has: if (signedHash.recover(signature) != mintSigner) revert InvalidSignature();
  says: freeAllowlistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x6c952af158ec8d0fd94908e389c084394d9aebbb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x6c952af158ec8d0fd94908e389c084394d9aebbb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6c952af158ec8d0fd94908e389c084394d9aebbb'
  file: src/EtherCapsule.sol
  line: 252
  has: function setMintSigner
  says: setMintSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x6c952af158ec8d0fd94908e389c084394d9aebbb'
  fn: mintSigner()(address)
  is: '0x930f9ae133148aeb85a37d79d51d694db72b6089'
  says: The signer it keeps in storage is 0x930f9ae133148aeb85a37d79d51d694db72b6089 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x930f9ae133148aeb85a37d79d51d694db72b6089'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0x6c952af158ec8d0fd94908e389c084394d9aebbb'
  file: 'EtherCapsule.sol'
  line: 110
  has: 'if (saleState != SaleStates.ALLOWLIST) revert InvalidSaleState();'
  says: 'freeAllowlistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0x6c952af158ec8d0fd94908e389c084394d9aebbb'
  fn: 'saleState()(uint8)'
  is: 0
  says: 'saleState at the block: freeAllowlistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0x6c952af158ec8d0fd94908e389c084394d9aebbb'
  file: 'EtherCapsule.sol'
  lines: [234, 235]
  has: 'function setSaleState(SaleStates _saleState) external onlyOwner { saleState = _saleState;'
  says: 'the owner can set the state it needs with setSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0x6c952af158ec8d0fd94908e389c084394d9aebbb'
  fn: 'owner()(address)'
  is: '0x113cdcf0f439b698fd2b56f92b7a3ae07bf6d51e'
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
  note: "tools/verify_card.py, another model, from --prepare: freeAllowlistMint is shut at the block (saleState() read; EtherCapsule.sol:110); the owner can reopen it with setSaleState (line 234); recovery against the signer, no 1271 selector."
  claims: "c9f3b0a76cae0c2acadf132710fcc3cea96667c670db734d91169f6b821eed8f"
related: []
---

## What happens

EtherCapsule's freeAllowlistMint checks the stored signer's ECDSA signature and is shut at the block: saleState is not in the state freeAllowlistMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [freeAllowlistMint](https://etherscan.io/address/0x6c952af158ec8d0fd94908e389c084394d9aebbb#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setMintSigner and setSaleState](https://etherscan.io/address/0x6c952af158ec8d0fd94908e389c084394d9aebbb#code) change the signer and reopen freeAllowlistMint, which is shut at the block.
- The signer at the block is [0x930f…6089](https://etherscan.io/address/0x930f9ae133148aeb85a37d79d51d694db72b6089), an account without code.

## Reviewer notes

### Mechanism

freeAllowlistMint (src/EtherCapsule.sol, line 109) recovers a signer on line 116 and tests it on line 116 against the signer it keeps in storage (mintSigner() returns 0x930f9ae133148aeb85a37d79d51d694db72b6089). Neither isValidSignature selector is in the code, so that account is never asked. setMintSigner (src/EtherCapsule.sol, line 252) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 0 at the block, so freeAllowlistMint reverts (line 110). The owner, an account without code that has sent transactions, can set the state it needs with setSaleState (line 234); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#391) states the shut signed path and how it reopens; migration notice and rating stand.
