---
id: contract-4ad20016-signed-shortcut-lost
format: 2
title: Pair LP token holders whose accounts take real code lose permit and keep approve
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed approval; approve still works by a direct call, so no right is lost.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  code: bytecode
  code_url: https://etherscan.io/address/0x4ad20016b4ba0361c7966e5ec498d33894a8246d#code
  copies: 2
  family: bbc43e120186ad3eeeb3778be4bfa7f5
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call approve directly instead of signing a permit for any holder account that moves to real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - justification
  - what
- id: approve-body
  bytecode: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  has: 223b565b60243590336128dc56
  says: approve passes the caller (CALLER) as the owner to the allowance routine at 0x28dc
  for:
  - action
  - justification
  - what
- id: approve-direct
  call: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '5'
  from: '0x000000000000000000000000000000000000dEaD'
  is: 'true'
  says: a holder sets an allowance by a direct call with no signature
  for:
  - action
  - justification
  - what
- id: recover-all-gas
  bytecode: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  has: 60015afa156105d757
  says: permit calls the ecrecover precompile (address 1) with all remaining gas and reverts if the call fails
  for:
  - evidence-1
  - what
- id: match-owner
  bytecode: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  has: 5b149050388061055c56
  says: the recovered address must be non-zero and equal the owner argument before the allowance is set
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  fn: totalSupply()(uint256)
  is: '1000'
  says: the LP token supply is 1,000 units
  for:
  - evidence-2
  - what
- id: zero-bal
  call: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the zero address holds all 1,000 units, the minimum liquidity
  for:
  - evidence-2
  - what
- id: code-here-notes
  code: '0x4ad20016b4ba0361c7966e5ec498d33894a8246d'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4ad20016, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Unverified pair code read from bytecode (candidate); paths only a fixed address can use are in the reviewer
    notes, not on the card. Dormant: the only LP supply is the 1,000-unit minimum at the zero address, stated with
    checks. Refuter agreed. Reader added a code check so the reviewer notes are backed; card check ran on the final
    text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: pair permit requires a nonzero ecrecover result equal to the owner, no ERC-1271 selector, approve direct; only the 1,000-unit minimum supply at the zero address"
  claims: "f71fc492c8fbb8dfc692f9dd1cc04df038e8cdb3f312c9f61c79552f2f692fa0"
related: []
---

## What happens

This pair's LP token sets an allowance by an ECDSA permit or by a direct approve call. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Its only liquidity is the 1,000-unit minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x4ad20016b4ba0361c7966e5ec498d33894a8246d#code) calls the ecrecover precompile with all gas and requires the holder; the code never asks the holder's account.
- [Supply](https://etherscan.io/address/0x4ad20016b4ba0361c7966e5ec498d33894a8246d#readContract) is the 1,000-unit minimum, all held by the zero address.

## Reviewer notes

### Mechanism

Unverified code (bytecode). permit (selector 0xd505accf) builds the EIP-712 digest from DOMAIN_SEPARATOR (slot 3) and nonces (slot 4), calls the ecrecover precompile with all remaining gas (STATICCALL at 0x531), reverts unless the result is non-zero and equals the owner argument (0x554-0x5cd), then sets the allowance through the same internal routine (0x28dc) that approve calls with CALLER (0x1961). No ERC-1271 selector is in the code. The code differs from the common pair template: an address stored in slot 5 (factory() returns slot 6) is the only caller allowed for initialize, sync, burn and selector 0x44d931c2, which sets a per-address flag (mapping slot 0x10). The internal token transfer used by swap, burn and skim checks block conditions (basefee, gas, difficulty, gas price, timing, chain id) and, depending on them and on the recipient's flag, can pay the output to the slot-5 address instead of the recipient. These are paths of one fixed address, not of the signed path, and stay off the card. At the block the supply is the 1,000-unit minimum, all at the zero address, so no account holds LP tokens.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor the legacy 0x20c13b0b is in the runtime code.
- Ruled out: a fixed gas amount for the recovery: the STATICCALL to the precompile passes GAS (all remaining gas), so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: another recovery: the code has one STATICCALL to address 1 (the permit's); the other STATICCALLs are token balanceOf reads.
- Ruled out: the slot-5 address's paths (burn, sync, initialize, 0x44d931c2 and the transfer routine's alternative payee): paths of one fixed address, kept in these notes and off the card.
- Ruled out: naming the project: the code returns the name 'Uniswap V2', but Uniswap's factory getPair was not read, so the card names no project.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
