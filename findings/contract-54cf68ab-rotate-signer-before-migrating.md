---
id: contract-54cf68ab-rotate-signer-before-migrating
format: 2
title: Deposits stop if the admin signer moves to real code before rotating
status: candidate
severity: INFORMATIONAL
justification: Works until the admin account moves to real code; the owner can name a new admin first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  code: bytecode
  code_url: https://etherscan.io/address/0x54cf68ab8f68813f2a2df20af72d19c44485a0b2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x019cf4eeef0fabd3fda6ec546925c8882bf75e61'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 23
impact: liveness
action: Name a new admin key with setAdmin before moving the admin account to real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  is: contract
  bytes: 8935
  says: the address holds 8,935 bytes of contract code
  for:
  - evidence-1
- id: seldep
  selector: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  fn: depositWithFee(uint256,uint256,uint32,bytes32,address,bytes32,uint256,uint32,bytes)
  says: the dispatcher has the deposit function (selector 0x1301babd)
  for:
  - what
- id: selset
  selector: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  fn: setAdmin(address)
  says: the dispatcher has setAdmin(address)
  for:
  - evidence-2
- id: ecdsa
  bytecode: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  has: 7f7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0
  says: the code carries ECDSA's upper bound on s, used by the recovery
  for:
  - evidence-1
  - what
- id: gas
  bytecode: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  has: 5afa158015
  says: the STATICCALL to the precompile passes all remaining gas
  for:
  - notes
- id: cmp
  bytecode: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  has: 610ec9565b905060055f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: after hashing and recovery, the recovered address is compared with the admin in storage slot 5
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  has: 1626ba7e
  absent: true
  says: the code never calls ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: no1271shift
  bytecode: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  has: 0b135d3f
  absent: true
  says: nor the shifted form of the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: setadmin
  bytecode: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  has: 5b610711610c8c565b5f73ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff160361077f576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161077690611f17565b60405180910390fd5b8060055f6101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: setAdmin runs the owner check, refuses the zero address and writes the new admin to slot 5
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  bytecode: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  has: 5b610c94610fe7565b73ffffffffffffffffffffffffffffffffffffffff16610cb261089e565b73ffffffffffffffffffffffffffffffffffffffff1614610d1157610cd5610fe7565b6040517f118cdaa7
  says: the owner check reverts with OwnableUnauthorizedAccount unless the caller is the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  bytecode: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  has: 5b60055f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161461095457
  says: the fee withdrawal runs only for a direct call from the admin
  for:
  - whose
- id: admin
  call: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  fn: admin()(address)
  is: '0x1d7cf4e159c0e552d12594d92e2ae110e2120027'
  says: the admin whose signature each deposit needs
  for:
  - action
  - what
- id: owner
  call: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  fn: owner()(address)
  is: '0x019cf4eeef0fabd3fda6ec546925c8882bf75e61'
  says: the owner that can call setAdmin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x1d7cf4e159c0e552d12594d92e2ae110e2120027'
  is: empty
  says: the admin account has no code, so its signatures recover today
  for:
  - what
- id: messenger
  call: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  fn: tokenMessenger()(address)
  is: '0x28b5a0e9c621a5badaa536219b3a228c8168cf5d'
  says: deposits go to this token messenger
  for:
  - notes
- id: minter
  call: '0x28b5a0e9c621a5badaa536219b3a228c8168cf5d'
  fn: localMinter()(address)
  is: '0xfd78ee919681417d192449715b2594ab58f5d002'
  says: the minter the token messenger burns through
  for:
  - notes
- id: paused
  call: '0xfd78ee919681417d192449715b2594ab58f5d002'
  fn: paused()(bool)
  is: false
  says: the minter behind the token messenger is not paused
  for:
  - notes
- id: fee
  call: '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  fn: accumulatedFee()(uint256)
  is: 700078
  says: 'the fees kept for the admin: 700,078 USDC units'
  for:
  - whose
- id: bal
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x54cf68ab8f68813f2a2df20af72d19c44485a0b2'
  is: 700078
  says: the USDC the contract holds equals its accumulated fees
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-54cf68ab, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified deposit aggregator (bytecode evidence, candidate): depositWithFee accepts a deposit only
    with an ECDSA signature from the stored admin, which the owner replaces with setAdmin; no ERC-1271 path: PQ-17
    INFORMATIONAL. Live at block 26438999: admin has no code, the minter behind the messenger is not paused. whose
    operator: the USDC held equals the accumulated fee. Corrections: product names, versions and the transaction
    bullet dropped. Refuter agreed; card check accepted.'
- who: "reader-75"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: cmp/setadmin/onlyowner bytecode checks, admin() with empty code and owner() all pass: deposits recover the slot-5 admin with no ERC-1271 path, and the owner can rotate it via setAdmin"
  claims: "1326163e2fac28e8d421211783573d3ca1fe56f84416f4c085f730bd53dc2002"
related: []
---

## What happens

Each deposit through this contract needs an ECDSA signature from its stored admin key, and the admin account has no code today. If the admin moves its account to real code, deposits stop until the owner names a new admin; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x54cf68ab8f68813f2a2df20af72d19c44485a0b2#code) recovers the deposit signer with ECDSA and compares it with the stored admin; it has no ERC-1271 call.
- [setAdmin](https://etherscan.io/address/0x54cf68ab8f68813f2a2df20af72d19c44485a0b2#code) lets the owner replace the admin key.

## Reviewer notes

### Mechanism

Unverified code, read from bytecode. The deposit function (selector 0x1301babd) builds an EIP-712 hash, recovers the signer with ECDSA (the library's error selector and s-bound are in the code) and requires it to equal the admin in storage slot 5. On success it calls depositForBurn (0x8e0250ee) on the token messenger it stores. setAdmin runs the owner check, refuses the zero address and writes slot 5. The fee withdrawal runs only for a direct call from the admin. Guards read at the block: the admin and its code, the owner, the token messenger, and the pause flag of that messenger's local minter.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an admin with code: neither 0x1626ba7e nor its shifted form 0x0b135d3f is in the code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL passes GAS.
- Ruled out: a signed shortcut of the depositor: the recovered address is compared with the stored admin, not with the caller.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
