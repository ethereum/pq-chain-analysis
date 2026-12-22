---
id: contract-951a1ca3-rotate-signer-before-migrating
format: 2
title: Swap contract's verifier key must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier moves its own account to real code; the owner can set a new one with
  one call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  code: bytecode
  code_url: https://etherscan.io/address/0x951a1ca3ad7ad2e055226783d32c9e8a69188485#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new verifier with setVerifier before moving the current verifier's account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  has: 60015afa
  says: the runtime code calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: verifier
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  fn: verifier()(address)
  is: '0xf1d96dc924eccfef9967a6b90dd6f5cc40ab6663'
  says: the verifier key at the block
  for:
  - what
- id: vcode
  code: '0xf1d96dc924eccfef9967a6b90dd6f5cc40ab6663'
  is: empty
  says: the verifier is an account without code
  for:
  - what
- id: owner
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  fn: owner()(address)
  is: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-eoa
  code: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
  is: empty
  says: 'the owner is an account without code: its ECDSA key is the one that can reopen swaps'
  for:
  - what
- id: swapon
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  fn: swapEnabled()(bool)
  is: 'true'
  says: signed swaps are on at the block
  for:
  - what
- id: setverifier
  selector: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  fn: setVerifier(address)
  says: the code has the verifier setter
  for:
  - action
  - evidence-1
- id: no1271
  bytecode: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the code
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: setver-owner
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x3bf77324ec75c24107077d90275ddaa14efc866f'
  is: 0x
  says: the owner can replace the verifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setver-other
  call: '0x951a1ca3ad7ad2e055226783d32c9e8a69188485'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Ownable: caller is not the owner'
  says: no one else can
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-951a1ca3, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Swap contract''s verifier key must be replaced before it takes real code. This contract swaps
    tokens on parameters its verifier key signs, checked with ecrecover; swaps are on at the block and it holds
    no ETH. If the verifier''s account takes real code, signed swaps stop; an EIP-7702 delegation keeps working.
    The owner, a plain account, can set a new verifier. Set a new verifier with setVerifier before moving the current
    verifier''s account to real code. INFORMATIONAL PQ-17 (candidate), re-rated from the old unrated entry. Refuter
    agreed.'
related: []
---

## What happens

This contract swaps tokens on parameters its verifier key signs, checked with ecrecover; swaps are on at the block and it holds no ETH. If the verifier's account takes real code, signed swaps stop; an EIP-7702 delegation keeps working. The owner, a plain account, can set a new verifier.

## Evidence

- [Bytecode](https://etherscan.io/address/0x951a1ca3ad7ad2e055226783d32c9e8a69188485#code) calls the ecrecover precompile, has no ERC-1271 selector and an owner-only setVerifier.

## Reviewer notes

### Mechanism

Unverified code; the decompiled reading is a lead. The swap function checks an ECDSA signature against the stored verifier with the ecrecover precompile; there is no ERC-1271 path. setVerifier is owner-only: a simulated call from the owner (a plain account) succeeds and from another address reverts. Under EIP-8151 a verifier with real code no longer recovers, so signed swaps fail until the owner sets another verifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed key: the owner can replace the verifier (simulated).
- Ruled out: quantum forgery of the verifier key: the first-study card on this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
