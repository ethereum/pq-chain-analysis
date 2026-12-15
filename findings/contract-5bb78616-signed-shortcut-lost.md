---
id: contract-5bb78616-signed-shortcut-lost
format: 2
title: Pair's LP permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit by moving to real code; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
  code: bytecode
  code_url: https://etherscan.io/address/0x5bb786160ad709acc3d19301d7102ec428f6e8c3#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use approve instead of permit for any LP holder account that takes real code.
evidence_level: bytecode
checks:
- id: permit-sel
  selector: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit entry point
  for:
  - what
- id: approve-sel
  selector: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
  fn: approve(address,uint256)
  says: the code has a direct approve entry point
  for:
  - action
  - what
- id: typehash
  bytecode: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the standard EIP-2612 Permit typehash
  for:
  - what
- id: recover-compare
  bytecode: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
  has: 855afa1580156119b6573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b038116158015906119ec5750886001600160a01b0316816001600160a01b031614
  says: permit calls the ecrecover precompile with all remaining gas and requires the recovered address to be nonzero
    and equal the owner argument
  for:
  - evidence-1
  - justification
  - what
- id: permit-sets
  bytecode: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
  has: 5b611a48898989611f7f56
  says: after the comparison passes, permit calls the internal approve routine with owner, spender and value
  for:
  - evidence-1
  - justification
  - what
- id: approve-direct
  bytecode: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
  has: 5b6000610beb338484611f7f
  says: approve calls the same internal approve routine with the caller as owner, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder with code through ERC-1271
  for:
  - what
- id: supply
  call: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
  fn: totalSupply()(uint256)
  is: '89442719099991587856'
  says: the pair's LP supply at the block
  for:
  - what
- id: min-at-zero
  call: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the LP units held at the zero address (the 1,000-unit minimum locked at the first mint)
  for:
  - what
- id: code-here-notes
  code: '0x5bb786160ad709acc3d19301d7102ec428f6e8c3'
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
- who: r-5bb78616, the row's refuter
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
    open. Unverified pair code read from bytecode (candidate); supply beyond the minimum, holders unknown, whose
    empty. Refuter agreed. Reader removed a reviewer note on a path only a fixed address can use, and added a code
    check so the notes are backed; Card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner then calls _approve 0x1f7f (recover-compare, permit-sets); approve calls the same _approve with CALLER (approve-direct); no 1271"
  claims: "26c47f8a659d6e3f1c53aaa943d119dd0c2672d8b502313ae87180065d51f0d5"
related: []
---

## What happens

This pair's LP token sets an allowance by the owner's ECDSA permit or by the owner calling approve. A holder whose account takes real code loses permit only; approve and EIP-7702 delegations still work. Its LP supply is 89,442,719,099,991,587,856 units; 1,000 are the minimum at the zero address.

## Evidence

- [permit](https://etherscan.io/address/0x5bb786160ad709acc3d19301d7102ec428f6e8c3#code) needs the recovered address to be nonzero and equal the owner in the call, then sets the allowance.
- [approve](https://etherscan.io/address/0x5bb786160ad709acc3d19301d7102ec428f6e8c3#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

Unverified code of a Uniswap V2 style pair (runtime 9,518 bytes). permit (0xd505accf) checks the deadline, increments nonces[owner] (slot 4), hashes the standard Permit typehash under the stored DOMAIN_SEPARATOR (slot 3), calls the ecrecover precompile with all remaining gas (DUP6 GAS STATICCALL at 0x19a3), requires the result to be nonzero and equal to the owner argument (0x19c4-0x19eb, revert string INVALID_SIGNATURE), then calls the internal _approve (0x1f7f) with owner, spender, value. approve (0x095ea7b3) calls the same _approve with CALLER as owner (0x0bde). So a holder whose account takes real code loses permit and keeps approve. Storage read from the code: totalSupply slot 0, balanceOf slot 1, allowance slot 2, factory slot 5, router slot 6, token0 slot 7, token1 slot 8, reserves slot 9.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a gas amount fixed in the code: the recovery forwards all remaining gas (GAS before STATICCALL), so nothing fails with nobody migrating.
- Ruled out: a proxy or upgrade path: the tool read the address as not upgradeable; the runtime has no DELEGATECALL.
- Ruled out: the token's name() is a constant 'Uniswap V2' in the code; that is not evidence that Uniswap's factory created this pair, and the card does not call it Uniswap's.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
