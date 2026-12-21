---
id: ondo-acd49d87-rotate-signer-before-migrating
format: 2
title: 'Ondo: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The contract is paused at the block. If the owner reopens it, a signer with real code breaks it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  name: Ondo
  code: verified
  code_url: https://etherscan.io/address/0xacd49d87c25d5393e2776f0570f9d06a3320decc#code
  copies: 1
  upgradeable: 'no'
  admin: '0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d'
value:
  usd: 2
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Replace the signer with setCoinListAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  file: src/ondo/Ondo.sol
  line: 165
  has: require(ECDSA.recover(digest, sig) == coinList, Unauthorized());
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  file: src/ondo/Ondo.sol
  line: 139
  has: function setCoinListAddress
  says: setCoinListAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  fn: coinList()(address)
  is: '0x07dda92f3e581073c17bd310880c2e36bb7f5372'
  says: The signer it keeps in storage is 0x07dda92f3e581073c17bd310880c2e36bb7f5372 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0x07dda92f3e581073c17bd310880c2e36bb7f5372'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signed-tx
  tx: '0x951dc063fbd85fc00d678aa092bb5955722f16fbd03a170559fb7f9b77a09531'
  ok: true
  says: a transaction in which this contract recovered a signature
  for:
  - evidence-3
- id: shut-condition
  source: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  file: 'lib/shared/operable/Operable.sol'
  line: 46
  has: 'require((paused & level) == 0, IsPaused(level));'
  says: 'swap (active(SWAP_LEVEL), SWAP_LEVEL = 2) reverts unless this condition holds'
  for: [what, justification, notes]
- id: shut-not-stopped
  call: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  fn: 'stopped()(bool)'
  is: false
  says: 'not stopped at the block: the permanent stop (Operable.sol line 44) has not been used, so unpausing reopens swap'
  for: [what, justification, notes]
- id: shut-flag
  call: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  fn: 'paused()(uint32)'
  is: 2
  says: 'paused holds the swap level at the block: swap is shut'
  for: [what, evidence-2, notes]
- id: shut-setter
  source: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  file: 'src/swap/Soms.sol'
  lines: [116, 120]
  has: 'function pause(uint32 level) public override onlyOwner returns (bool) {'
  says: 'the owner can unpause it with pause(0)'
  for: [what, evidence-2, notes]
- id: shut-owner
  call: '0xacd49d87c25d5393e2776f0570f9d06a3320decc'
  fn: 'owner()(address)'
  is: '0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d'
  says: 'the owner is a Safe'
  for: [what, evidence-2, notes]
- id: shut-owner-threshold
  call: '0x78c7ab5b34d779d1fee5928963ac426eb5a17b1d'
  fn: 'getThreshold()(uint256)'
  is: 2
  says: 'the owner is a Safe with a threshold of 2'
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
  note: "tools/verify_card.py, another model, from --prepare: verify (src/ondo/Ondo.sol:165) checks coinList 0x07dd\u20265372 (no code), owner setter setCoinListAddress at :139; paused is 2, stopped false, and the owner Safe's pause(0) (Soms.sol:116) reopens swap"
  claims: "f63c5caf7982351fd4b3ba3166090745c82115b2fbb640d4387c98a56216b5c0"
related: []
---

## What happens

Ondo's swap checks the stored signer's ECDSA signature in verify, and at the block swap is shut: the contract is paused. The owner, a Safe, can unpause it; then a signer that takes real code breaks swap. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [verify](https://etherscan.io/address/0xacd49d87c25d5393e2776f0570f9d06a3320decc#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage; the code never asks that account.
- [setCoinListAddress and pause](https://etherscan.io/address/0xacd49d87c25d5393e2776f0570f9d06a3320decc#code) change the signer and unpause swap, which is paused at the block; only the owner can call them.
- The signer at the block is [0x07dd…5372](https://etherscan.io/address/0x07dda92f3e581073c17bd310880c2e36bb7f5372), an account without code.

## Reviewer notes

### Mechanism

verify (src/ondo/Ondo.sol, line 149) recovers a signer on line 165 and tests it on line 165 against the signer it keeps in storage (coinList() returns 0x07dda92f3e581073c17bd310880c2e36bb7f5372). Neither isValidSignature selector is in the code, so that account is never asked. setCoinListAddress (src/ondo/Ondo.sol, line 139) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: paused() is 2, the swap level, at the block, so swap reverts (Operable.sol line 46, through active(SWAP_LEVEL) on swap); stopped() is false, so the permanent stop on line 44 has not been used. The owner, a Safe with a threshold of 2, can unpause it with pause(0) (Soms.sol line 116); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: second reading (#510) states the shut signed path and how it reopens; migration notice and rating stand.
