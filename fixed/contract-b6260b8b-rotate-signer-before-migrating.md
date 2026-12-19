---
id: contract-b6260b8b-rotate-signer-before-migrating
format: 2
title: Hashflow pool quote signer must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Trades stop if the stored quote signer moves to real code; the operations account can replace it
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6260b8b0bcdcbb7a57f86b074a7e03a095106f0'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6260b8b0bcdcbb7a57f86b074a7e03a095106f0#code
  proxy_of: '0x6f112a94dbfe75ad78686d0768251139481446a0'
  copies: 6
  family: 25d8a07a3e6339366673b36e14f41b79
  upgradeable: 'no'
value:
  usd: 57210
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the quote signer with updateSigner from the operations account before that signer's account takes
  real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0xb6260b8b0bcdcbb7a57f86b074a7e03a095106f0'
  fn: getSigner()(address)
  is: '0xf18C4dAAd6db901e84Dd6C10C9A76977235CFaE0'
  says: the pool's stored quote signer
  for:
  - evidence-1
  - justification
  - what
- id: signer-eoa
  code: '0xf18c4daad6db901e84dd6c10c9a76977235cfae0'
  is: empty
  says: the signer is an account without code today
  for:
  - what
- id: invalid-signer
  bytecode: '0x6f112a94dbfe75ad78686d0768251139481446a0'
  has: 48617368666c6f77506f6f6c3a20496e76616c6964207369676e6572
  says: 'the pool code reverts with ''HashflowPool: Invalid signer'''
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  bytecode: '0x6f112a94dbfe75ad78686d0768251139481446a0'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the pool code carries the ECDSA library's recovery errors
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x6f112a94dbfe75ad78686d0768251139481446a0'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the pool code has no ERC-1271 function
  for:
  - what
- id: rotate-ops
  call: '0xb6260b8b0bcdcbb7a57f86b074a7e03a095106f0'
  fn: updateSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x0bF0E31aB9D32C7fD064afC710d98164D7CbB31d'
  is: ''
  says: the operations account can replace the signer
  for:
  - action
  - justification
- id: rotate-other
  call: '0xb6260b8b0bcdcbb7a57f86b074a7e03a095106f0'
  fn: updateSigner(address)()
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'HashflowPool: Account not authorized to perform this operation'
  says: other accounts cannot replace the signer
  for:
  - action
- id: ops-live
  nonce: '0x0bf0e31ab9d32c7fd064afc710d98164d7cbb31d'
  min: 219
  says: the operations account still sends transactions
  for:
  - action
- id: router-then
  call: '0xb6260b8b0bcdcbb7a57f86b074a7e03a095106f0'
  fn: getRouterPermissions(address)(bool)
  args:
  - '0x32c85e56A82d66Fa3C13E7dF900682D63fcBAf89'
  is: true
  at: 14751130
  says: the 2022 router was permitted then
  for:
  - evidence-2
  - what
- id: router-now
  call: '0xb6260b8b0bcdcbb7a57f86b074a7e03a095106f0'
  fn: getRouterPermissions(address)(bool)
  args:
  - '0x32c85e56A82d66Fa3C13E7dF900682D63fcBAf89'
  is: false
  says: that router is not permitted at the block
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x7f4b34c677d2d22420be752f2002f409d92e8d1668d8c7fe1d6c991dd9a34f60'
  to: '0x32c85e56a82d66fa3c13e7df900682d63fcbaf89'
  ok: true
  says: a 2022 trade sent through that router
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6260b8b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-26, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Hashflow pool (unverified proxy): trades fill only on quotes recovered with ECDSA to one stored
    signer, which the live operations account replaces with updateSigner. A signer that moves to real code stops
    trades: a migration notice (PQ-17), re-rated from the old LOW to INFORMATIONAL, a candidate on bytecode evidence.
    The card states the router behind its 2022 trades is no longer permitted; whether any router is permitted now
    stays an open question on the card. The refuter agreed on all 13 attempts. Read by the reader against the sheet;
    no correction.'
- who: "reader-26"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pool code recovers quotes with ECDSA and reverts 'Invalid signer' vs getSigner (an EOA), has no ERC-1271; updateSigner works from the live operations account only"
  claims: "fc5c38ca58e9eaa7c0e83feb22a660717f3728b4cfabc157985c16725f5372ae"
related: []
---

## What happens

This Hashflow pool fills trades on quotes signed with ECDSA by one stored signer and refuses any other. If that signer's account takes real code, its quotes stop recovering and trades stop; an EIP-7702 delegation keeps working. The router that sent its trades in 2022 is no longer permitted.

## Evidence

- The pool's [code](https://etherscan.io/address/0x6f112a94dbfe75ad78686d0768251139481446a0#code) recovers quotes with ECDSA and reverts with "Invalid signer" when the address differs from the stored one.
- A [2022 trade](https://etherscan.io/tx/0x7f4b34c677d2d22420be752f2002f409d92e8d1668d8c7fe1d6c991dd9a34f60) went through the router that is no longer permitted.

## Reviewer notes

### Mechanism

Minimal clone of an unverified Hashflow pool implementation (0x6f112a94). getSigner() returns the stored quote signer 0xf18c4daa (an account with no code and nonce 0: it only signs off-chain). The trade path recovers the quote signature with the ECDSA library (its revert strings are in the code) and reverts 'HashflowPool: Invalid signer' on mismatch. updateSigner(address) succeeds in a call from the operations account 0x0bf0e31a (an EOA, nonce 218 at block 26,000,000 and 219 at the pinned block) and reverts 'Account not authorized' from governance or any other account. Trades come through permitted routers; the router 0x32c85e56 used in 2022 was permitted at block 14,751,130 and is not at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the implementation has no isValidSignature selector and the scan finds one ECDSA recovery (bytecode only, not a full proof).
- Ruled out: an unset or contract key: getSigner returns an account with no code.
- Ruled out: a dead setter: updateSigner runs from the operations account, which still sends transactions.

### Questions

- Is any router still permitted on this pool (only RouterPermissions events would show it)? If none, trades are closed until the operations account permits one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
