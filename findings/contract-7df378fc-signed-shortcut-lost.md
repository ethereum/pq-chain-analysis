---
id: contract-7df378fc-signed-shortcut-lost
format: 2
title: WETH-USDT Pizza LP holders with real code lose permit; approve still works
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open and nothing is
  locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  code: bytecode
  code_url: https://etherscan.io/address/0x7df378fc1d6a5c0e5907969221bc0dd737f0c073#code
  copies: 2
  family: d0f95764ff51e5d05029b06a5ec8d40a
  upgradeable: 'no'
value:
  usd: 44
  whose: users
  basis: held
activity:
  txs_90d: 51
impact: liveness
action: Before moving an account to real code, set allowances for this LP token with approve instead of permit.
evidence_level: bytecode
checks:
- id: factory
  call: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  fn: factory()(address)
  is: '0xB05803cAE7B20Aa280EecBF02091A6B0421A81Ec'
  says: the pair's factory is 0xb058...81ec
  for:
  - evidence-2
- id: getpair
  call: '0xb05803cae7b20aa280eecbf02091a6b0421a81ec'
  fn: getPair(address,address)(address)
  args:
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x7dF378fC1d6a5c0E5907969221bC0Dd737F0C073'
  says: the factory's pair for WETH and USDT is this address
  for:
  - evidence-2
  - what
- id: permit-sel
  selector: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code exposes permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  fn: approve(address,uint256)
  says: the runtime code exposes approve
  for:
  - what
- id: burn-sel
  selector: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  fn: burn(address)
  says: the runtime code exposes burn, through which LP holders redeem the reserves
  for:
  - whose
- id: revert-str
  bytecode: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  has: 50697a7a613a20494e56414c49445f5349474e4154555245
  says: 'the runtime code holds the permit revert string ''Pizza: INVALID_SIGNATURE'''
  for:
  - evidence-1
- id: no1271
  bytecode: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  has: 1626ba7e
  absent: true
  says: the runtime code does not contain the ERC-1271 isValidSignature selector
  for:
  - what
- id: no-owner
  selector: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  fn: owner()
  absent: true
  says: the runtime code has no owner() function
  for:
  - what
- id: no-pause
  selector: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  fn: paused()
  absent: true
  says: the runtime code has no paused() function
  for:
  - what
- id: permit-ok
  call: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  data: '0xd505accf0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c7ea7c4b5e75960755b2044a9196755ff408f571775fba921b68e2c00c05ae0647996785495d436643d9227cb9d6c7b6371778f46ac982e94fa6540342d50948e'
  is: 0x
  says: 'a permit signed with ECDSA by the key of 0x7e5f...5bdf for its own address succeeds at the block: the signed
    path is live'
  for:
  - evidence-1
  - justification
  - what
- id: permit-bad
  call: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  data: '0xd505accf0000000000000000000000000000000000000000000000000000000000001234000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001c7ea7c4b5e75960755b2044a9196755ff408f571775fba921b68e2c00c05ae0647996785495d436643d9227cb9d6c7b6371778f46ac982e94fa6540342d50948e'
  reverts_with: 'Pizza: INVALID_SIGNATURE'
  says: 'the same signature with another owner named reverts: permit accepts only a recovered address equal to the
    owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '1'
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: 'true'
  says: approve sets an allowance for the caller without a signature
  for:
  - action
  - justification
  - what
- id: reserves
  call: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '12084774121749694'
  - '21919604'
  - '1794760223'
  says: the pool's reserves are 12084774121749694 wei of WETH and 21919604 units of USDT
  for:
  - whose
- id: weth-bal
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  is: '12084774121749694'
  says: the pair holds 12084774121749694 wei of WETH
  for:
  - whose
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  is: '21919604'
  says: the pair holds 21919604 units of USDT
  for:
  - whose
- id: supply
  call: '0x7df378fc1d6a5c0e5907969221bc0dd737f0c073'
  fn: totalSupply()(uint256)
  is: '509882339368'
  says: LP tokens are outstanding at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-7df378fc, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agreed from bytecode: candidate INFORMATIONAL PQ-19; Pizza LP pair, permit live beside approve.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ok succeeds and permit-bad reverts 'Pizza: INVALID_SIGNATURE' at the block, approve-call returns true, no 1271/owner/paused selector: permit is live beside approve"
  claims: "e77f5d8b035907d751fd2125ce8ec14815f0681a11970be258d16d288b85b08c"
related: []
---

## What happens

This WETH-USDT pool's LP token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. Permit has no pause or owner switch and is live at the block. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- The [runtime code](https://etherscan.io/address/0x7df378fc1d6a5c0e5907969221bc0dd737f0c073#code) has permit, which reverts with 'Pizza: INVALID_SIGNATURE' unless the recovered address is the owner named.
- The [factory](https://etherscan.io/address/0xb05803cae7b20aa280eecbf02091a6b0421a81ec#readContract) maps WETH and USDT to this address.

## Reviewer notes

### Mechanism

No verified source exists for this address or its factory (Etherscan and Sourcify, 2026-12-12); the code was read from the runtime bytecode and a decompilation, and its behaviour confirmed by calls at the block. It is a Uniswap V2 style pair named 'Pizza LP' (PZL) for WETH and USDT; factory() returns 0xb058...81ec, whose getPair(WETH, USDT) returns this address. permit checks the signer-chosen deadline, builds the EIP-712 digest from DOMAIN_SEPARATOR and PERMIT_TYPEHASH, recovers it with the ecrecover precompile (gas taken from GAS, not a constant) and requires the recovered address to be non-zero and equal to owner, else it reverts 'Pizza: INVALID_SIGNATURE'. A permit signed by a fresh key for its own address succeeds in eth_call at the block; the same signature with another owner reverts with that string. approve sets the allowance for msg.sender without a signature (eth_call returns true). The code has no owner, pause or ERC-1271 selector, so the signed path is live and nothing can close it.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no 0x1626ba7e selector, and permit compares only the recovered address with owner.
- Ruled out: a rated finding: permit is checked in the same call that uses it, nobody holds a signature checked later, and the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount.
- Ruled out: a pause or admin switch: no owner() or paused() selector in the runtime code; the only guards on permit are the signer's deadline and nonce.
- Ruled out: the other address of this code family is a separate row and is not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
