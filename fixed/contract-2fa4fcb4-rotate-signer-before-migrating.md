---
id: contract-2fa4fcb4-rotate-signer-before-migrating
format: 2
title: Signed trade plans stop if the authorizer's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the authorizer moves its account to real code; the live admin can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  code: bytecode
  code_url: https://etherscan.io/address/0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1#code
  copies: 11
  family: d61c589d84d6939980f57791af3e328c
  upgradeable: 'no'
  admin: '0xbcb60bb0481be537f0d03d2182bb922768e15107'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the authorizer with setAuthorizer, from the admin account, before the authorizer key's account takes
  real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 60015afa1561043e575f51
  says: the signature is recovered by a static call to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 60015afa1561043e575f5173ffffffffffffffffffffffffffffffffffffffff8060025416911603611dc857
  says: the recovered address is compared with slot 2 (the authorizer); a mismatch jumps to a revert
  for:
  - evidence-1
  - justification
  - what
- id: auth-sig-string
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 5b60646040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600e60248201527f415554485f5349474e4154555245
  says: the mismatch target reverts with the reason AUTH_SIGNATURE
  for:
  - evidence-1
- id: operator-gate
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff60015416330361207357600354612015576001600355
  says: the signed function first requires the caller to be the operator in slot 1, then sets a reentrancy flag
  for:
  - what
- id: pause-gate
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 60ff60025460a01c16611d6a57
  says: the signed function reverts when the pause bit in slot 2 is set
  for:
  - notes
- id: set-authorizer
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 5b73ffffffffffffffffffffffffffffffffffffffff8091612317825f541633146125d8565b1690811515806123d9575b1561237b
  says: setAuthorizer requires the caller to be the admin in slot 0 and a nonzero new address before it writes slot
    2
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rescue-native
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 61229661001a9683541633146125d8565b6122a760ff60025460a01c1661263d565b602435905af1
  says: rescueNative lets the admin send ETH out once the contract is paused
  for:
  - whose
- id: admin
  call: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  fn: admin()(address)
  args: []
  is: '0xbcb60bb0481be537f0d03d2182bb922768e15107'
  says: the admin is 0xbcb6...5107
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: admin-nonce
  nonce: '0xbcb60bb0481be537f0d03d2182bb922768e15107'
  min: 1
  says: the admin account has sent transactions, so it is live
  for:
  - action
  - justification
- id: operator
  call: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  fn: operator()(address)
  args: []
  is: '0xbb18537e037cdbfc147d358596ba42cd734ffedb'
  says: the operator is 0xbb18...fedb
  for:
  - what
- id: authorizer
  call: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  fn: authorizer()(address)
  args: []
  is: '0xfc41ed3353ee3cc15c3306dbcd1bd51daf15485f'
  says: the authorizer is 0xfc41...485f
  for:
  - action
  - what
- id: authorizer-code
  code: '0xfc41ed3353ee3cc15c3306dbcd1bd51daf15485f'
  is: empty
  says: the authorizer account has no code today
  for:
  - what
- id: paused
  call: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  fn: paused()(bool)
  args: []
  is: false
  says: the contract is not paused
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  is: 0
  says: the contract holds no ETH
  for:
  - whose
- id: tx-set-authorizer
  tx: '0xda50f7b46463c193819f3f987813ff3733f3e8b35ba1833b9c045d2e07f6cacc'
  to: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  ok: true
  says: the admin's setAuthorizer transaction to this contract succeeded
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - what
- id: selector-gate
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 5b165f52600560205260405f207fffffffff000000000000000000000000000000000000000000000000000000008235165f5260205260ff60405f20541615611b1057
  says: each plan step looks up its target and selector in the slot-5 allow mapping and jumps to 0x1b10 when the
    pair is not allowed
  for:
  - what
- id: selector-revert
  bytecode: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  has: 5b60646040517f08c379a000000000000000000000000000000000000000000000000000000000815260206004820152600860248201527f53454c4543544f52
  says: the code at 0x1b10 reverts with SELECTOR
  for:
  - what
- id: no-selector-allowed
  logs: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  topic: '0x840b667f87738b9da1db624bc140d21f834cc7842dfc078ecadec9f6ec2c62ca'
  from: 26100376
  to: 26102375
  count: 0
  says: no SelectorAllowed log in the 2,000 blocks from deployment, which cover both calls the contract has received
  for:
  - what
- id: no-target-allowed
  logs: '0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1'
  topic: '0xa15b89ddfd4f8f39b42c00d0e35440aa574da8d20d9e1d886e42edf16ce9ad4c'
  from: 26100376
  to: 26102375
  count: 0
  says: no TargetAllowed log in the 2,000 blocks from deployment
  for:
  - what
- id: deploy-tx
  tx: '0x86d4a4ede1a3fcd033380ea9d2badb236f5c725eed0ef3b13975abfa2aad5f50'
  ok: true
  says: the admin's creation transaction (nonce 0) succeeded; its constructor writes only slots 0, 1 and 2
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2fa4fcb4, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: path-closed/what-3: the signed path is dormant, because no target or selector was ever allowed.
    Every plan reverts with SELECTOR until the live admin allows one. The card should state this dormancy; what-1:
    ''runs call plans'' presents as active a contract that has never run a plan; it should say ''would run'' and
    that nothing is allowed today (the card was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified call-plan executor (bytecode): plans (0x50c9989f) run only on an ECDSA signature of the
    authorizer in slot 2 (no code); the live admin can replace it with setAuthorizer. Refuter objected that the
    path is dormant and never ran a plan: corrected by the reader to say each step needs an admin-allowed target
    and selector (SELECTOR revert), none was allowed at setup, and the admin can allow them, with checks added.
    Candidate. PQ-17, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Unverified call-plan executor (bytecode): plans (0x50c9989f) run only on an ECDSA signature of the authorizer in slot 2 (no code); the live admin can replace it with setAuthorizer. Refuter objected..."
  claims: "e16d39bad3077135502533a360bd7a1eaffd506c523d06993ba23dc7e70655b6"
related: []
---

## What happens

It runs call plans the operator submits, signed with ECDSA by a stored authorizer key. If the authorizer's account takes real code, every plan reverts; EIP-7702 delegation works. Dormant: each step needs a target the admin allowed, and none was at setup; the admin can allow them and swap the key.

## Evidence

- The [deployed code](https://etherscan.io/address/0x2fa4fcb4b77b90419f73d107b0e9c6355b3f67b1#code) compares the recovered signer with the stored authorizer and reverts with AUTH_SIGNATURE otherwise.
- The [admin set the authorizer](https://etherscan.io/tx/0xda50f7b46463c193819f3f987813ff3733f3e8b35ba1833b9c045d2e07f6cacc) with setAuthorizer, a function only the admin can call.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode (a decompiler's reading used as a lead). Function 0x50c9989f (10 arguments) first requires CALLER to equal slot 1, the operator (else OPERATOR), sets a reentrancy flag in slot 3, requires a nonzero authorization id not yet used (mapping at slot 8, AUTH_USED), builds an EIP-191 digest over the plan hash, chain id, this address and the id, checks the 65-byte signature's v, and recovers it with a STATICCALL to precompile 0x01 given all remaining gas. It requires the result to equal slot 2's low 160 bits, the authorizer (else AUTH_SIGNATURE), marks the id used, requires the pause bit (slot 2, bit 160) to be clear (else PAUSED) and the deadline not passed (else DEADLINE), then runs calls to allowlisted targets, selectors and recipients with residual and MIN_PROFIT checks. setAuthorizer (0x058a628f) requires CALLER to equal slot 0, the admin, a nonzero address and one different from the operator, then writes slot 2 keeping the pause bit. setPaused (0x16c38b3c) is admin-only and writes the pause bit. rescueNative and rescueToken are admin-only and require the pause bit set. At the block: admin 0xbcb6...5107 (no code, 22 transactions), operator 0xbb18...fedb (no code, 44 transactions), authorizer 0xfc41...485f (no code, no transactions), not paused, no ETH. The admin set this authorizer and unpaused at blocks 26,100,418 and 26,100,419.

### Checks

- Header facts: this address alone, at block 26,438,999; 11 addresses run this code.
- Ruled out: an ERC-1271 or second path for an authorizer with code: neither 0x1626ba7e nor 0x20c13b0b is in the code, and the recovery is the only call to the precompile.
- Ruled out: a failure with nobody migrating: the recovery gets all remaining gas (GAS before STATICCALL), so no gas amount is fixed in the code; the study lists no replay.
- Ruled out: a closed path: the pause bit is clear and the authorizer and operator are set; setPaused, setAuthorizer, setOperator and the allowlist setters are admin-only, and the admin account is live, so the path is open.
- Ruled out: an unused address: the admin configured it at blocks 26,100,418 and 26,100,419 (authorizer set, pause cleared); the study counts 10 more addresses running this code, which were not read here and are cards of their own.
- Ruled out: the old LOW rating: only the authorizer moving its own account to real code breaks it, so this is a migration notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
