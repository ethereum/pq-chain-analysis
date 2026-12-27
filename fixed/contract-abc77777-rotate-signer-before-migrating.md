---
id: contract-abc77777-rotate-signer-before-migrating
format: 2
title: Paymaster signer must rotate its key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the signer moves to real code; the owner can then install a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xabc7777777641b746429c25961fe99ea48797cbe'
  code: bytecode
  code_url: https://etherscan.io/address/0xabc7777777641b746429c25961fe99ea48797cbe#code
  proxy_of: '0x55c2b0764a6410287dc0c306f54bf3fa4898285b'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9df059547a7e7d7f4b17ffc49915def79e641817'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setPendingVerifyingSigner and rotateVerifyingSigner before that signer's account
  moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xabc7777777641b746429c25961fe99ea48797cbe'
  fn: verifyingSigner()(address)
  is: '0xcE0917C0362E3c46Ae044C9Bd0e013141831a08f'
  says: the paymaster's stored verifying signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-code
  code: '0xce0917c0362e3c46ae044c9bd0e013141831a08f'
  is: empty
  says: the signer is an account with no code
  for:
  - evidence-1
- id: signer-nonce
  nonce: '0xce0917c0362e3c46ae044c9bd0e013141831a08f'
  is: 0
  says: the signer has sent no transaction
  for:
  - evidence-1
- id: validate
  selector: '0x55c2b0764a6410287dc0c306f54bf3fa4898285b'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the implementation is an ERC-4337 paymaster
  for:
  - what
- id: ecrecover
  bytecode: '0x55c2b0764a6410287dc0c306f54bf3fa4898285b'
  has: 9060a0016020604051602081039080840390855afa
  says: the code staticcalls precompile 1 (ecrecover) with the GAS opcode, forwarding all gas
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x55c2b0764a6410287dc0c306f54bf3fa4898285b'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the implementation
  for:
  - evidence-2
  - justification
  - what
- id: setter
  selector: '0x55c2b0764a6410287dc0c306f54bf3fa4898285b'
  fn: setPendingVerifyingSigner(address)
  says: a function to set a pending signer exists
  for:
  - action
  - justification
  - what
- id: rotate
  selector: '0x55c2b0764a6410287dc0c306f54bf3fa4898285b'
  fn: rotateVerifyingSigner()
  says: a function to make the pending signer current exists
  for:
  - action
- id: owner
  call: '0xabc7777777641b746429c25961fe99ea48797cbe'
  fn: owner()(address)
  is: '0x9df059547A7e7D7f4B17ffC49915DEf79E641817'
  says: the owner is an account with a transaction history
  for:
  - action
  - justification
  - what
- id: owner-only
  call: '0xabc7777777641b746429c25961fe99ea48797cbe'
  fn: setPendingVerifyingSigner(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7000000000000000000000000000000000000000000000000000000000000dead'
  says: another caller is refused with OwnableUnauthorizedAccount
  for:
  - action
- id: validate-sel
  bytecode: '0x55c2b0764a6410287dc0c306f54bf3fa4898285b'
  has: '52b7512c'
  says: the runtime code has the validatePaymasterUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: signer-setter-owner
  call: '0xabc7777777641b746429c25961fe99ea48797cbe'
  fn: setPendingVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x9df059547a7e7d7f4b17ffc49915def79e641817'
  is: []
  says: the owner can stage a new signer with a direct call
  for:
  - notes
- id: signer-setter-stranger
  call: '0xabc7777777641b746429c25961fe99ea48797cbe'
  fn: setPendingVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x118cdaa70000000000000000000000001111111111111111111111111111111111111111'
  says: anyone else is refused with OwnableUnauthorizedAccount
  for:
  - notes
- id: signer-rotate-owner
  call: '0xabc7777777641b746429c25961fe99ea48797cbe'
  fn: rotateVerifyingSigner()()
  from: '0x9df059547a7e7d7f4b17ffc49915def79e641817'
  is: []
  override:
    '0xabc7777777641b746429c25961fe99ea48797cbe':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000002': '0x000000000000000000000000000000000000000000000000000000000000dead'
  says: with a signer staged, the owner installs it by a direct call, with no signature
  for:
  - notes
- id: owner-live
  nonce: '0x9df059547a7e7d7f4b17ffc49915def79e641817'
  min: 1
  says: the owner key has sent a transaction, so it is live
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-abc77777, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Refuter agreed; the live proxy (an ERC-4337 paymaster) of a removed bare implementation.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stored ECDSA signer (slot 2, no code, nonce 0) is checked with ecrecover and no 1271; owner-only setPendingVerifyingSigner/rotateVerifyingSigner exist, so PQ-17 INFORMATIONAL fits."
  claims: "e89f544e69e0ba3fc229b0f38cf62a43ab42c4e2c21d0ebea5b0c628165e2907"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "27195a28d4af869a3c5dfaf2f0a395400ddfdc884d8af705481ab6995e9542e0"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Live owner (nonce 2) replaces the signer by direct Ownable-gated setPendingVerifyingSigner then rotateVerifyingSigner, stranger refused, no delay; unfixed correctly removed; new checks ok."
  claims: "543dd3c9ffd811d63202858ec406fce08da03a43c593874bdb4971fd1e6555f8"
related: []
---

## What happens

This ERC-4337 paymaster sponsors gas for operations signed with ECDSA by one stored signer. If that signer moves its account to real code, its signatures stop validating until the owner installs a new signer; no vouch can be set in the bundler's validation.

## Evidence

- The stored [signer](https://etherscan.io/address/0xabc7777777641b746429c25961fe99ea48797cbe#readProxyContract) is an account with no code and no transactions sent.
- The [implementation's bytecode](https://etherscan.io/address/0x55c2b0764a6410287dc0c306f54bf3fa4898285b#code) recovers with ecrecover and has no ERC-1271 call.

## Reviewer notes

### Mechanism

The implementation (unverified, OpenZeppelin 5.x style ECDSA errors, UUPS, Ownable2Step) exposes validatePaymasterUserOp, verifyingSigner, setPendingVerifyingSigner, rotateVerifyingSigner and pendingVerifyingSigner. Its bytecode calls precompile 1 (ecrecover) forwarding all gas, and has no ERC-1271 selector, so a signer that moved to real code is not asked. The proxy stores verifyingSigner at slot 2: an account with no code. setPendingVerifyingSigner is owner-only (OwnableUnauthorizedAccount for others, accepted from the owner); rotateVerifyingSigner reverts NoPendingSigner while none is pending. Compare of recovered address to signer is read from bytecode behaviour, not source.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: neither the selector 0x1626ba7e nor the shifted OpenZeppelin 5.x form 0x0b135d3f appears at any bit offset of the implementation.
- Ruled out: a fixed gas amount for ecrecover: the staticcall is made with the GAS opcode (all gas forwarded).
- Ruled out: the bare implementation row: this proxy runs the code with its own state (owner, signer, deposit).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: sorted under the #5704 ruling (AGENTS.md 2026-12-23, ruling 1): a live owner replaces the signer by two direct calls behind a plain owner check, so covered; unfixed removed.
