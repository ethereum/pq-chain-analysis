---
id: saitamaskv1pair-220097a3-signed-shortcut-lost
format: 2
title: Pool share holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost when a holder's account takes real code; a direct approve call still
  works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x220097a38410b75882f8293dc43a4b4fd24a3976'
  name: SaitamaskV1Pair
  code: verified
  code_url: https://etherscan.io/address/0x220097a38410b75882f8293dc43a4b4fd24a3976#code
  copies: 7
  family: 7da2b51d135eafd76690a7b72c479c9f
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders to approve spenders by calling approve directly once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x220097a38410b75882f8293dc43a4b4fd24a3976'
  file: SaitamaskV1Pair.sol
  lines:
  - 251
  - 252
  has: recoveredAddress == owner
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x220097a38410b75882f8293dc43a4b4fd24a3976'
  file: SaitamaskV1Pair.sol
  lines:
  - 224
  - 225
  has: _approve(msg.sender, spender, value);
  says: approve lets a holder set an allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x220097a38410b75882f8293dc43a4b4fd24a3976'
  file: SaitamaskV1Pair.sol
  line: 360
  has: function mint(address to) external lock returns (uint liquidity)
  says: mint has no caller restriction beyond the reentrancy lock, so anyone can add liquidity
  for:
  - what
  - whose
- id: burn
  source: '0x220097a38410b75882f8293dc43a4b4fd24a3976'
  file: SaitamaskV1Pair.sol
  line: 394
  has: amount0 = liquidity.mul(balance0) / _totalSupply;
  says: burn pays the pool's tokens out to share holders pro rata, so what the pool holds is its liquidity providers'
  for:
  - whose
- id: supply
  call: '0x220097a38410b75882f8293dc43a4b4fd24a3976'
  fn: totalSupply()(uint256)
  is: '0'
  says: the pool's share supply is 0
  for:
  - evidence-2
  - what
- id: reserves
  call: '0x220097a38410b75882f8293dc43a4b4fd24a3976'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - '0'
  - '0'
  - '0'
  says: both reserves are 0 and the last-update time is 0, so the reserves were never updated
  for:
  - evidence-2
  - what
- id: token0
  call: '0x220097a38410b75882f8293dc43a4b4fd24a3976'
  fn: token0()(address)
  is: '0x8B3192f5eEBD8579568A2Ed41E6FEB402f93f73F'
  says: the pair was initialized with its first token
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-220097a3, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Saitama pair LP permit is ECDSA-only, direct approve open; dormant
    (supply 0, reserves 0). The refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "3c700fcda4565b1c77fd90e5db42550fa87d13b9e9ba3736ea7ab8ba6fca27bc"
related: []
---

## What happens

This Saitamask pool lets a share holder approve a spender by signed permit or by a direct approve call. No liquidity was ever added, so no shares exist and permit is dormant; anyone can add liquidity. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x220097a38410b75882f8293dc43a4b4fd24a3976#code) accepts a signature only when ecrecover returns the owner; approve sets the same allowance directly.
- [The pool](https://etherscan.io/address/0x220097a38410b75882f8293dc43a4b4fd24a3976#readContract) reports zero reserves, a zero last-update time and a zero share supply.

## Reviewer notes

### Mechanism

permit (lines 242-254) recovers the EIP-712 permit digest with ecrecover and requires the result to equal owner, then sets the allowance. approve (lines 224-227) sets the same allowance for msg.sender with no signature. Under EIP-8151 ecrecover returns nothing for an account with real code, so such a holder can no longer use permit but can still call approve. mint (line 360) has no caller restriction beyond the reentrancy lock. At the block totalSupply is 0 and getReserves returns (0, 0, 0): _update, which every mint, burn, swap and sync runs, never set the last-update time, so no shares were ever minted and permit has no holder to serve yet.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 242-254); the source has no isValidSignature.
- Ruled out: unused implementation: the factory initialized this pair; token0 and token1 are set at the block.
- Ruled out: a fixed gas amount: permit uses the Solidity ecrecover builtin, which forwards all gas.
- Ruled out: path closed for good: mint is open to anyone, so shares and permit holders can appear.
- Ruled out: the six other addresses running this code were not read; each is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
