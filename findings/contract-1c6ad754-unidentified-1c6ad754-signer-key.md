---
id: contract-1c6ad754-unidentified-1c6ad754-signer-key
format: 2
title: Empty paymaster trusts one ECDSA verifying signer its owner can replace
status: confirmed
severity: LOW
justification: 'LOW: the owner, a plain account, can replace the verifying signer with one call.'
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  code: decompiled
  code_url: code/0xaea237f6da263979a16dda51e50808a2b4de5c3bf9d18a736af6b09534109336.sol
  copies: 1
  admin: '0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Keep the EntryPoint deposit empty or set a keyless signer with setVerifyingSigner; resume only through a
  post-quantum paymaster.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  has: 60015afa
  says: the code calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: signer
  call: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  fn: verifyingSigner()(address)
  is: '0x7e416860b6bbb0db05563116ce3750798c01e825'
  says: the verifying signer at the block
  for:
  - what
- id: owner
  call: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  fn: owner()(address)
  is: '0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85'
  says: the owner
  for:
  - action
  - justification
- id: ownerc
  code: '0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85'
  is: empty
  says: the owner is a plain account
  for:
  - justification
- id: rot
  call: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  data: '0x05b1737e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xbe4c70a00dcc0c0757257740e4e6f3f57d9a7c85'
  is: 0x
  says: the owner can set a new verifying signer
  for:
  - action
  - evidence-1
  - justification
- id: rotx
  call: '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  data: '0x05b1737e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-1
  - justification
- id: dep
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  is: 0
  says: the paymaster's EntryPoint deposit is zero
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1c6ad754810b4385ec3c46b0340e2954350c3e00'
  is: 0
  says: the contract holds no ETH
  for:
  - what
  - whose
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review08 (paymaster bytecode, EntryPoint deposit reads, deployer siblings)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
- study: top-callers-classification
  who: Review18 (LiquidityBank bytecode strings and selectors, proxy and paymaster reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: reported
  rating: LOW
- study: top-callers-classification
  who: Review15 (co-signer bytecode, module immutable, traced user operation)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
- study: top-callers-classification
  who: Review22 (module bytecode, NAME/VERSION, trace, account enumeration and balances; moved from biconomy-ecdsa-validator)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: r-1c6ad754, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: replacing the verifying signer with another ECDSA key leaves the path forgeable (PQ-4:
    rotating does not help); the card should say set the signer to an address with no key or keep the deposit empty,
    and that sponsoring again needs a paymaster verifying a post-quantum scheme (the card was edited after this
    answer)'
- who: reader-1, the reader who settled the row (also its author)
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): a paymaster trusting one ECDSA verifying signer, behind EntryPoint-only
    and an owner-managed tx.origin allow-list; deposit and ETH are zero; the owner (a plain account) can set a keyless
    signer or keep the deposit empty, closing the path by a setting: LOW (candidate). The refuter''s objection (rotating
    to another ECDSA key fixes nothing) was applied to the action by the reader. Re-rated MEDIUM to LOW.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the owner, a plain key, can store another verifying signer and nobody else can; the EntryPoint deposit and the ETH balance are zero, as the card says."
  claims: "fd6873b092eb14a86835acbd1739ca3f817ff5621c4db7383bc1142e77e04b1e"
related: []
---

## What happens

This ERC-4337 paymaster pays gas for user operations that carry an ECDSA signature of its stored verifying signer, 0x7e41…e825, when the EntryPoint calls it from an allowed tx.origin. A quantum attacker who recovers that key could spend its EntryPoint deposit, which is zero at the block.

## Evidence

- [Bytecode](https://etherscan.io/address/0x1c6ad754810b4385ec3c46b0340e2954350c3e00#code) calls the ecrecover precompile and has an owner-only setter for the verifying signer.

## Reviewer notes

### Mechanism

Unverified code; the decompiled reading is a lead. validatePaymasterUserOp (0xf465c77e) requires msg.sender to be EntryPoint 0x5ff137d4, requires tx.origin to be on an owner-managed allow-list (addOrigin 0xfb6dd7ff / removeOrigin 0x3b3858f2), requires a 64-byte+ paymasterAndData, and checks an ECDSA signature against verifyingSigner (slot 1, 0x7e416860b6bbb0db05563116ce3750798c01e825, an EOA, recovered 83,078 times up to block 24.15M). A forger who also passes the origin gate gets user operations' gas paid from the paymaster's EntryPoint deposit, which is 0 at the block. setVerifyingSigner (0x05b1737e) is onlyOwner; the owner is the EOA 0xbe4c70a0…7c85 (nonce 12), and a simulated call from it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed key: the owner can replace the verifying signer (simulated from the owner; a plain address reverts).
- Ruled out: funds at stake today: EntryPoint deposit and ETH balance are both zero.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-31: confirmed by a second reader, outside its finders' sessions (#209).
