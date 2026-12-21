---
id: contract-8f249cda-signed-shortcut-lost
format: 2
title: Vault share holders whose accounts take real code lose permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed permit stops for holders with real code; a direct approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  code: bytecode
  code_url: https://etherscan.io/address/0x8f249cda053070fdb135d87e25a89dfbc8785f1d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x71e7d05be74ff748c45402c06a941c822d756dc5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to set allowances with approve, not permit, once their accounts run real code.
evidence_level: bytecode
checks:
- id: permit-ok
  call: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  data: '0xd505accf000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bb3fe9c5ef8ca6b867e0c5dd9398233bfc359772c042c6e81821da0f40c6d8a215359bc5133505f9f84a787b5f13116145e4c837a9d1516bf12a1b523312f2e42'
  is: 0x
  says: 'a permit signed by a fresh key for its own address succeeds at the block: the signed path is open'
  for:
  - what
- id: permit-bad
  call: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bb3fe9c5ef8ca6b867e0c5dd9398233bfc359772c042c6e81821da0f40c6d8a215359bc5133505f9f84a787b5f13116145e4c837a9d1516bf12a1b523312f2e42'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature with another owner named reverts: the recovered signer must equal the owner'
  for:
  - action
  - evidence-1
  - justification
- id: permit-sel
  selector: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - notes
- id: typehash
  bytecode: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the standard EIP-2612 permit typehash
  for:
  - notes
- id: revstr
  bytecode: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  has: 45524332305065726d69743a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text ERC20Permit: invalid signature'
  for:
  - evidence-1
- id: ecrec
  bytecode: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  has: 5b600060018686868660405160008152602001604052604051808581526020018460ff1681526020018381526020018281526020019450505050506020604051602081039080840390855afa
  says: the code calls address 1 (the ecrecover precompile) with the hash, v, r and s, passing all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  fn: isValidSignature(bytes32,bytes)
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  fn: isValidSignature(bytes,bytes)
  for:
  - evidence-1
  - what
- id: approve
  call: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x71e7d05be74ff748c45402c06a941c822d756dc5'
  is: true
  says: approve sets an allowance for its caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token0
  call: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  fn: token0()(address)
  is: '0xae78736cd615f374d3085123a210448e74fc6393'
  says: the vault's first token is rETH
  for:
  - what
- id: token1
  call: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the vault's second token is WETH
  for:
  - what
- id: owner
  call: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  fn: owner()(address)
  is: '0x71e7d05be74ff748c45402c06a941c822d756dc5'
  says: the vault's owner
  for:
  - what
- id: supply
  call: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  fn: totalSupply()(uint256)
  is: '38552377487646'
  says: the shares outstanding at the block
  for:
  - what
- id: ownerbal
  call: '0x8f249cda053070fdb135d87e25a89dfbc8785f1d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x71e7d05be74ff748c45402c06a941c822d756dc5'
  is: '38552377487646'
  says: the owner holds all outstanding shares
  for:
  - what
- id: ownercode
  code: '0x71e7d05be74ff748c45402c06a941c822d756dc5'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner's account is an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8f249cda, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Unverified rETH/WETH vault share token: permit accepts only ECDSA, no ERC-1271; a holder whose account
    takes real code loses permit and keeps approve. INFORMATIONAL PQ-19 candidate; live. Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok succeeds and permit-bad reverts with ERC20Permit: invalid signature (path open); no 1271 selectors; approve from the owner returns true, so the direct path remains"
  claims: "d5038be969a7641ef4ac0ab2fd11c002ed604a471f1c0443c7e8bc84a605c9e6"
related: []
---

## What happens

This rETH and WETH vault issues share tokens that holders can approve by a signed permit or by a direct approve call. Permit works at this date and has no path for holders whose accounts take real code; an EIP-7702 delegation keeps working. Its owner holds all the shares.

## Evidence

- [permit](https://etherscan.io/address/0x8f249cda053070fdb135d87e25a89dfbc8785f1d#code) recovers the signer with ecrecover and reverts unless it equals the owner named in the call; the code has no ERC-1271 call.
- [approve](https://etherscan.io/address/0x8f249cda053070fdb135d87e25a89dfbc8785f1d#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The code is not verified. It exposes the EIP-2612 permit selector and holds the standard permit typehash and the revert text 'ERC20Permit: invalid signature'. permit calls the ecrecover precompile (address 1), passing all remaining gas, and reverts with that text when the recovered address is not the owner argument. A permit signed by a fresh key succeeds in a call at block 26,438,999, so the path is open; a signature that does not match the named owner reverts. approve sets the caller's allowance with no signature and returns true for the owner. totalSupply equals the owner's share balance. The owner's account holds an EIP-7702 delegation, which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: neither the final selector 0x1626ba7e nor the legacy 0x20c13b0b is in the code.
- Ruled out: a fixed gas amount: the precompile call passes all remaining gas (GAS before STATICCALL).
- Ruled out: a holder already broken today: the owner's account is an EIP-7702 delegation, which still recovers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
