---
id: contract-ef4a8acb-rotate-signer-before-migrating
format: 2
title: Bridge validator must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Releases fail if the validator's account takes real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  code: bytecode
  code_url: https://etherscan.io/address/0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c#code
  proxy_of: '0xcff5d60bdcb541b31f416ef9779048b0653d04ef'
  copies: 1
  upgradeable: 'yes'
  admin: '0xad0f12126b7861156fd0cb6767f4d8b9db9e543a'
value:
  usd: 14440
  basis: held
activity: {}
impact: liveness
action: Replace the validator with addValidator, then removeValidator, or rescue the tokens with rescueTokens, before
  its account takes real code.
evidence_level: bytecode
checks:
- id: validators
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  fn: getValidators()(address[])
  is:
  - '0xa4fd2d2f54672a500756f21d2caa2d554b6ecd03'
  says: the stored validator list holds one account
  for:
  - evidence-2
  - justification
  - what
- id: valcode
  code: '0xa4fd2d2f54672a500756f21d2caa2d554b6ecd03'
  is: empty
  says: the validator's account has no code
  for:
  - what
- id: count
  bytecode: '0xcff5d60bdcb541b31f416ef9779048b0653d04ef'
  has: 816119206035611ef4565b14
  says: a release requires the signatures count to equal the validator count
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xcff5d60bdcb541b31f416ef9779048b0653d04ef'
  has: 905260019060a0016020604051602081039080840390855afa
  says: each signature is recovered by a call to the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xcff5d60bdcb541b31f416ef9779048b0653d04ef'
  has: 5b6001600160a01b031614611a43
  says: the recovered address must equal the stored validator at that position
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xcff5d60bdcb541b31f416ef9779048b0653d04ef'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call selector
  for:
  - justification
  - what
- id: owner-call
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  fn: owner()(address)
  is: '0x0BdbB412Aec895A3AC90Ef771D26CeEB4087C224'
  says: the owner is 0x0bdbb412..c224
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x0bdbb412aec895a3ac90ef771d26ceeb4087c224'
  min: 1
  says: the owner's key has sent transactions
  for:
  - action
  - what
- id: owner-eoa
  code: '0x0bdbb412aec895a3ac90ef771d26ceeb4087c224'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - what
- id: owner-add
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  data: '0x4d238c8e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0bdbb412aec895a3ac90ef771d26ceeb4087c224'
  is: 0x
  says: the owner can call addValidator
  for:
  - action
  - justification
  - what
- id: owner-remove
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  data: '0x40a141ff000000000000000000000000a4fd2d2f54672a500756f21d2caa2d554b6ecd03'
  from: '0x0bdbb412aec895a3ac90ef771d26ceeb4087c224'
  is: 0x
  says: the owner can call removeValidator on the validator
  for:
  - action
- id: owner-only
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  data: '0x4d238c8e0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000002'
  says: another address cannot call addValidator
  for:
  - action
  - justification
  - what
- id: release-tx
  tx: '0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3'
  to: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  ok: true
  says: a real release succeeded on this proxy
  for:
  - evidence-2
  - what
- id: later
  logs: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  topic: '0xfa2243120107b75374c064bd31c7e12007102b758b9764a78184746071969bd5'
  from: 26521000
  to: 26522999
  min: 1
  says: the proxy emitted the release event at block 26,521,298
  for:
  - what
- id: paused
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  fn: paused()(bool)
  is: false
  says: the proxy is not paused at the block
  for:
  - what
- id: rescue-selector
  selector: '0xcff5d60bdcb541b31f416ef9779048b0653d04ef'
  fn: rescueTokens(address,address,uint256)
  says: the implementation has rescueTokens(address,address,uint256)
  for:
  - action
  - what
- id: rescue-owner-ok
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  data: '0xcea9d26f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000bdbb412aec895a3ac90ef771d26ceeb4087c2240000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0bdbb412aec895a3ac90ef771d26ceeb4087c224'
  is: 0x
  says: the owner can move 1 unit of the held USDC to its own address
  for:
  - action
  - what
- id: rescue-other-reverts
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  data: '0xcea9d26f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000bdbb412aec895a3ac90ef771d26ceeb4087c2240000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000000002'
  says: another address cannot call rescueTokens
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ef4a8acb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: pattern: the owner can pay out held tokens directly with owner-only rescueTokens, so the notice
    is PQ-19, not PQ-17; action and what-2: should say that the owner keeps a direct exit (rescueTokens) besides
    replacing the validator (the card was edited after this answer)'
- who: reader-27, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Bridge validator must be replaced before its account takes real code. A bridge release needs one
    ECDSA signature from each stored validator; the list holds one account with no code. If that account takes real
    code, releases fail until the owner replaces it; a 7702 delegation keeps working. The owner can also rescue
    held tokens. The bridge is in use and not paused. Filed INFORMATIONAL PQ-17 (rotate-signer-before-migrating),
    impact liveness, whose None. Refuter: disagree. Owner''s rescue exit added to the action from the refuter''s
    checks. Kept PQ-17 against the refuter''s PQ-19: the validator''s signed release is the service; the owner''s
    rescue is another party''s act (tools/verify_card.md).'
- who: "reader-27"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks recover/compare/no1271 show per-validator ecrecover with no ERC-1271; owner-only addValidator; codeless validator; the PQ-18 card covers a different issue."
  claims: "72711c4f04cf063a86c593ff473b85dc91258e514fbed0d7be7a04f0e7882a19"
related: [contract-ef4a8acb-sender-gas-limits]
---

## What happens

A bridge release needs one ECDSA signature from each stored validator; the list holds one account with no code. If that account takes real code, releases fail until the owner replaces it; a 7702 delegation keeps working. The owner can also rescue held tokens. The bridge is in use and not paused.

## Evidence

- [The implementation](https://etherscan.io/address/0xcff5d60bdcb541b31f416ef9779048b0653d04ef#code) recovers each signature with ECDSA and compares it with the validator at that position.
- [A real release](https://etherscan.io/tx/0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3) succeeded on this proxy, whose list names one validator.

## Reviewer notes

### Mechanism

Unverified implementation 0xcff5d60b (the proxy's EIP-1967 slot). Release 0x540319aa requires at least one validator ('No validators'), a signatures array whose length equals the validator count, and for each index i, ECDSA recover(sig[i]) == validators[i] ('Invalid signature'). The recovery is OpenZeppelin ECDSA tryRecover: a STATICCALL to address 1 with all gas, zero result reverts. No ERC-1271 selector (0x1626ba7e) exists in the code, so a validator that moves to real code is never asked. The one validator 0xa4fd2d2f is an account with no code. addValidator and removeValidator revert for a non-owner with OwnableUnauthorizedAccount and run for owner() 0x0bdbb412, an EOA with transactions at the block. With two validators listed every signature is required, so replacing a key means add, then remove, with the new signer ready.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount: the recovery gets all remaining gas; the release already has its own PQ-18 card (contract-ef4a8acb-sender-gas-limits), which the reader links.
- Ruled out: an ERC-1271 path for a validator with code: the selector is absent from the implementation.
- Ruled out: a not-in-use proxy: a release succeeded in block 26,353,922 and the release event appears at block 26,521,298; not paused.
- Ruled out: the implementation address 0xcff5d60b itself: used only behind this proxy, its own row was removed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
