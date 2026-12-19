---
id: contract-a31c784d-rotate-signer-before-migrating
format: 2
title: Signed presale approvals stop when the trusted signer account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's own account moves to real code, and the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  code: bytecode
  code_url: https://etherscan.io/address/0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb#code
  proxy_of: '0x7953d10ca8829913cf46cd6c92842492f83e6819'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9f166b0c1b9ffb42216cc12797385e85a3495d7c'
value:
  usd: 8
  whose: users
  basis: held
activity: {}
impact: liveness
action: Have the owner replace the trusted signer with setTrustedSigner before that signer account moves to real
  code.
evidence_level: bytecode
checks:
- id: verify
  bytecode: '0x7953d10ca8829913cf46cd6c92842492f83e6819'
  has: 60015afa15611984576000516001546001600160a01b039182169116149056
  says: the shared check recovers the signature with ecrecover, all gas, and compares the recovered address with
    slot 1, the trusted signer
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: prefix
  bytecode: '0x7953d10ca8829913cf46cd6c92842492f83e6819'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the signed message is hashed with the EIP-191 Ethereum signed-message prefix
  for:
  - notes
- id: signer
  call: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  fn: trustedSigner()(address)
  is: '0x8f2686cc1e931878421912a692f8d8ad887ac4d3'
  says: the stored trusted signer at the block
  for:
  - evidence-2
- id: owner
  call: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  fn: owner()(address)
  is: '0x9f166b0c1b9ffb42216cc12797385e85a3495d7c'
  says: the owner that can replace the signer at the block
  for:
  - action
  - what
- id: owner-eoa
  code: '0x9f166b0c1b9ffb42216cc12797385e85a3495d7c'
  is: empty
  says: the owner is an externally owned account at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x9f166b0c1b9ffb42216cc12797385e85a3495d7c'
  is: 77
  says: the owner key has sent transactions; it is in use
  for:
  - notes
- id: signer-eoa
  code: '0x8f2686cc1e931878421912a692f8d8ad887ac4d3'
  is: empty
  says: the trusted signer is an externally owned account at the block; the notice applies when that account takes
    real code
  for:
  - evidence-2
  - justification
  - what
- id: rotate-dispatch
  bytecode: '0x7953d10ca8829913cf46cd6c92842492f83e6819'
  has: 6356a1c701
  says: the runtime code dispatches setTrustedSigner(address), which writes slot 1
  for:
  - action
  - what
- id: rotate-guard
  call: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  fn: setTrustedSigner(address)
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000001'
  reverts: true
  says: a caller that is not the owner cannot replace the signer
  for:
  - what
- id: rotate-owner
  call: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  fn: setTrustedSigner(address)()
  args:
  - '0x8f2686cc1e931878421912a692f8d8ad887ac4d3'
  from: '0x9f166b0c1b9ffb42216cc12797385e85a3495d7c'
  says: the owner's call to replace the signer succeeds in simulation
  is: 0x
  for:
  - action
  - justification
  - what
- id: noround
  call: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  fn: getCurrentRound()(uint256)
  is: 0
  says: no sale round was open at the block
  for:
  - evidence-3
  - what
- id: funds
  call: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  fn: totalFundsRaised()(uint256)
  is: 7647000
  says: the signed purchase path had raised 7,647,000 raw units
  for:
  - what
  - whose
- id: usdt
  call: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  fn: USDT()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: the configured payment token is mainnet USDT
  for:
  - what
- id: usdt-dec
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: 6
  says: 'USDT has 6 decimals: 7,647,000 units is 7.647 USDT'
  for:
  - whose
- id: usdt-ok
  call: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  fn: approvedTokens(address)(bool)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: true
  says: USDT is an approved payment token
  for:
  - whose
- id: purchase-dispatch
  bytecode: '0x7953d10ca8829913cf46cd6c92842492f83e6819'
  has: 6373c9059e
  says: the runtime code dispatches the signed purchase function
  for:
  - notes
- id: direct-dispatch
  bytecode: '0x7953d10ca8829913cf46cd6c92842492f83e6819'
  has: 63225e620e
  says: the runtime code dispatches the signer's direct recording function
  for:
  - what
- id: nofallback
  call: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  data: '0xdeadbeef'
  reverts: true
  says: an unknown selector reverts; there is no unsigned purchase fallback
  for:
  - what
- id: no1271
  selector: '0x7953d10ca8829913cf46cd6c92842492f83e6819'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the final ERC-1271 interface is absent; a signer holding code is never asked through it
  for:
  - notes
- id: no1271b
  bytecode: '0x7953d10ca8829913cf46cd6c92842492f83e6819'
  has: 0b135d3f
  absent: true
  says: the compiled form of the final ERC-1271 selector (push 0x0b135d3f, push 0xe1, shift) is absent too
  for:
  - notes
- id: usdt-held
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  is: 7627000
  says: the contract holds 7,627,000 USDT units of the raised users' payments
  for:
  - evidence-3
  - whose
- id: credit-guard
  call: '0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb'
  data: '0xe4e343d200000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000007735940000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000411b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xc339a484'
  says: a dummy approval on the allowance-credit path reverts with the wrong-signer error; the stored signer must
    have signed
  for:
  - notes
- id: reopen
  has: 62e064fd146102a657
  says: the code dispatches the function that sets the sale-round windows (selector 0x00e064fd); its decompiled
    body is owner-only
  bytecode: '0x7953d10ca8829913cf46cd6c92842492f83e6819'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a31c784d, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sale proxy over an unverified UUPS implementation: every user approval is verified by recovering
    it with ecrecover and comparing it with the one stored trusted signer (slot 1, an EOA that never transacted),
    replaceable only by the owner''s setTrustedSigner; the signer-gated direct-record path succeeds only from the
    signer. INFORMATIONAL PQ-17 notice, not LOW: if that signer account takes real code, the signed purchase and
    allowance-credit paths stop until the owner installs another signer; no sale round was open at the block (owner-settable
    windows, so not closed for good), which the card states. The row note''s 7,647,000 is raw USDT units: about
    7.65 USDT raised and 7.63 USDT still held, so value stays dust. Bytecode evidence and three open questions (the
    project, the recorded-investment total beside the direct path, and the refund function) keep it a candidate.
    Refuter agreed; no corrections.'
- who: "reader-48"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: what holds: the running code recovers each approval and compares it with the one stored signer, trustedSigner returns a codeless EOA, and the owner-gated setter can replace it before that account takes code"
  claims: "b7e908901ee4eb94ccafe31309b0a0a4f214b6ec498c23fe9b1b05b2156738d4"
related: []
---

## What happens

A presale takes users' USDT only when its one stored signer approves, by signature or direct call. If that signer's account takes real code, its signatures stop recovering until the owner installs another signer. No sale round was open at the block; an EIP-7702 delegation keeps working.

## Evidence

- The running code recovers each approval with ecrecover and compares it with the stored signer ([bytecode](https://etherscan.io/address/0x7953d10ca8829913cf46cd6c92842492f83e6819#code)).
- trustedSigner() returned 0x8f2686cc1e931878421912a692f8d8ad887ac4d3, an externally owned account ([proxy](https://etherscan.io/address/0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb#readContract)).
- No sale round was open at block 26,438,999; the contract held 7.63 USDT of the raised users' payments ([proxy](https://etherscan.io/address/0xa31c784d4f62c25f51d0bd70587f6e43d01ac1bb)).

## Reviewer notes

### Mechanism

An ERC-1967 proxy delegates to an unverified implementation whose bytecode decodes to this design. Slot 0 holds the payment token (mainnet USDT), slot 1 the trusted signer; setTrustedSigner(address) writes slot 1 behind the owner check (OpenZeppelin v5 Ownable slot). One compiled check verifies every signature: the message hash is wrapped with the EIP-191 signed-message prefix, ecrecover runs with all remaining gas (no fixed gas), and the recovered address is compared with slot 1 (shared tail at offset 0x195f). The signed purchase function (0x73c9059e) takes (amount, expiry, token, data, signature): it requires an open sale round, an approved token, an unused signature and an unexpired approval, then verifies, marks the signature used, pulls the token from the caller and adds to totalFundsRaised, totalTokensSold and the caller's records. A second signed function credits buying allowances; a dummy call to it at the block reverts with the wrong-signer error 0xc339a484. The signer can also record a purchase by direct call ('not a trusted signer' unless the caller is slot 1); that path never calls ecrecover. claimRefund pays out recorded investments without any signature; a fourth function takes a signature whose use was not settled. An owner-only setter (0x62e064fd) writes the round windows, so the closed sale can be reopened. At the block: owner 0x9f166b0C… (an EOA, 77 transactions), signer 0x8F2686cc… (none), 7.647 USDT raised, 7.627 still held, no round open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for a signer holding code: the final selector 0x1626ba7e, its compiled form (push 0x0b135d3f, push 0xe1, shift) and the legacy 0x20c13b0b are all absent; the code never asks the signer's contract.
- Ruled out: A fixed-gas recovery: the shared check gives ecrecover all remaining gas (it pushes GAS, not a constant).
- Ruled out: No unsigned purchase path: an unknown selector reverts, and the only direct recording path is the signer's own call.
- Ruled out: The purchase path is round-gated and no round was open at the block; the round windows are owner-settable (0x00e064fd), so the path is not closed for good, and the allowance-credit path has no round gate.
- Ruled out: The same code's uninitialized implementation (zero owner, signer and funds) was settled as its own row; this card covers the live proxy.

### Questions

- Which project runs this sale is not established: the owner and the signer are both plain externally owned accounts, and no event logs were read.
- The total of users' recorded investments is not readable without event logs: the signer's direct recording path does not touch the raised-funds counter.
- What the fourth signature-taking function (0x5eb7d946) verifies was not settled from the bytecode; a dummy call reverts empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
