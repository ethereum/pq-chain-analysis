---
id: contract-2c5dd9b1-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose permit and signed delegation
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb501f0a0076e3507a7b7287627df21fe3c490128'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Tell holders that permit and delegateBySig stop once their account takes real code; direct approve and delegate
  keep working.
evidence_level: bytecode
checks:
- id: symbol
  call: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  fn: symbol()(string)
  is: anti
  says: the token's symbol is anti
  for:
  - what
- id: supply
  call: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  fn: totalSupply()(uint256)
  is: '3000000000000000000000000000'
  says: 'the token has a supply at this address: it is in use here'
  for:
  - whose
- id: owner-bal
  call: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb501f0a0076e3507a7b7287627df21fe3c490128'
  is: '0'
  says: the owner holds none of the supply; it is held by others
  for:
  - whose
- id: permit-fn
  selector: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: bysig-fn
  selector: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-ok
  call: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb9226600000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b773d60ed66a919c87c28a38d4511d3f0c8e5234705f5228149bc41caf8d3c04b0786a94b33fff1e29165808e9aa09153f47f069d91c01cee5802f6b33a01c4d4'
  is: 0x
  says: a permit signed by the owner's own ECDSA key succeeds
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  data: '0xd505accf00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c800000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b773d60ed66a919c87c28a38d4511d3f0c8e5234705f5228149bc41caf8d3c04b0786a94b33fff1e29165808e9aa09153f47f069d91c01cee5802f6b33a01c4d4'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: the recovered signer must equal the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: bysig-ok
  call: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  data: '0xc3cda52000000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000000ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001cf4cbdd8a7314cffb1eaf921df447ff0b2094e15308f39d4278ab7510a581d9824b9a1855ba59a074d355dd29cbb2069f64e0dc3fc03557d1f9a913623cf58e1c'
  is: 0x
  says: delegateBySig with a holder's ECDSA signature succeeds
  for:
  - evidence-2
  - what
- id: approve-direct
  call: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  data: '0x095ea7b300000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c80000000000000000000000000000000000000000000000000000000000000001'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: approve from the holder succeeds without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: delegate-direct
  call: '0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c'
  data: '0x5c19a95c00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  from: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: delegate from the holder succeeds without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2c5dd9b1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ''anti'' (Antillean Taino Token): permit and delegateBySig accept only an ECDSA signature
    that recovers to the holder (a test-key signature passes, a wrong owner reverts with ''ERC20Permit: invalid
    signature''), with no ERC-1271 selector; direct approve and delegate do the same without a signature. A holder
    whose account takes real code loses only the signed way. Re-rated LOW to INFORMATIONAL PQ-19; a candidate on
    bytecode evidence. Refuter agreed; no corrections.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: permit and delegateBySig succeed with the holder's ECDSA signature and permit reverts for another signer; no ERC-1271 selectors; direct approve and delegate succeed without a signature. Candidate on bytecode; INFORMATIONAL PQ-19 fits."
  claims: "289043dc75acceaa0711b2090e3d69e099792b6270e3e3ff36e69f7daca0707f"
related: []
---

## What happens

The anti token lets a holder approve a spender and delegate its votes with an ECDSA signature, or with direct approve and delegate calls. A holder whose account takes real code can no longer use permit and delegateBySig; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c#code) accepts a holder's ECDSA signature and reverts with "invalid signature" when the signer is not the holder; the code never asks the holder's account.
- [delegateBySig](https://etherscan.io/address/0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c#code) accepts a holder's ECDSA signature to delegate votes.
- [approve and delegate](https://etherscan.io/address/0x2c5dd9b1442e68f47a181d9c5d5ee7a80a1bcc9c#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The code is unverified; its selectors show an ERC20 with permit (0xd505accf), delegateBySig (0xc3cda520), approve, delegate (0x5c19a95c), snapshots, pause, burn and a flash-loan callback. The domain separator equals the EIP-712 hash of name 'Antillean Taino Token', version 1, chain 1 and this address, as in OpenZeppelin's ERC20Permit. A permit signed by a test key for its own address succeeds in a call at the block; the same signature with another owner reverts with 'ERC20Permit: invalid signature', so the recovered signer must equal the owner argument. delegateBySig with a signature of a test key succeeds. approve and delegate called from the holder succeed without a signature. Neither ERC-1271 selector is in the code, so an account with real code cannot sign here under EIP-8151.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a rated gas issue: the scanner found one recovery and no constant gas amount (ec_gas_const empty), and no replay is listed.
- Ruled out: an owner-only signed path: the owner holds no tokens, and the signer is the holder named in the call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
