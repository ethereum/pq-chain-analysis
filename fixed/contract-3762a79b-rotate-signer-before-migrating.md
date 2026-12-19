---
id: contract-3762a79b-rotate-signer-before-migrating
format: 2
title: Paused LiquidityBank's order signer must be replaced before it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the owner can replace it with one call first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  code: bytecode
  code_url: https://etherscan.io/address/0x3762a79b34dfb6774cfd45dbf5fd9a2780873783#code
  proxy_of: '0xab8a2cfc2e4ca8f44cbd0bce309a361bb4c9aeb5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x166fd12e962290250aebf178f60ff0a250e2159c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new verifying signer with setVerifyingSigner before moving the current signer's account to real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xab8a2cfc2e4ca8f44cbd0bce309a361bb4c9aeb5'
  has: 60015afa
  says: the implementation calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  fn: getVerifyingSigner()(address)
  is: '0x75814d0960258ea854b325049a0018027da162c7'
  says: the verifying signer at the block
  for:
  - what
- id: paused
  call: '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  fn: paused()(bool)
  is: true
  says: the contract is paused
  for:
  - what
- id: owner
  call: '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  fn: owner()(address)
  is: '0x82d04d2b250c3e017fcc2e333ec043b6b9bf7c77'
  says: the owner
  for:
  - action
  - justification
- id: ownerc
  code: '0x82d04d2b250c3e017fcc2e333ec043b6b9bf7c77'
  is: empty
  says: the owner is a plain account
  for:
  - justification
- id: rot
  call: '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  data: '0x05b1737e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x82d04d2b250c3e017fcc2e333ec043b6b9bf7c77'
  is: 0x
  says: the owner can set a new verifying signer
  for:
  - action
  - evidence-1
  - justification
- id: rotx
  call: '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  data: '0x05b1737e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - evidence-1
  - justification
- id: unp
  call: '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  data: '0x3c89edce'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: only the owner can unpause
  for:
  - what
- id: admin
  call: '0x166fd12e962290250aebf178f60ff0a250e2159c'
  fn: owner()(address)
  is: '0xd77dbd0699582ca487f8519d2fecc4c0b41b78f9'
  says: the proxy admin's owner
  for:
  - notes
- id: adminowner
  code: '0xd77dbd0699582ca487f8519d2fecc4c0b41b78f9'
  is: empty
  says: the admin's owner is a plain account
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: signerc
  code: '0x75814d0960258ea854b325049a0018027da162c7'
  is: empty
  says: the verifying signer has no code today
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3762a79b, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Paused LiquidityBank''s order signer must be replaced before it takes real code. LiquidityBank''s
    orders need an ECDSA signature of one stored verifying signer; the contract is paused at the block and its owner
    can unpause it. If that signer''s account takes real code, orders are refused; an EIP-7702 delegation keeps
    working. It holds no ETH. Set a new verifying signer with setVerifyingSigner before moving the current signer''s
    account to real code. INFORMATIONAL PQ-17 (candidate), moved from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

LiquidityBank's orders need an ECDSA signature of one stored verifying signer; the contract is paused at the block and its owner can unpause it. If that signer's account takes real code, orders are refused; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0xab8a2cfc2e4ca8f44cbd0bce309a361bb4c9aeb5#code) calls the ecrecover precompile and has an owner-only setter for the verifying signer.

## Reviewer notes

### Mechanism

The proxy delegates to unverified implementation 0xab8a2cfc; the decompiled reading is a lead. Order functions 0x101916e0 and 0x863d51c9 revert while paused and check an EIP-712 signature with ecrecover against the stored verifying signer (0x7581...62c7, no code). Under EIP-8151 a signer with real code no longer recovers, so orders fail. setVerifyingSigner (0x05b1737e) and unpause are owner-only; the owner 0x82d0...7c77 is a plain account and a simulated setVerifyingSigner from it succeeds. The contract is paused and holds no ETH at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed key: the owner replaces the verifying signer with one call (simulated).
- Ruled out: a path closed for good: the live owner can unpause.
- Ruled out: quantum forgery of the verifying signer key: the separate first-study card on this address.

### Questions

- What a signed order releases and whose funds it moves: the implementation is unverified.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
