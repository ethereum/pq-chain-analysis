---
id: contract-68fae3f4-rotate-signer-before-migrating
format: 2
title: Payment signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Payouts stop once the payment signer moves to real code; the admin can set a new signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  code: bytecode
  code_url: https://etherscan.io/address/0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 3445
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new payment signer with setPaymentSigner before the current signer's account takes real code.
evidence_level: bytecode
checks:
- id: sel-pay
  bytecode: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  has: 6314fefff4
  says: the dispatcher routes selector 0x14fefff4, the signed payout function
  for:
  - what
- id: sel-setter
  selector: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  fn: setPaymentSigner(address)
  says: setPaymentSigner is in the code
  for:
  - action
- id: cmp
  bytecode: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  has: ffffffffffffffffffffffff16610a31828661237b565b73ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared for equality with the value read from slot 4
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  has: 602081039080840390855afa
  says: the ecrecover precompile is called with all remaining gas
  for:
  - what
- id: no1271
  selector: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: no ERC-1271 call selector in the code
  for:
  - evidence-1
  - what
- id: signer
  storage: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  slot: '0x4'
  is: '0x000000000000000000000000fa0cd556a0e750a6b71ea9675ab16fb94b148ab4'
  says: the stored payment signer
  for:
  - justification
  - what
- id: signer-code
  code: '0xfa0cd556a0e750a6b71ea9675ab16fb94b148ab4'
  is: empty
  says: the payment signer has no code yet
  for:
  - notes
- id: admin
  call: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x0eF15aD4963D39cEAf4DA3d07371D7e1218C06E2'
  says: the admin role's member
  for:
  - action
  - evidence-2
- id: hasrole
  call: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: the admin role has one member
  for:
  - evidence-2
- id: admin-code
  code: '0x0ef15ad4963d39ceaf4da3d07371d7e1218c06e2'
  is: empty
  says: the admin is an account without code
  for:
  - notes
- id: admin-nonce
  nonce: '0x0ef15ad4963d39ceaf4da3d07371d7e1218c06e2'
  is: 26
  says: the admin has sent transactions
  for:
  - notes
- id: setter-ok
  call: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  data: '0x85e88408000000000000000000000000fa0cd556a0e750a6b71ea9675ab16fb94b148ab4'
  from: '0x0ef15ad4963d39ceaf4da3d07371d7e1218c06e2'
  is: 0x
  says: the admin can call setPaymentSigner
  for:
  - action
  - evidence-2
  - justification
- id: setter-other
  call: '0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3'
  data: '0x85e88408000000000000000000000000fa0cd556a0e750a6b71ea9675ab16fb94b148ab4'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts: true
  says: another account cannot call setPaymentSigner
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-68fae3f4, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified payout contract: ETH and token payouts need a request signed by the payment signer
    in slot 4 (no ERC-1271, all gas); the admin (live key account) can replace it with setPaymentSigner, which also
    voids any unused signed claim with nobody migrating, so a notice, not PQ-15. Re-rated from LOW to INFORMATIONAL
    PQ-17. The signer has never sent a transaction; no calls in 90 days; holds about $3.4k (whose open; the admin
    can move tokens by arbitraryCall). Stays a candidate (bytecode only). The refuter agreed.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass and back the claims: payouts require ecrecover to equal the stored signer in slot 4 (no ERC-1271 path), and a live admin with no code can rotate the signer through setPaymentSigner. PQ-17 migration notice, INFORMATIONAL, with impact liveness, follows the rules."
  claims: "5bd64e705f61a60796e2c69ca2f04f58e1a57f33cd4d48456eb5cd7d7f51d930"
related: []
---

## What happens

This contract pays out ETH and tokens when a request carries an ECDSA signature by its stored payment signer. If that signer's account takes real code, its signatures stop counting and payouts stop; an EIP-7702 delegation keeps working.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x68fae3f4a152fbe8ce625918f5d41a20ea5b3cf3#code) compares the recovered address with the stored payment signer, with no ERC-1271 path.
- The [admin account](https://etherscan.io/address/0x0ef15ad4963d39ceaf4da3d07371d7e1218c06e2) holds the role that may call setPaymentSigner.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode and a decompiler. Function 0x14fefff4(address,(address,address,uint256)[],bytes) requires the payment signer (slot 4) to be set, requires the id not used (mapping at slot 5), recovers the signature with OpenZeppelin ECDSA (precompile called with all gas, pc 0x3034), and requires the result to equal slot 4 (pc 0xa1b-0xa48). It then marks the id used and pays each entry: ETH by transfer, tokens by SafeERC20. setPaymentSigner (0x85e88408) writes slot 4 and requires DEFAULT_ADMIN_ROLE; the only member of that role at the block is an account with no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the selector 0x1626ba7e is absent and the recovered address goes straight to an equality check.
- Ruled out: a fixed gas amount for the recovery: the precompile call takes GAS (all remaining gas).
- Ruled out: an unset or contract signer: slot 4 holds an address with no code.
- Ruled out: a dead admin: the role's one member has no code and has sent 26 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
