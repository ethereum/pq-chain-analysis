---
id: contract-2d5c2753-rotate-signer-before-migrating
format: 2
title: Claim signatures fail if this sale contract's admin moves to real code
status: candidate
severity: INFORMATIONAL
justification: Signed claims stop once the admin key moves to real code; the admin can still name a new key directly.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  code: bytecode
  code_url: https://etherscan.io/address/0x2d5c2753288340726c7fd95c8b8d5236c64528e8#code
  copies: 5
  family: 9f80567b9a460e68ccb24e8da7b6aec7
  upgradeable: 'no'
  admin: '0x38ee581a22016d3ca7dd0a21ab63d1d5b91c81db'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Name a plain key as admin with setAdm before moving the admin account to real code.
evidence_level: bytecode
checks:
- id: claim-fn
  selector: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  fn: claimTokens(uint256,bytes)
  says: the code has claimTokens, the signed claim
  for:
  - what
- id: refund-fn
  selector: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  fn: refund(uint256,bytes)
  says: the code has refund, the signed refund
  for:
  - what
- id: recover
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the signature is recovered by a call to the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: sig-admin
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 5b6001600160a01b03161461046757
  says: the recovered address is compared with the value loaded from slot 0 before the claim continues
  for:
  - evidence-1
  - justification
  - what
- id: sig-admin-refund
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 5b6001600160a01b03161461085b57
  says: the refund compares the recovered address with the value loaded from slot 0 in the same way
  for:
  - what
- id: wrong-sig
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 77726f6e67207369676e6174757265
  says: the code holds the revert text 'wrong signature'
  for:
  - evidence-1
- id: admin-slot
  storage: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  slot: '0x0'
  is: '0x00000000000000000000000038ee581a22016d3ca7dd0a21ab63d1d5b91c81db'
  says: slot 0 holds the admin address
  for:
  - action
  - evidence-1
  - what
- id: admin-eoa
  code: '0x38ee581a22016d3ca7dd0a21ab63d1d5b91c81db'
  is: empty
  says: the admin is an account without code
  for:
  - action
- id: admin-live
  nonce: '0x38ee581a22016d3ca7dd0a21ab63d1d5b91c81db'
  is: 33
  says: the admin account has sent 33 transactions
  for:
  - action
- id: setadm-guard
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 5b6000546001600160a01b03163314610a8e57
  says: setAdm requires the caller to be the admin in slot 0
  for:
  - action
  - evidence-2
  - justification
- id: setadm-store
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 5b600080546001600160a01b0319166001600160a01b0392909216919091179055
  says: setAdm writes the new address into slot 0
  for:
  - action
  - evidence-2
  - justification
- id: init-gate
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 5b600b5460ff1615156001146105cb57
  says: the claim requires the flag in slot 11 to be set
  for:
  - what
- id: init-slot
  storage: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the flag in slot 11 is not set
  for:
  - what
- id: config-sets-init
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 5b600b5460ff16610b7f57600b805460ff191660011790555b
  says: setConfig sets the flag in slot 11
  for:
  - what
- id: setconfig-guard
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 5b6000546001600160a01b03163314610b6757
  says: setConfig requires the caller to be the admin
  for:
  - what
- id: ido-bal
  call: '0xa16a609ff4e1a15b6ccb469e7a5dd14e89305283'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  is: '0'
  says: the contract holds none of the sale token
  for:
  - what
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  is: '0'
  says: the contract holds no USDT
  for:
  - what
- id: no-1271
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x2d5c2753288340726c7fd95c8b8d5236c64528e8'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2d5c2753, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified token-sale contract: claims and refunds need a signature recovering to the stored
    admin (slot 0, live EOA), no ERC-1271; setAdm replaces it. Both paths idle (start flag unset, refund window
    ended at block 15,506,623) but the admin can reopen them with setConfig. PQ-17, INFORMATIONAL (re-rated from
    LOW), candidate on bytecode. Refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass at block 26438999; disassembly shows claimTokens and refund compare the ecrecover result with SLOAD 0 (admin), and setAdm/setConfig are admin-only and caller-checked."
  claims: "e831a5cd6cdf3d7f68d9a9d21f3322d9eb3a7a6b15afdc64537d159d888f1c91"
related: []
---

## What happens

This sale contract pays claims and refunds only on a signature that recovers to its stored admin. If the admin account takes real code, those signatures stop matching; an EIP-7702 delegation still works. Both are idle: never initialized, no tokens held, but the admin can reopen them.

## Evidence

- The [contract code](https://etherscan.io/address/0x2d5c2753288340726c7fd95c8b8d5236c64528e8#code) compares the recovered signer with the admin in storage and reverts with "wrong signature" otherwise.
- The [contract code](https://etherscan.io/address/0x2d5c2753288340726c7fd95c8b8d5236c64528e8#code) lets the admin replace the admin address with setAdm.

## Reviewer notes

### Mechanism

claimTokens(uint256,bytes) and refund(uint256,bytes) hash the caller, the amount and this address with the eth_sign prefix, recover the signer by a STATICCALL to the ecrecover precompile with all remaining gas, and require it to equal slot 0 (admin), else revert 'wrong signature'. There is no ERC-1271 path. Both paths also require slot 11 (the init flag) to be 1 and the contract to hold the amount (SPUME for claims, USDT for refunds); refunds also require block.number below refundBlockNumber (slot 9, 15,506,623). At the block slot 11 is 0 and both balances are 0, so both paths are idle. setConfig (admin only) sets slot 11 to 1 and can reset the tokens, slot 9 and claimStartAt, so the admin can reopen them. setAdm (admin only, nonzero) writes slot 0. The admin is an EOA with nonce 33. Because setAdm checks the caller, an admin that moves to real code can still call it and name a new ECDSA key afterwards; until then, signed claims and refunds fail. emergencyWithdraw is admin only.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the code.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL forwards GAS.
- Ruled out: a path closed for good: the admin is a live EOA (nonce 33) and setConfig can set the init flag and the refund window again.
- Ruled out: a proxy or implementation: the scaffold read no proxy slots and no DELEGATECALL; this address is a standalone contract with its own state.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
