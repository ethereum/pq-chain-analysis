---
id: contract-bb49cff6-signed-shortcut-lost
format: 2
title: Cake-LP holders whose accounts take real code lose signed permits
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  code: bytecode
  code_url: https://etherscan.io/address/0xbb49cff629f9c956464211b59a438e8748edc3b4#code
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
  call: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - 1
  - 99999999999
  - 27
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: INVALID_SIGNATURE
  says: permit with a signature that does not recover to the named holder reverts with INVALID_SIGNATURE
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  has: 508873ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff16145b612d4157
  says: after the recovery the code requires the recovered address to equal the owner argument, else it reverts
    INVALID_SIGNATURE
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  has: '60018286868660405160008152'
  says: permit puts the precompile address 1 on the stack as the call's target
  for:
  - notes
- id: allgas
  bytecode: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  has: 6020604051602081039080840390855afa158015612c5b57
  says: the recovery is a STATICCALL given all remaining gas (GAS), not a fixed amount
  for:
  - notes
- id: approve
  call: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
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
  bytecode: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-legacy
  bytecode: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  has: 20c13b0b
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
- id: no-proxy
  storage: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: tokens0
  call: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  fn: token0()(address)
  is: '0xb6c5937931d80bdc805ccd2297b7331855206c79'
  says: the pool's first token is the AWS token
  for:
  - what
- id: aws-sym
  call: '0xb6c5937931d80bdc805ccd2297b7331855206c79'
  fn: symbol()(string)
  is: AWS
  says: the first token's symbol is AWS
  for:
  - what
- id: tokens1
  call: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the pool's second token is WETH
  for:
  - what
- id: supply
  call: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  fn: totalSupply()(uint256)
  is: 1000
  says: the pool's total supply of shares is 1,000 units
  for:
  - what
- id: locked-min
  call: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: all 1,000 units are held by the zero address
  for:
  - what
- id: mint-open
  call: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  fn: mint(address)(uint256)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: INSUFFICIENT_LIQUIDITY_MINTED
  says: a mint from an arbitrary address fails only for lack of deposited tokens, so new liquidity can be added
  for:
  - what
- id: bal-aws
  call: '0xb6c5937931d80bdc805ccd2297b7331855206c79'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  is: 2125643
  says: the pool holds 2,125,643 base units of AWS
  for:
  - notes
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  is: 1
  says: the pool holds 1 wei of WETH
  for:
  - notes
- id: bal-self
  call: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  is: 0
  says: the pool holds none of its own shares
  for:
  - notes
- id: symbol
  call: '0xbb49cff629f9c956464211b59a438e8748edc3b4'
  fn: symbol()(string)
  args: []
  is: Cake-LP
  says: the pool token's symbol is Cake-LP
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bb49cff6, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-106, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter agrees: ECDSA-only permit, dormant path anyone can reopen by adding liquidity, direct approve
    remains; symbol() check backs the title. PQ-19 INFORMATIONAL.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-sig and compare show permit recovers only to the named holder, approve works by direct call; supply 1,000 at zero address and open mint back the dormant state"
  claims: "57136fa718b783225622370640e69d5da893f6cffb5e6626a483e70fb72142d3"
related: []
---

## What happens

This AWS and WETH pool token lets a holder approve a spender directly or by a signed permit, which accepts only an ECDSA signature that recovers to the holder. No one holds shares beyond the 1,000 units locked at the zero address, so permit is dormant until new liquidity is added.

## Evidence

- [permit](https://etherscan.io/address/0xbb49cff629f9c956464211b59a438e8748edc3b4#code) reverts with INVALID_SIGNATURE unless the recovered address is the holder named in the call.
- [approve](https://etherscan.io/address/0xbb49cff629f9c956464211b59a438e8748edc3b4#code) takes no signature: a holder calls it from its own account.

## Reviewer notes

### Mechanism

Unverified bytecode of a Uniswap V2 style pair with Pancake revert strings. permit calls the ecrecover precompile (address 1) with all remaining gas (GAS then STATICCALL), then requires the result to be non-zero and equal to the owner argument, else it reverts INVALID_SIGNATURE. approve sets the caller's own allowance with no signature. The pool's total supply is the 1,000 units minted to the zero address; a mint call from an arbitrary address reaches the liquidity amount check, so new liquidity would reopen permit for its holders.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code holds neither the 0x1626ba7e nor the 0x20c13b0b selector.
- Ruled out: a proxy or upgrade: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: a fixed gas amount: the recovery is called with all remaining gas, so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: a closed path: a mint call from an arbitrary address reverts only at the liquidity amount check (INSUFFICIENT_LIQUIDITY_MINTED), not at a sender gate before it.

### Questions

- Whether the pool's balances (2,125,643 base units of AWS, 1 wei of WETH, no own shares) are all it holds, and whether any function other than skim, burn and swap moves them out, was not settled from the bytecode; the card says nothing of its holdings.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
