---
id: contract-ef4a8acb-sender-gas-limits
format: 2
title: Bridge releases sent with tight gas limits fail under EIP-8151
status: candidate
severity: LOW
justification: The sender sets the gas limit; a real release with 645 gas to spare reverts under EIP-8151 as sent.
category: breaks-at-activation
pattern: PQ-18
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
action: Re-estimate release gas limits after EIP-8151 activates, in whatever builds release transactions for recipients.
evidence_level: bytecode
checks:
- id: domain
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Bridge
  - '1'
  - '1'
  - '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the proxy's EIP-712 domain name is Bridge
  for:
  - what
- id: impl
  storage: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000cff5d60bdcb541b31f416ef9779048b0653d04ef'
  says: the proxy runs the code at 0xcff5d60b...04ef
  for:
  - what
- id: sel
  bytecode: '0xcff5d60bdcb541b31f416ef9779048b0653d04ef'
  has: 63540319aa
  says: the implementation dispatches the release 0x540319aa
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0xcff5d60bdcb541b31f416ef9779048b0653d04ef'
  has: 905260019060a0016020604051602081039080840390855afa
  says: the implementation calls the ecrecover precompile (address 1) with no fixed gas amount
  for:
  - evidence-1
  - what
- id: invsig
  bytecode: '0xcff5d60bdcb541b31f416ef9779048b0653d04ef'
  has: 496e76616c6964207369676e6174757265
  says: a release reverts 'Invalid signature' when a signature does not pass
  for:
  - evidence-1
  - what
- id: vals
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  fn: getValidators()(address[])
  is:
  - '0xa4fd2d2f54672a500756f21d2caa2d554b6ecd03'
  says: the stored validator list holds 0xa4fd2d2f...cd03 only
  for:
  - what
- id: valcode
  code: '0xa4fd2d2f54672a500756f21d2caa2d554b6ecd03'
  is: empty
  says: the validator's account has no code
  for:
  - evidence-3
  - what
- id: tx
  tx: '0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3'
  to: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  ok: true
  says: a real release, limit 138,796, gasUsed 131,528, succeeded
  for:
  - action
  - evidence-2
  - justification
  - what
- id: sender-code
  code: '0xf39ff4775234e6eb259c53637ba599792ddd4ecb'
  is: empty
  says: 'the sender has no code: it set its own gas limit'
  for:
  - action
  - evidence-2
  - justification
- id: call-before
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  data: '0x540319aa000000000000000000000000f39ff4775234e6eb259c53637ba599792ddd4ecb000000000000000000000000f39ff4775234e6eb259c53637ba599792ddd4ecb000000000000000000000000afe74d621b1995fbbb289dde87118ccac5569aca000000000000000000000000000000000000000000000000000000000000042f000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000001470a59c8f18a63bbe5038d3595960b3767315f44f5aed3893fd572b6517dc3dc4448f80000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000004159413fcdae5be380da2c41fb8ca5eb97ddc8351f387b733ad968b30c0e88abf169406cbe86648280d0ce5a32036106a775ed64f45713e64b3feb2ef194bb98f61c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf39ff4775234e6eb259c53637ba599792ddd4ecb'
  at: 26353921
  is: 0x
  says: the same release from the same sender succeeds as a call at block 26,353,921
  for:
  - justification
  - what
- id: r-today
  replay: '0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3'
  run: today
  ok: true
  says: replayed as sent it succeeds, using 131,528 gas
  for:
  - evidence-2
  - what
- id: r-8151
  replay: '0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3'
  run: eip8151
  ok: false
  says: under EIP-8151 it reverts within its 138,796 limit
  for:
  - action
  - evidence-2
  - justification
  - what
- id: r-deleg
  replay: '0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3'
  run: eip8151_signer_delegated
  ok: false
  says: it reverts too with a delegation at the validator
  for:
  - evidence-3
- id: later
  logs: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  topic: '0xfa2243120107b75374c064bd31c7e12007102b758b9764a78184746071969bd5'
  from: 26521000
  to: 26522999
  min: 1
  says: the proxy emitted the release event at block 26,521,298
  for:
  - notes
- id: paused-now
  call: '0xef4a8acb6d7d54c76ff7101a8fb30e416d17252c'
  fn: paused()(bool)
  at: 26538999
  is: false
  says: the proxy is not paused at block 26,538,999
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ef4a8acb, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Row added in this review: unverified Bridge proxy (impl 0xcff5...04ef): a release recovers the single
    stored validator 0xa4fd...cd03 (cold, +3,100) with no fixed gas; release 0xb3a701b0 (limit 138,796, a fresh
    node estimate; smallest passing 138,151; 645 spare) reverts in the EIP-8151 replay and with a delegation at
    the validator (gas, not the signature). Still in use, not paused; 14,002.18 USDC. LOW PQ-18, liveness, candidate
    (no more-gas run). Refuter agreed with no objection.'
related: [contract-ef4a8acb-rotate-signer-before-migrating]
---

## What happens

The bridge pays out a transfer when its signature recovers, by ecrecover, to a stored validator; the code fixes no gas amount for the recovery. A real release left 645 gas to spare at its sender's limit and reverts when replayed under EIP-8151; no run with more gas exists.

## Evidence

- [The implementation](https://etherscan.io/address/0xcff5d60bdcb541b31f416ef9779048b0653d04ef#code) recovers release signatures by a call to the ecrecover precompile given all but 1/64 of the remaining gas.
- [A real release](https://etherscan.io/tx/0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3) set a 138,796 gas limit and used 131,528; replayed under EIP-8151 it reverts.
- [The same release](https://etherscan.io/tx/0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3) also reverts under EIP-8151 with a delegation at the validator, whose signature still recovers then.

## Reviewer notes

### Mechanism

Unverified; read from bytecode. TransparentUpgradeableProxy 0xef4a8acb...252c (admin slot 0xad0f1212...543a; owner() 0x0bdbb412...c224) runs 0xcff5d60b...04ef; eip712Domain() names it Bridge. Release 0x540319aa recovers each signature with a STATICCALL to address 1 given GAS (bytes ...855afa) and requires stored validators ('No validators', 'Invalid signature'); the one validator is 0xa4fd2d2f...cd03 (no code). Its account is not otherwise touched (the code-size reads are SafeERC20's and the initializer's), so its recovery is cold: +3,100 under EIP-8151. Tx 0xb3a701b0...afde3 (block 26,353,922) from 0xf39ff477...4ecb, the recipient itself (no code), released 21.430873 USDC: limit 138,796, gasUsed 131,528. The same input as an eth_call from that sender at block 26,353,921 succeeds with gas 138,151 and reverts with 138,150 (author's bisect; gas is not a check field, so not re-runnable): 645 spare. The dossier's replays: today ok (131,528); eip8151 reverts (137,141 used); eip8151_signer_delegated reverts the same, though a delegated validator still recovers, so the revert is gas. No eip8151_more_gas run exists: that more gas fixes it rests on the recovery having no fixed gas amount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery is a STATICCALL to address 1 given all but 1/64 of the remaining gas (bytes 855afa after GAS).
- Ruled out: a bundled signature: the release is the recipient's direct call of the proxy; its only recovery is the validator's, checked by this code.
- Ruled out: a path closed for good: the proxy is not paused at block 26,538,999 and emitted the release event at block 26,521,298.
- Ruled out: the implementation 0xcff5d60bdcb541b31f416ef9779048b0653d04ef: removed from this issue as implementation code used only behind this proxy.
- Ruled out: the validator's migration notice (stored validator list with a setter): a separate issue, not folded here.

### Questions

- Replay 0xb3a701b0508b768bf29eecc6a51a64007189debf681d68b8146541209c9afde3 under eip8151_more_gas: the dossier has no more-gas run, so that more gas fixes it rests on the code fixing no gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
