---
id: contract-39b271dc-fixed-signer
format: 2
title: Signed trades stop if the fixed signer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer key's account moves to real code; the key is fixed in the code and cannot
  be replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  code: bytecode
  code_url: https://etherscan.io/address/0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xafe3917e40b7eb4dca79b4bc6d0645e82203a56c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Keep the signer's account free of real code (an EIP-7702 delegation still works), or deploy again with a
  new signer first.
evidence_level: bytecode
checks:
- id: rec
  bytecode: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  has: 6040830152606082015282805260015afa
  says: the code calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  has: 6001600160a01b037f000000000000000000000000302c486f2375a2695529e396a39372af579dafae8116911603611ef657
  says: the recovered address is compared with the constant signer 0x302c486f, and a mismatch reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  data: '0x188d4d79'
  is: '0x000000000000000000000000302c486f2375a2695529e396a39372af579dafae'
  says: the contract reports the fixed signer address
  for:
  - justification
  - what
- id: signer-code
  code: '0x302c486f2375a2695529e396a39372af579dafae'
  is: empty
  says: the signer is a plain account today
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-39b271dc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first: the signer keeps its account free of code
    (or uses only an EIP-7702 delegation), or the team redeploys with a new signer (the card was edited after this
    answer)'
- who: reader-20, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified escrow: one ecrecover with all remaining gas, compared with a signer fixed in the
    code (0x302c486f, plain, never sent), no ERC-1271 path, not bricked, 0 ETH. Re-rated from MEDIUM to INFORMATIONAL
    PQ-17. The refuter''s objection is corrected: the action now says to keep the signer free of real code or redeploy
    with a new signer; the reader also dropped ''over a typed message'', which no check showed. Stays a candidate
    (bytecode only).'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks rec, cmp and signer show an ecrecover compared with the immutable signer 0x302c486f, with a revert on mismatch; signer-code shows a plain account; eth shows 0 held"
  claims: "b78bae4ca573ec13eef3d62746cf49bf3a4691b2408dea9a4c84a250ba157fbe"
related: []
---

## What happens

This unverified escrow contract recovers an ECDSA signature and requires it to come from one signer address fixed in its code. If that signer's account takes real code, signed calls revert; an EIP-7702 delegation keeps working. It holds nothing at the block.

## Evidence

- The [bytecode](https://etherscan.io/address/0x39b271dc4a3ab6c00f6fe6ed7246c3f2fb4a8bd6#code) compares the recovered address with the constant signer and reverts on a mismatch.

## Reviewer notes

### Mechanism

The runtime code builds an EIP-712 digest (0x1901 prefix with the domain separator, offset 7792), recovers it with the ecrecover precompile forwarding all gas (offset 8738-8741, OpenZeppelin tryRecover shape), then masks the result and compares it with the immutable 0x302c486f2375a2695529e396a39372af579dafae (offset 7883); unequal values jump to a revert with selector 0x7d27b9b9. The getter 0x188d4d79 returns the same constant. The signer is an immutable baked into the runtime code: no storage slot holds it and the contract has no proxy or upgrade path, so nobody can replace it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery passes GAS to the precompile (5a fa), so no PQ-14 issue.
- Ruled out: a proxy or upgrade path: no DELEGATECALL, EIP-1967 slots empty; the signer is a runtime constant.
- Ruled out: the signer already having code: it is an empty account with nonce 0 at the block (presumed live).

### Questions

- Who sends the signed call: the signer's own holder, who could vouch, or someone else, who couldn't? The code is unverified. Its shape is an escrow, so it may also hold others' money when in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate: who sends the signed call, and so who loses when it is refused, isn't established (the census on #6011).
