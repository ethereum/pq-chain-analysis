---
id: contract-e0af8a16-signed-shortcut-lost
format: 2
title: Pool share permits stop working for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  code: bytecode
  code_url: https://etherscan.io/address/0xe0af8a167e993a266aab678a925c30bdef43a6a4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 36
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call instead of a permit signature once the holding account has real
  code.
evidence_level: bytecode
checks:
- id: permit
  bytecode: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  has: 5afa158015611f08573d6000803e3d6000fd5b5050604051601f1901519150506001600160a01b03811615801590611f3e5750886001600160a01b0316816001600160a01b0316145b611f8f576040805162461bcd60e51b815260206004820152601c60248201527f556e697377617056323a20494e56414c49445f5349474e4154555245
  says: 'permit recovers the signer with all gas and reverts with UniswapV2: INVALID_SIGNATURE unless it is nonzero
    and equals the owner'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permitapprove
  bytecode: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  has: 5b611f9a898989612bf8565b
  says: after the signature check, permit calls the internal approve routine
  for:
  - notes
- id: deadline
  bytecode: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  has: 42841015611dd257
  says: permit's only time guard is its deadline against the block timestamp
  for:
  - notes
- id: permitsel
  selector: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the contract has permit
  for:
  - what
- id: approve
  bytecode: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  has: 5b6000610dbc338484612bf8565b
  says: approve calls the same internal approve routine with the caller as owner, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approvesel
  selector: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  fn: approve(address,uint256)
  says: the contract has approve
  for:
  - evidence-2
- id: no1271
  bytecode: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature call is in the code
  for:
  - evidence-1
  - justification
  - what
- id: holder
  storage: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  slot: '0x7'
  is: '0x000000000000000000000000fbfcc00fa961886a1c0a94874a1cffbc01eb3350'
  says: slot 7 holds the privileged address the code checks against the caller
  for:
  - whose
- id: guard
  bytecode: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  has: 6007546001600160a01b031633146119f0
  says: 'initialize runs only for the caller stored in slot 7, else Pancake: FORBIDDEN'
  for:
  - whose
- id: holderbal
  call: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfbfcc00fa961886a1c0a94874a1cffbc01eb3350'
  is: '99999999999999999000'
  says: the slot 7 address holds all pool shares but 1,000 units
  for:
  - whose
- id: burnt
  call: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '1000'
  says: the remaining 1,000 units sit with the zero address
  for:
  - whose
- id: supply
  call: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  fn: totalSupply()(uint256)
  is: '100000000000000000000'
  says: the share supply is 1e20, the sum of the two balances
  for:
  - whose
- id: holdercode
  code: '0xfbfcc00fa961886a1c0a94874a1cffbc01eb3350'
  is: empty
  says: the share holder's account has no code at the block, so its permit still works today
  for:
  - notes
- id: name
  call: '0xe0af8a167e993a266aab678a925c30bdef43a6a4'
  fn: name()(string)
  is: Uniswap V2
  says: the pool share token is named Uniswap V2
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e0af8a16, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-44, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Uniswap V2 style pool: permit uses ecrecover only, approve stays open; PQ-19 INFORMATIONAL, candidate
    on bytecode. Refuter agreed.'
- who: "reader-44"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The bytecode permit requires ecrecover == owner with no ERC-1271 path, and approve stays open, so it is a PQ-19 INFORMATIONAL notice. whose operator is backed by the holder and guard checks; bytecode evidence keeps it a candidate."
  claims: "ffd6574e19be36d5abfdf91d188fbfc43269659ec3e0f5791fd887d8f0630ec6"
related: []
---

## What happens

This pool, named Uniswap V2, lets a share holder approve a spender by an ECDSA permit signature or by calling approve. A holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps it.

## Evidence

- In the [contract's bytecode](https://etherscan.io/address/0xe0af8a167e993a266aab678a925c30bdef43a6a4#code), permit requires the recovered address to equal the owner, with no ERC-1271 fallback.
- approve in the [same bytecode](https://etherscan.io/address/0xe0af8a167e993a266aab678a925c30bdef43a6a4#code) sets the caller's allowance without any signature.

## Reviewer notes

### Mechanism

permit (selector 0xd505accf) reverts with UniswapV2: EXPIRED when the deadline has passed (bytes 0x1d7e), increments the owner's nonce, builds the EIP-712 digest with the stored PERMIT_TYPEHASH and DOMAIN_SEPARATOR, calls the ecrecover precompile with all remaining gas (GAS STATICCALL at 0x1ef7), and requires the result to be nonzero and equal to the owner argument, else UniswapV2: INVALID_SIGNATURE; it then calls the internal _approve at 0x2bf8. approve (0x095ea7b3, body at 0xdaf) calls the same _approve with CALLER as owner. No ERC-1271 selector appears in the code. The permit path has no pause or other guard beyond the deadline and the nonce, so it is live at the block. At the block the pool's shares are 1e20: 99,999,999,999,999,999,000 sit with 0xfbfc...3350, an account with no code, and 1,000 with the zero address; 0xfbfc...3350 is also the address in storage slot 7, the only caller the code lets run initialize.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: selector 0x1626ba7e is absent from the bytecode.
- Ruled out: a fixed gas amount to the precompile: the recovery forwards all gas (GAS STATICCALL), so nothing fails with nobody migrating.
- Ruled out: a signature rechecked later: permit checks the signature in the same call that sets the allowance.
- Ruled out: the address being an unused implementation: it is not a proxy, holds its own reserves and has a nonzero share supply.
- Ruled out: copies: the dossier lists no other address running this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
