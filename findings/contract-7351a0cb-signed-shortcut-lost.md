---
id: contract-7351a0cb-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  code: bytecode
  code_url: https://etherscan.io/address/0x7351a0cb199d280fbf06748129c3c34fa9d66112#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: bytecode
checks:
- id: code
  code: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  is: contract
  bytes: 9417
  says: the address holds contract code of 9,417 bytes
  for:
  - notes
- id: permit
  selector: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches the EIP-2612 permit function
  for:
  - what
- id: approve
  selector: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  fn: approve(address,uint256)
  says: the code dispatches the direct approve function
  for:
  - evidence-2
  - what
- id: no1271
  bytecode: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271-legacy
  bytecode: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: permit hashes the standard EIP-2612 Permit typehash
  for:
  - what
- id: ecrecover
  bytecode: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  has: 5f6001888888886040515f81526020016040526040516116c494939291906123c3565b6020604051602081039080840390855afa15
  says: the digest is recovered by a static call to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-cmp
  bytecode: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614610a9857808a6040517f4b800e46
  says: permit reverts with ERC2612InvalidSigner unless the recovered address equals the owner argument
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-caller
  bytecode: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  has: 5b5f806105b5610be0565b90506105c2818585610be756
  says: approve passes the sender helper's result as owner to the internal approve
  for:
  - action
  - evidence-2
  - justification
  - what
- id: msg-sender
  bytecode: '0x7351a0cb199d280fbf06748129c3c34fa9d66112'
  has: 5b5f33905090565b610bf4838383600161123256
  says: the sender helper returns CALLER, beside the internal approve permit also calls
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7351a0cb, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token, read from its bytes: permit recovers with ECDSA and must match the owner, beside
    approve for the caller; no ERC-1271 path. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; a
    candidate at bytecode level. The refuter agreed; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytes show permit recovering with ECDSA and comparing with the holder (ecrecover, signer-cmp), no ERC-1271 (no1271); approve for the caller (approve-caller)"
  claims: "dd07cd65b47ff43387c64a908ea267e5bfa7ffe0ae3a14d9b0b170ea8fd5dd01"
related: []
---

## What happens

This token's permit sets a holder's allowance from an EIP-712 signature checked with ECDSA against the holder named in the call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- The [contract code](https://etherscan.io/address/0x7351a0cb199d280fbf06748129c3c34fa9d66112#code) recovers the permit signer with ECDSA and reverts unless it is the holder; it has no ERC-1271 check.
- The same [contract code](https://etherscan.io/address/0x7351a0cb199d280fbf06748129c3c34fa9d66112#code) has approve, which sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The code is unverified; this reading is from the runtime bytecode at the block, disassembled offline. permit (selector d505accf, body at 0x096a) reverts with ERC2612ExpiredSignature past the deadline, hashes the Permit typehash with the owner's next nonce, builds the EIP-712 digest and recovers it through a STATICCALL to precompile 0x01 that forwards all gas (0x16a2-0x16d5). At 0x0a27-0x0a5f it compares the recovered address with the owner argument and reverts with ERC2612InvalidSigner (4b800e46) on a mismatch, else calls the internal approve at 0x0be7. approve (095ea7b3) takes the owner from CALLER (0x0be0) and calls the same internal approve. The internal approve (0x1232) writes the allowance and emits Approval with no pause check; the pause check (EnforcedPause) is reached only from pause() and the transfer hook, so a pause does not gate permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither the final selector 1626ba7e nor the legacy 20c13b0b is in the code.
- Ruled out: a fixed gas amount on the recovery: the STATICCALL to the precompile forwards all remaining gas (GAS before STATICCALL at 0x16d4).
- Ruled out: a pause guarding permit or approve: the internal approve at 0x1232 never reaches the pause check, which only pause() and the transfer hook call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
