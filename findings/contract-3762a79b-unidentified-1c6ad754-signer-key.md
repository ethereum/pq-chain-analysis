---
id: contract-3762a79b-unidentified-1c6ad754-signer-key
format: 2
title: Paused LiquidityBank trusts one ECDSA verifying signer its owner can replace
status: candidate
severity: MEDIUM
justification: "Paused, but nobody has shown that this strands no one; a new signer is one more ECDSA key, so the fix is an upgrade."
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  code: decompiled
  code_url: code/0x9c335f456dff1a5c4137a68e3a03a38a8c7596f9a2bfc373001e0d8825242ff4.sol
  proxy_of: '0xab8a2cfc2e4ca8f44cbd0bce309a361bb4c9aeb5'
  copies: 1
  upgradeable: 'yes'
  admin: '0x166fd12e962290250aebf178f60ff0a250e2159c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4
impact: funds-loss
action: Keep LiquidityBank paused until its verifying signer is replaced by a post-quantum check through an upgrade.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0xab8a2cfc2e4ca8f44cbd0bce309a361bb4c9aeb5'
  has: 60015afa
  says: the implementation calls the ecrecover precompile
  for:
  - evidence-1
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
  - action
  - justification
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
  - evidence-1
  - justification
- id: rotx
  call: '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  data: '0x05b1737e000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: anyone else is refused
  for:
  - justification
- id: unp
  call: '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  data: '0x3c89edce'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: only the owner can unpause
  for:
  - justification
- id: admin
  call: '0x166fd12e962290250aebf178f60ff0a250e2159c'
  fn: owner()(address)
  is: '0xd77dbd0699582ca487f8519d2fecc4c0b41b78f9'
  says: the proxy admin's owner
  for:
  - action
- id: adminowner
  code: '0xd77dbd0699582ca487f8519d2fecc4c0b41b78f9'
  is: empty
  says: the admin's owner is a plain account
  for:
  - action
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3762a79b34dfb6774cfd45dbf5fd9a2780873783'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: usdc-out
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3762a79b34dfb6774cfd45dbf5fd9a2780873783"]
  is: 0
  says: "it holds no USDC at the block"
  for: [justification, notes]
- id: usdt-out
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3762a79b34dfb6774cfd45dbf5fd9a2780873783"]
  is: 0
  says: "it holds no USDT at the block"
  for: [justification, notes]
- id: usdc-in
  call: "0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3762a79b34dfb6774cfd45dbf5fd9a2780873783"]
  is: 20000000
  at: 26153952
  says: "while already paused it still held 20 USDC, which was then withdrawn, so the pause does not stop withdrawals"
  for: [justification, notes]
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
- who: RefuterB57c, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 're-rated: Quantum exposure (PQ-4): the order function 0x101916e0 recovers against one stored verifying
    signer after not-processed, reentrancy and not-paused gates; the contract is paused, and the live owner can
    replace the signer with setVerifyingSigner (owner-only, checked) and controls unpause: LOW. Re-rated MEDIUM
    to LOW (candidate: what a signed order releases rests on unverified code). Refuter agreed.'
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Paused, but its question whether that strands someone is open, so it counts as open; a new signer is one more ECDSA key and the fix is an upgrade: MEDIUM."
  claims: "640c835b236d388a3346d9f5c1382344894d4660386496efe2d1dd3e6fda85e1"
related: []
---

## What happens

LiquidityBank's orders are authorised by an ECDSA signature of one stored verifying signer, 0x7581…62c7. A quantum attacker who recovers that key could sign orders. The contract is paused at the block and holds no ETH.

## Evidence

- [Implementation bytecode](https://etherscan.io/address/0xab8a2cfc2e4ca8f44cbd0bce309a361bb4c9aeb5#code) calls the ecrecover precompile and has an owner-only setter for the verifying signer.

## Reviewer notes

### Mechanism

The proxy delegates to unverified implementation 0xab8a2cfc. The decompiled code (a lead) shows the order functions 0x101916e0 and 0x863d51c9 revert while paused and check an EIP-712 signature with ecrecover against the stored verifying signer (getVerifyingSigner returns 0x75814d0960258ea854b325049a0018027da162c7, recovered in 57,715 calls up to block 24.68M). setVerifyingSigner (0x05b1737e) and setPaused/setUnpaused are owner-only (revert 0x118cdaa7 for others). At the block the contract is paused; the owner is the EOA 0x82d04d2b250c3e017fcc2e333ec043b6b9bf7c77, and a simulated setVerifyingSigner from it succeeds. The proxy admin 0x166fd12e is owned by the EOA 0xd77dbd0699582ca487f8519d2fecc4c0b41b78f9.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed key: the owner can replace the verifying signer (simulated from the owner; others revert).
- Ruled out: an open path today: the contract is paused at the block, and only the owner unpauses.

### Questions

- Does the pause strand a user, for example one owed tokens or with an order open? Until that is answered the card is rated as if open: MEDIUM. If nobody is stranded, the pause makes it LOW.
- Which selector performs the recovery and what exactly a signed order releases: the implementation is unverified.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: read under the closed-path ruling (#5908): the pause and its owner are checked, and no USDC or USDT is left inside; whether anybody is owed something is a question, so it stays a candidate.
- 2026-12-28: LOW to MEDIUM (#5908), step 3: rated as if open while its question about the pause is unanswered.
