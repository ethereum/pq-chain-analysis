---
id: contract-b131e602-signed-shortcut-lost
format: 2
title: Brics-LP holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  code: bytecode
  code_url: https://etherscan.io/address/0xb131e60200fd30c740f7ffea270b28aa8f26a35a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell liquidity providers to call approve directly, not sign permits, once their accounts take real code.
evidence_level: bytecode
checks:
- id: permit-sig
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Brics: INVALID_SIGNATURE'
  says: permit with a signature that does not recover to the named holder reverts with INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: expired
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 0
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'Brics: EXPIRED'
  says: permit's only guard before the signature is the deadline
  for:
  - what
- id: compare
  bytecode: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  has: 6001600160a01b0381161580159061170a5750886001600160a01b0316816001600160a01b0316145b61175b57
  says: after the recovery the code requires the recovered address to be non-zero and equal to the owner argument,
    else it reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover-gas
  bytecode: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  has: 855afa158015
  says: the recovery is a STATICCALL given all remaining gas
  for:
  - notes
- id: permit-sel
  selector: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has a permit function
  for:
  - what
- id: approve
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve a spender by a direct call, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
- id: no-pause
  selector: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: paused()
  absent: true
  says: the code has no pause flag
  for:
  - what
- id: no-owner
  selector: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: owner()
  absent: true
  says: the code has no owner
  for:
  - notes
- id: no-transfer-owner
  selector: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: transferOwnership(address)
  absent: true
  says: the code has no ownership transfer
  for:
  - notes
- id: no-upgrade
  selector: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: no-proxy
  storage: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: token0
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: token0()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's first token is WETH
  for:
  - what
- id: token1
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: token1()(address)
  is: '0xd9b53431fe27ae9f04eb589f70b2987bc2251120'
  says: the pool's second token is the token at 0xd9b5…1120
  for:
  - what
- id: t1-name
  call: '0xd9b53431fe27ae9f04eb589f70b2987bc2251120'
  fn: name()(string)
  is: TEST 1
  says: the second token's name is TEST 1
  for:
  - what
- id: lp-sym
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: symbol()(string)
  is: Brics-LP
  says: the pool token's symbol is Brics-LP
  for:
  - notes
- id: supply
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: totalSupply()(uint256)
  is: 31622776601683793
  says: the pool token's supply is 31,622,776,601,683,793 units
  for:
  - notes
- id: locked-min
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: 1,000 units are at the zero address
  for:
  - notes
- id: holder-bal
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfd213c6deaf8ad70ddd3a3e7efe2dd518ef045c0'
  is: 31622776601682793
  says: one account holds every other unit
  for:
  - notes
- id: holder-code
  code: '0xfd213c6deaf8ad70ddd3a3e7efe2dd518ef045c0'
  is: empty
  says: that holder's account has no code
  for:
  - notes
- id: self-lp
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  is: 0
  says: the pool holds none of its own shares
  for:
  - notes
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  is: 999007985071
  says: the pool holds 999,007,985,071 wei of WETH
  for:
  - notes
- id: bal-t1
  call: '0xd9b53431fe27ae9f04eb589f70b2987bc2251120'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  is: 1001000000000000000000
  says: the pool holds 1,001 TEST 1 tokens (18 decimals)
  for:
  - notes
- id: reserves
  call: '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 999007985071
  - 1001000000000000000000
  - 1747086083
  says: the reserves equal the pool's balances
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb131e60200fd30c740f7ffea270b28aa8f26a35a'
  is: 0
  says: the pool holds no ETH
  for:
  - notes
- id: t1-dec
  call: '0xd9b53431fe27ae9f04eb589f70b2987bc2251120'
  fn: decimals()(uint8)
  is: 18
  says: the second token has 18 decimals
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b131e602, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, live path, direct approve remains; PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit reverts INVALID_SIGNATURE unless ecrecover equals owner (permit-sig, compare bytecode), approve works by direct call, no 1271 path, live: only deadline guard, no pause"
  claims: "45be46b2421f148e247fcd01530e2022cc5e6409dfcc7f99b4693da6f7e82ec1"
related: []
---

## What happens

This WETH and TEST 1 pool token lets holders approve spenders directly or by permit. Permit accepts only the holder's ECDSA signature: a holder whose account takes real code loses it, while approve and EIP-7702 delegations keep working. Permit is live and has no pause.

## Evidence

- [permit](https://etherscan.io/address/0xb131e60200fd30c740f7ffea270b28aa8f26a35a#code) reverts with INVALID_SIGNATURE unless the recovered address is the holder named in the call.
- [approve](https://etherscan.io/address/0xb131e60200fd30c740f7ffea270b28aa8f26a35a#code) takes no signature: a holder calls it from its own account.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 style pair whose revert strings start with Brics. permit checks the deadline (Brics: EXPIRED), builds the EIP-712 digest, calls the ecrecover precompile with all remaining gas (offset 0x16c2 GAS STATICCALL), then requires the result to be non-zero and equal to the owner argument (offsets 0x16e2-0x170e), else reverts Brics: INVALID_SIGNATURE. approve sets the caller's own allowance without a signature. The supply is 31,622,776,601,683,793 units: 1,000 at the zero address and the rest held by one account with no code. The pool holds 999,007,985,071 wei of WETH and 1,001 TEST 1 tokens, equal to its reserves, no ETH and none of its own shares.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither the 0x1626ba7e nor the 0x20c13b0b selector.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: an owner sweep: the code has no owner() and no transferOwnership.
- Ruled out: a fixed gas amount: the recovery is called with all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: other holdings: the pool holds no ETH and none of its own shares; its two token balances equal its reserves.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
