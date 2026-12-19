---
id: contract-8094816e-entry-by-own-signature-only
format: 2
title: Accounts that move to real code can no longer bridge tokens in here
status: candidate
severity: INFORMATIONAL
justification: 'Breaks only once a user''s account takes real code: the signed bridge-in stops and the direct one
  already refuses it.'
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8094816e435b8ca77f2dfe240820c6c6ac784900'
  code: bytecode
  code_url: https://etherscan.io/address/0x8094816e435b8ca77f2dfe240820c6c6ac784900#code
  proxy_of: '0x8715d31d118e1aa2d73dd4511a7967fce51ef664'
  copies: 2
  family: 78a87bfd95cce0f4c0c2bf9dd3784fcb
  upgradeable: 'yes'
  admin: '0xbf596606c601156d6bc2b20d142bb0bf3744a7db'
value:
  usd: 5746
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Let accounts with real code bridge in, through an ERC-1271 check or a direct call open to them, before users
  migrate.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x8715d31d118e1aa2d73dd4511a7967fce51ef664'
  has: 60015afa
  says: the code calls the ecrecover precompile (PUSH1 0x01, GAS, STATICCALL) with all remaining gas
  for:
  - what
- id: compare
  bytecode: '0x8715d31d118e1aa2d73dd4511a7967fce51ef664'
  has: 0361438f57565b6040516303c0409b60e21b
  says: after the recovery the code compares two addresses and reverts InvalidFeeSignature (0x0f01026c) when they
    differ
  for:
  - evidence-1
- id: sig-ok
  call: '0x8094816e435b8ca77f2dfe240820c6c6ac784900'
  data: '0x70150541000000000000000000000000e206b28782a867c30f28850251427d253a80fff0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000038000000000000000000000000e206b28782a867c30f28850251427d253a80fff000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000204242424242424242424242424242424242424242424242424242424242424242000000000000000000000000000000000000000000000000000000000000004103b899175de05043a5cfa04341b5793f355c89ef98cd85913cafc6b6b589085702ca6d8d3caaef4197ff3474510283aa59e29d42cd8fe6b68297232444ebf9b31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe206b28782a867c30f28850251427d253a80fff0'
  reverts_with: '0x4be6321b'
  says: bridgeInWithPermit with a signature by the user named in the call passes the signature check and stops later
    on the 32-byte permit data
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig-bad
  call: '0x8094816e435b8ca77f2dfe240820c6c6ac784900'
  data: '0x70150541000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000038000000000000000000000000e206b28782a867c30f28850251427d253a80fff000000000000000000000000000000000000000000000000000000000000003e8000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000204242424242424242424242424242424242424242424242424242424242424242000000000000000000000000000000000000000000000000000000000000004103b899175de05043a5cfa04341b5793f355c89ef98cd85913cafc6b6b589085702ca6d8d3caaef4197ff3474510283aa59e29d42cd8fe6b68297232444ebf9b31c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xe206b28782a867c30f28850251427d253a80fff0'
  reverts_with: '0x0f01026c'
  says: 'the same signed call naming another user reverts InvalidFeeSignature: the recovered address must equal
    the user named in the call'
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  selector: '0x8715d31d118e1aa2d73dd4511a7967fce51ef664'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code does not ask an account with code through ERC-1271
  for:
  - action
- id: eoa-code
  bytecode: '0x8715d31d118e1aa2d73dd4511a7967fce51ef664'
  has: 333b613dc857
  says: the code reads the caller's code size and branches to the OnlyEOA revert when it is not zero
  for:
  - what
- id: eoa-delegated
  call: '0x8094816e435b8ca77f2dfe240820c6c6ac784900'
  fn: bridgeIn(address,uint64,address,uint256)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 56
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  - 1000
  from: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  reverts_with: '0x9f8129d1'
  says: bridgeIn from an account holding an EIP-7702 delegation reverts OnlyEOA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: eoa-plain
  call: '0x8094816e435b8ca77f2dfe240820c6c6ac784900'
  fn: bridgeIn(address,uint64,address,uint256)()
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 56
  - '0xe206b28782a867c30f28850251427d253a80fff0'
  - 1000
  from: '0xe206b28782a867c30f28850251427d253a80fff0'
  reverts_with: '0xc2f5625a'
  says: the same bridgeIn from an account without code gets past OnlyEOA and stops at the amount check (AmountTooSmall)
  for:
  - evidence-2
  - what
- id: not-paused
  call: '0x8094816e435b8ca77f2dfe240820c6c6ac784900'
  fn: paused()(bool)
  is: false
  says: the bridge is not paused at the block
  for:
  - what
- id: delegated
  code: '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is: delegation
  says: the first caller holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: plain
  code: '0xe206b28782a867c30f28850251427d253a80fff0'
  is: empty
  says: the second caller has no code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8094816e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved by its author to entry-by-own-signature-only (PQ-21, INFORMATIONAL), candidate on bytecode.
    The bridge''s signed bridgeIn accepts only a signature from the user named in the call (a fresh key passes only
    as that user; named as recipient it reverts InvalidFeeSignature), and the direct bridgeIn refuses callers with
    code (OnlyEOA, also for a 7702-delegated account); no ERC-1271 path. The proxy is upgradeable through a ProxyAdmin
    whose owner is live. Its bridgeOut verifier 0xb6a64ea5 is a separate row (added by reader-28). The refuter agreed,
    with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: sig-ok/sig-bad calls show bridgeInWithPermit needs a signature recovering to the named user; bridgeIn reverts OnlyEOA for a delegated caller; no isValidSignature in the code."
  claims: "b37636b551d06dc52ecf06541192b42ab5f287d8c901bd136f460f40a5e3ba42"
related: []
---

## What happens

This bridge takes a user's tokens in through a relayer when the user signs; the signature must recover to the user named in the call. Its direct bridge-in refuses any caller with code, an EIP-7702 delegation included, so an account that moves to real code cannot bridge in.

## Evidence

- In the [code](https://etherscan.io/address/0x8715d31d118e1aa2d73dd4511a7967fce51ef664#code), bridgeInWithPermit reverts InvalidFeeSignature unless the signature recovers to the user named in the call.
- [bridgeIn](https://etherscan.io/address/0x8094816e435b8ca77f2dfe240820c6c6ac784900#code) reverts OnlyEOA for a caller holding an EIP-7702 delegation, and gets past that check for one without code.

## Reviewer notes

### Mechanism

The proxy runs unverified code. bridgeInWithPermit (selector 0x70150541) checks the token's endpoint, that the caller (the relayer) has no code, and that the user (first argument) is not blacklisted; it hashes the packed recipient, token, amount, a further amount, fee, chain id and permit data, applies the eth_sign prefix, recovers the last bytes argument with ecrecover (all gas forwarded) and reverts InvalidFeeSignature (0x0f01026c) unless the result equals the first argument. It then marks the hash used and calls the token's ERC-2612 permit with the user's second signature. bridgeIn and bridgeInETH revert OnlyEOA (0x9f8129d1) when the caller has code. redeemWithPermit (0xb16a34e5) has the same check against its first argument; redeem itself has no caller-code check in the bytecode, so redeeming stays open to a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a stored signer: the recovered address is compared with the call's first argument; two calls with the same signed hash differ only in that argument and only the matching one gets past the check (sig-ok, sig-bad). The row's old root issue (rotate a stored signer) does not fit this code.
- Ruled out: an ERC-1271 path for users with code: isValidSignature(bytes32,bytes) is absent from the code, and the legacy 0x20c13b0b selector does not occur in it.
- Ruled out: bridgeOut and bridgeOutWithFee check their signatures through a separate VERIFIER contract (0xb6a64ea53b835015ef2c64ce58857ee25be93827, set by setVerifier); that contract's keys are its own row, not this card.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL with all remaining gas.
- Ruled out: redeemWithPermit has the same own-signature check, but redeem stays open by a direct call (a signed shortcut, not an entry loss); it is named here, not filed as a second card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
