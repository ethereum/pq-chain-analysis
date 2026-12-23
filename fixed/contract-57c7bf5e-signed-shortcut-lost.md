---
id: contract-57c7bf5e-signed-shortcut-lost
format: 2
title: DAI/USDT pool token loses permit for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only permit stops for a holder whose account takes real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57c7bf5e3d8e0e306b055ffa3231ff2d0e0939d6'
  code: bytecode
  code_url: https://etherscan.io/address/0x57c7bf5e3d8e0e306b055ffa3231ff2d0e0939d6#code
  copies: 4
  family: d5e58c62a9c4b7ede7d7f8c32c6ab33a
  upgradeable: 'no'
value:
  usd: 134
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: 'Holders: approve by a direct call, not by signature, once your account takes real code.'
evidence_level: bytecode
checks:
- id: token0
  call: '0x57c7bf5e3d8e0e306b055ffa3231ff2d0e0939d6'
  fn: token0()(address)
  is: '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  says: token0 is DAI
  for:
  - what
- id: token1
  call: '0x57c7bf5e3d8e0e306b055ffa3231ff2d0e0939d6'
  fn: token1()(address)
  is: '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  says: token1 is USDT
  for:
  - what
- id: symbol
  call: '0x57c7bf5e3d8e0e306b055ffa3231ff2d0e0939d6'
  fn: symbol()(string)
  is: UNI-V2
  says: the pool token is UNI-V2
  for:
  - what
- id: sel-permit
  selector: '0x57c7bf5e3d8e0e306b055ffa3231ff2d0e0939d6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code dispatches permit
  for:
  - what
- id: permit-cmp
  bytecode: '0x57c7bf5e3d8e0e306b055ffa3231ff2d0e0939d6'
  has: 855afa15801561177d573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906117b35750886001600160a01b0316816001600160a01b0316145b611804
  says: permit calls ecrecover with all gas, then requires the recovered address nonzero and equal to the owner
    argument
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x57c7bf5e3d8e0e306b055ffa3231ff2d0e0939d6'
  has: 6000610bfa338484611dab565b5060015b92915050
  says: approve sets the allowance of msg.sender through the same internal _approve that permit uses
  for:
  - action
  - justification
  - what
- id: approve-call
  call: '0x57c7bf5e3d8e0e306b055ffa3231ff2d0e0939d6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x366527e816be5542d9aa22ee7dac8f98d545690a'
  is: 'true'
  says: a holder's direct approve runs at the block
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-57c7bf5e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-31, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Uniswap V2-style DAI/USDT pool: permit requires the recovered address to be nonzero
    and equal to the owner named in the call, with no ERC-1271 path. The holder''s direct approve runs at the block.
    Re-rated LOW -> INFORMATIONAL PQ-19, liveness. The $134 is the pool''s reserves (68.18 DAI, 65.75 USDT), last
    updated January 2023; it is dormant, not retired. Candidate on bytecode evidence; whose is left open (who holds
    the 30% of LP tokens the creator does not). The refuter agreed.'
- who: "reader-31"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (permit-cmp in bytecode) while approve uses the same _approve for msg.sender and runs at the block; no other card for this address"
  claims: "437d453765cde0823cd91f699ae97f82e765ab3737995153c04233699b1f2656"
related: []
---

## What happens

This Uniswap V2 style DAI/USDT pool issues pool tokens with a signed approval (permit). Permit accepts the signature only when the recovered address is the owner named in the call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and a direct approve stays.

## Evidence

- [Bytecode](https://etherscan.io/address/0x57c7bf5e3d8e0e306b055ffa3231ff2d0e0939d6#code): permit reverts with INVALID_SIGNATURE unless the recovered address is nonzero and equals the owner.

## Reviewer notes

### Mechanism

Unverified Uniswap V2 pair code (solc 0.5.16), created by factory 0x7e48de0a. permit (0xd505accf, at 0x1618) checks the deadline, builds the EIP-712 digest with the stored DOMAIN_SEPARATOR and nonces[owner]++, calls the ecrecover precompile with all remaining gas, requires recovered != 0 and recovered == owner (else 'UniswapV2: INVALID_SIGNATURE'), then calls the internal _approve (0x1dab). approve (0x095ea7b3, at 0xbed) calls the same _approve with msg.sender as owner. The pool's reserves are about 68 DAI and 65.7 USDT; its last reserve update is at timestamp 1674739475 (January 2023). Address constants: 0xe00b4a22 (fee source, 607 bytes of code, read as feeAddress) and 0x2ab734b9.. which is the ASCII text 'UniswapV2: FORBIDDEN', not an address; the two PUSH20 0x64732d6d... are 'ds-math-...' strings.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: fixed gas to the precompile: permit forwards GAS to the staticcall.
- Ruled out: a proxy: the code has no DELEGATECALL and upgradeable is no.
- Ruled out: three other addresses run the same code; this card is this address alone.

### Questions

- Who holds the 30% of pool tokens not held by 0x366527e8 (the pool's creator, 46,738,969,921,346 of 66,738,969,922,346)? Only Transfer logs show it, so whose stays empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
