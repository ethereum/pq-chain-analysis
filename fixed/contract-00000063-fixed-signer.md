---
id: contract-00000063-fixed-signer
format: 2
title: Bot stops approving payees once a fixed signer key takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a signer moves its own account to real code; no function replaces the signers.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000063f648c943346d2a239f0969bad32ff184'
  code: bytecode
  code_url: https://etherscan.io/address/0x00000063f648c943346d2a239f0969bad32ff184#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 17
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Deploy a new contract with new signer keys before either signer account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: bytecode
checks:
- id: sel-signed
  bytecode: '0x00000063f648c943346d2a239f0969bad32ff184'
  has: 63ad0b5105
  says: the signed payee-approval function 0xad0b5105 is in the dispatcher
  for:
  - what
- id: dual-recover
  bytecode: '0x00000063f648c943346d2a239f0969bad32ff184'
  has: '6000600183888888'
  says: the code calls the ecrecover precompile (address 1) on the signed hash
  for:
  - evidence-1
  - justification
  - what
- id: pair-distinct
  bytecode: '0x00000063f648c943346d2a239f0969bad32ff184'
  has: 141561160c57
  says: the two recovered addresses must differ before the signer-set lookup
  for:
  - evidence-1
  - justification
  - what
- id: signer-map
  bytecode: '0x00000063f648c943346d2a239f0969bad32ff184'
  has: '600090815260046020526040902054'
  says: each recovered address is looked up in the mapping at slot 4
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer-a
  storage: '0x00000063f648c943346d2a239f0969bad32ff184'
  slot: '0xa5e5e53a85983b698a9a2534585d524a28d94d7b8c8cb6d497ca77333548fe45'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0000160ce56b16f258803cb1c2a3c8ce3af046e7 is a stored signer
  for:
  - action
  - what
- id: signer-b
  storage: '0x00000063f648c943346d2a239f0969bad32ff184'
  slot: '0x00a61a9b2695b7b87a00af6cc6d34a8347b32c58bb4f2917f322c79d8d5060e7'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x0000235f60518b324e36e2bc3806a7c521083c65 is a stored signer
  for:
  - action
  - what
- id: signer-a-eoa
  code: '0x0000160ce56b16f258803cb1c2a3c8ce3af046e7'
  is: empty
  says: the first signer has no code
  for:
  - what
  - whose
- id: signer-b-eoa
  code: '0x0000235f60518b324e36e2bc3806a7c521083c65'
  is: empty
  says: the second signer has no code
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00000063f648c943346d2a239f0969bad32ff184'
  is: '9591160514301122'
  says: the contract holds about 0.0096 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000063, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payout contract: adding payees needs both fixed signers and nothing writes their slot,
    so a signer that migrates ends that path: a migration notice. drainETH needs no signature and sends the 0.0096
    ETH to the operator''s fixed plain address, so nothing is locked. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter
    agreed.'
related: []
---

## What happens

Anyone can submit a call that adds payees after two different stored signers sign it with ECDSA. Both signers are plain accounts today; once either takes real code, no new payee can be added. An EIP-7702 delegation keeps working.

## Evidence

- The [runtime code](https://etherscan.io/address/0x00000063f648c943346d2a239f0969bad32ff184#code) recovers two signatures and requires each in a stored signer set, the two different.

## Reviewer notes

### Mechanism

Selector 0xad0b5105 (entry 0x0222) has no caller check; it decodes and jumps to 0x0ac3, which calls 0x1302: that builds an EIP-191 (0x19) hash with the contract's address, recovers two signatures with ecrecover (STATICCALL to 0x01 with all gas, 0x139a and 0x13ed) and calls 0x15a6, which reverts if the two recovered addresses are equal and requires each to be set in the mapping at slot 4. It then bumps a nonce at slot 5 and, in a loop, sets entries of the mapping at slot 1 (the payees that the operator functions 0x178979ae / 0x847a771a may pay, which check slot 1 for the recipient and slot 2 for the caller). No SSTORE in the runtime writes slot 4: the writes are to slot 0 (lock), slot 5 (nonce) and slot 1 (payees), so the signer set is fixed at deployment. Slot 4 holds 0x0000160c…46e7 and 0x0000235f…3c65, both without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the recovered addresses are only compared with the slot-4 mapping (0x15a6-0x16cd).
- Ruled out: a direct path: no branch lets a slot-4 signer add payees by calling; selector 0xad0b5105 checks no caller.
- Ruled out: locked funds: payments to approved payees (0x178979ae, 0x847a771a, by slot-2 operators) and drainETH (slot-3 callers) need no signature; the contract holds about 0.0096 ETH.
- Ruled out: 0x88db7163…7fc4, recovered once in 2020, is not in the signer set (slot 4 entry is zero).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
