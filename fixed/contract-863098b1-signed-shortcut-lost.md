---
id: contract-863098b1-signed-shortcut-lost
format: 2
title: PSO token holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and that holder can still call approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x863098b1401d9672b153fbd494cce7f10824a1c0'
  code: bytecode
  code_url: https://etherscan.io/address/0x863098b1401d9672b153fbd494cce7f10824a1c0#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Call approve directly instead of signing a permit before moving your account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x863098b1401d9672b153fbd494cce7f10824a1c0'
  fn: name()(string)
  is: Paper Stock Options
  says: the token's name on chain is Paper Stock Options
  for:
  - what
- id: recover
  bytecode: '0x863098b1401d9672b153fbd494cce7f10824a1c0'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: invalid-signer
  bytecode: '0x863098b1401d9672b153fbd494cce7f10824a1c0'
  has: 6325c0072360e11b
  says: the code reverts with ERC2612InvalidSigner (0x4b800e46) when the recovered address is not the owner
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x863098b1401d9672b153fbd494cce7f10824a1c0'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c32abc98253af96d564104e00be1e2deb06de780e69b321f95bf05076c7c233c61dd81fdfa9705f8b0e846311af6928ac51936d4de755fa5a8f6349a6805a363a'
  is: 0x
  says: a permit signed by the owner's own key (a test key) succeeds at the block
  for:
  - what
  - whose
- id: permit-wrong
  call: '0x863098b1401d9672b153fbd494cce7f10824a1c0'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001c32abc98253af96d564104e00be1e2deb06de780e69b321f95bf05076c7c233c61dd81fdfa9705f8b0e846311af6928ac51936d4de755fa5a8f6349a6805a363a'
  reverts_with: '0x4b800e46'
  says: 'the same signature with another owner reverts with ERC2612InvalidSigner: the recovered address must equal
    the owner'
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x863098b1401d9672b153fbd494cce7f10824a1c0'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector, so an owner with code is never asked
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  call: '0x863098b1401d9672b153fbd494cce7f10824a1c0'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: approve called directly by a holder succeeds with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: approve-path
  bytecode: '0x863098b1401d9672b153fbd494cce7f10824a1c0'
  has: 6024359033610ddc56
  says: approve passes the caller as owner to the same internal approval routine (0x0ddc) that permit uses
  for:
  - action
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-863098b1, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-85, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Paper Stock Options (PSO) token: permit accepts a signature only when ECDSA recovers
    the named owner, with no ERC-1271 path; approve stays open directly and an EIP-7702 delegation keeps permit
    working. A migration notice: re-rated from the study''s LOW to INFORMATIONAL (PQ-19). Refuter agreed. Candidate
    on bytecode evidence.'
- who: "reader-85"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "2f726c4229bf083252f8519f4fe2ab71958cf6561ca8d8b92cb5a8025295a564"
related: []
---

## What happens

The Paper Stock Options (PSO) token sets an allowance by permit when the ECDSA signature recovers to the owner named in the call; holders can also call approve. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it working.

## Evidence

- [permit](https://etherscan.io/address/0x863098b1401d9672b153fbd494cce7f10824a1c0#code) recovers the signer with ecrecover and reverts unless it is the owner; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0x863098b1401d9672b153fbd494cce7f10824a1c0#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code, 4,026 bytes. permit (0xd505accf) checks the deadline, increments nonces[owner] (slot 7 mapping), builds the EIP-712 Permit struct hash with the domain separator (name Paper Stock Options, version 1, chain 1, this address), and calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL). If the recovered address differs from the owner argument it reverts with ERC2612InvalidSigner (0x4b800e46, pushed as 0x25c00723 shifted by one bit); otherwise it jumps to the internal _approve at 0x0ddc, which writes allowance[owner][spender] and emits Approval. approve (0x095ea7b3) jumps to the same _approve with the caller as owner. A simulated permit signed by a test key succeeds at the block; the same signature with another owner reverts with ERC2612InvalidSigner naming the recovered address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the ERC-1271 selector is absent from the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: a signature rechecked later: permit sets the allowance at once; nothing stores or re-verifies the signature.
- Ruled out: a proxy or upgrade path: the tool read no proxy; the code is not upgradeable.
- Ruled out: the launch trading limit (limitsActive) is off at the block and does not touch permit or approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
