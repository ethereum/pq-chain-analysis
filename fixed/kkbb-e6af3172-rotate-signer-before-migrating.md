---
id: kkbb-e6af3172-rotate-signer-before-migrating
format: 2
title: 'KKBB: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'WhitelistMint is closed at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe6af3172505a65d12879ac91c27f7727aadc6597'
  name: KKBB
  code: verified
  code_url: https://etherscan.io/address/0xe6af3172505a65d12879ac91c27f7727aadc6597#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd58a1b270ab34ba01d851c012093727ef0ce95b1'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe6af3172505a65d12879ac91c27f7727aadc6597'
  file: src/KKBB.sol
  line: 118
  has: msgHash.toEthSignedMessageHash().recover(_signature) ==
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xe6af3172505a65d12879ac91c27f7727aadc6597'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe6af3172505a65d12879ac91c27f7727aadc6597'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe6af3172505a65d12879ac91c27f7727aadc6597'
  file: src/KKBB.sol
  line: 260
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xe6af3172505a65d12879ac91c27f7727aadc6597'
  fn: _signerAddress()(address)
  is: '0xa6a0fe9ecdbb9ef784a4fa0355fd4fa829a79830'
  says: The signer it keeps in storage is 0xa6a0fe9ecdbb9ef784a4fa0355fd4fa829a79830 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0xa6a0fe9ecdbb9ef784a4fa0355fd4fa829a79830'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: shut-condition
  source: '0xe6af3172505a65d12879ac91c27f7727aadc6597'
  file: 'KKBB.sol'
  line: 104
  has: 'require(saleState == Period.WHITELIST, "Sale period not active");'
  says: 'whitelistMint reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xe6af3172505a65d12879ac91c27f7727aadc6597'
  fn: 'saleState()(uint8)'
  is: 2
  says: 'saleState at the block: whitelistMint is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xe6af3172505a65d12879ac91c27f7727aadc6597'
  file: 'KKBB.sol'
  lines: [291, 293]
  has: 'function setSaleState(uint256 _state) external onlyOwner { require(_state < 3, "Incorrect state"); saleState = Period(_state);'
  says: 'the owner can set the state it needs with setSaleState'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xe6af3172505a65d12879ac91c27f7727aadc6597'
  fn: 'owner()(address)'
  is: '0xd58a1b270ab34ba01d851c012093727ef0ce95b1'
  says: 'the owner is an account without code'
  for: [what, evidence-2, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: whitelistMint (src/KKBB.sol:118) checks ECDSA only against stored _signerAddress, which the owner can replace with setSignerAddress (line 260); signer 0xa6a0\u20269830 has no code; no 1271 selector."
  claims: "f5ddbcafeee9b5727f5403f7f2d7a89fd16cc11aa608f602932ac1d6626ba5b6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whitelistMint is shut at the block (saleState() read; KKBB.sol:104); the owner can reopen it with setSaleState (line 291); recovery against the signer, no 1271 selector."
  claims: "ff501f335f76f824991c55f3cb727814af49bf4d497b2295ae965c86d2aaa10e"
related: []
---

## What happens

KKBB's whitelistMint checks the stored signer's ECDSA signature and is shut at the block: saleState is not in the state whitelistMint needs. If the owner reopens it, a signer with real code breaks it; EIP-7702 delegations still work.

## Evidence

- [whitelistMint](https://etherscan.io/address/0xe6af3172505a65d12879ac91c27f7727aadc6597#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setSignerAddress and setSaleState](https://etherscan.io/address/0xe6af3172505a65d12879ac91c27f7727aadc6597#code) change the signer and reopen whitelistMint, which is shut at the block.
- The signer at the block is [0xa6a0…9830](https://etherscan.io/address/0xa6a0fe9ecdbb9ef784a4fa0355fd4fa829a79830), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (src/KKBB.sol, line 98) recovers a signer on line 118 and tests it on line 118 against the signer it keeps in storage (_signerAddress() returns 0xa6a0fe9ecdbb9ef784a4fa0355fd4fa829a79830). Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (src/KKBB.sol, line 260) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: saleState() is 2 at the block, so whitelistMint reverts (line 104). The owner, an account without code that has sent transactions, can set the state it needs with setSaleState (line 291); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading (#586) states the shut signed path and how it reopens; migration notice and rating stand.
