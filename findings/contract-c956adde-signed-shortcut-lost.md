---
id: contract-c956adde-signed-shortcut-lost
format: 2
title: RARESwap-LP providers whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A provider loses permit only by moving its account to real code, and approve still sets the same
  allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  code: bytecode
  code_url: https://etherscan.io/address/0xc956adde3fc15f0c9a191486be6ac3440028b8e6#code
  copies: 4
  family: 8af696a2b4613f0372fe2cf9be87cbb3
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell RARESwap-LP providers whose accounts will take real code to set allowances with approve; permit stops
  working for them.
evidence_level: bytecode
checks:
- id: code-pair
  code: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  is: contract
  bytes: 11404
  says: the address runs contract code of 11,404 bytes, the code every bytecode check below reads
  for:
  - notes
- id: sel-permit
  selector: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the pair takes a permit with the provider, spender, value, deadline and signature in the call
  for:
  - evidence-1
  - what
- id: sel-approve
  selector: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: approve(address,uint256)
  says: approve is in the pair's interface
  for:
  - evidence-2
  - what
- id: no-1271
  selector: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through the final ERC-1271 interface
  for:
  - notes
- id: no-1271-legacy
  selector: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - notes
- id: sig-revert
  bytecode: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  has: '0x52415245537761703a20494e56414c49445f5349474e4154555245'
  says: 'the permit code reverts with ''RARESwap: INVALID_SIGNATURE'''
  for:
  - evidence-1
  - what
- id: no-fixed-gas
  bytecode: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  has: '0x610bb8'
  absent: true
  says: no 3,000-gas constant is pushed anywhere in the code, so the recovery is not a fixed-gas one
  for:
  - notes
- id: all-gas
  bytecode: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  has: '0x5afa'
  says: the code holds calls that push the remaining gas before a static call (the recovery site and the token transfers)
  for:
  - notes
- id: permit-ok
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  data: '0xd505accf000000000000000000000000cc231eda8b88c436192ed79d2526943dc556a0ab000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001b91b7b8fc80630f317e7cbd6111d4b16841557d03eca1df3d402670debe329bb376636fc9fec2627beaf52a266f917cee32f7201edad5948987381ecc560f0245'
  is: ''
  says: a permit signed by a fresh key (owner, spender, value 0, nonce 0, deadline 9999999999) succeeds at the block,
    so the signed path is live
  for:
  - what
- id: permit-mismatch
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000cc231eda8b88c436192ed79d2526943dc556a0ab000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001b91b7b8fc80630f317e7cbd6111d4b16841557d03eca1df3d402670debe329bb376636fc9fec2627beaf52a266f917cee32f7201edad5948987381ecc560f0245'
  reverts_with: 'RARESwap: INVALID_SIGNATURE'
  says: 'the same valid signature reverts when the owner argument is not the signing account: permit accepts only
    the provider named in the call'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0xcc231eda8b88c436192ed79d2526943dc556a0ab'
  is: true
  says: approve from the holder's own account succeeds with no signature and returns true
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name-call
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: name()(string)
  is: RARESwap-LP
  says: the pair's own name, which the header states
  for:
  - notes
- id: token0-call
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: token0()(address)
  is: '0xa4ecb3e54cb4e572a13ad9a52e810f4663df586e'
  says: the first token the pair trades (its symbol reads TEST, 9 decimals)
  for:
  - notes
- id: token1-call
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: token1()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the second token the pair trades, WETH
  for:
  - notes
- id: reserves
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: getReserves()(uint112,uint112,uint32)
  is:
  - 140435888113124328
  - 89813810981817
  - 1709592275
  says: the reserves the pair still records, last recorded on 2024-03-04, while both token balances are 0
  for:
  - notes
- id: bal-token0
  call: '0xa4ecb3e54cb4e572a13ad9a52e810f4663df586e'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  is: 0
  says: the pair holds no TEST
  for:
  - what
- id: bal-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  is: 0
  says: the pair holds no WETH
  for:
  - what
- id: supply
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: totalSupply()(uint256)
  is: 3551488162552675
  says: 3,551,488,162,552,675 LP units (18 decimals) exist at the block
  for:
  - what
  - whose
- id: lp-provider
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x611980ea951d956bd04c39a5a176eab35eb93982'
  is: 3551488162551675
  says: one account holds 3,551,488,162,551,675 LP units, all supply but 1,000
  for:
  - what
  - whose
- id: lp-locked
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 1000
  says: the 1,000 units the pair locked at the zero address at its first mint; no other address can hold LP units
  for:
  - what
- id: nonce-one
  call: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  fn: nonces(address)(uint256)
  args:
  - '0x611980ea951d956bd04c39a5a176eab35eb93982'
  is: 1
  says: exactly one permit has gone through the pair for this account
  for:
  - evidence-3
- id: logs-approval
  logs: '0xc956adde3fc15f0c9a191486be6ac3440028b8e6'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 15380143
  to: 15380143
  min: 1
  has: '0x000000000000000000000000611980ea951d956bd04c39a5a176eab35eb93982'
  says: in the 2022 transaction's block the pair logged an approval naming this account as owner, so its permit
    ran there
  for:
  - evidence-3
- id: tx-2022
  tx: '0x5d644d67c13962316d301e047ee80bd716177fdb8645b78dc79aefe851ee3571'
  to: '0x151f4b849b1baa1c98330e1f26a369f6a8a2e4a6'
  ok: true
  says: the 2022 transaction that consumed the permit, sent through a router, succeeded
  for:
  - evidence-3
- id: signer-delegation
  code: '0x611980ea951d956bd04c39a5a176eab35eb93982'
  is: delegation
  target: '0x3db5afb62b55fd285800700ce5b0a77940d88789'
  says: the one account that has signed here holds an EIP-7702 delegation at the block, which the change still recovers
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c956adde, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-102, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: author and refuter agree — bytecode-level differential proven by executed calls (fresh-key
    permit ok, swapped-owner reverts RARESwap: INVALID_SIGNATURE, approve true); pair dormant, sole LP already holds
    an EIP-7702 delegation the change still recovers; other same-code copies left to their own rows.'
- who: "reader-102"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 24 checks re-ran clean at the block: bytecode-level claims proven by executed calls (fresh-key permit succeeds, swapped-owner reverts RARESwap: INVALID_SIGNATURE, approve true), the 2022 permit transaction cited with its outcome, the dormant pair state, and the LP's existing EIP-7702 delegation the change still recovers; other same-code copies are left to their own rows."
  claims: "911fd4cbcfce9d3a5a0d7fa9602d422e6a8948e4e31824073f700c01460f224a"
related: []
---

## What happens

A provider sets an allowance by calling approve or by signing a permit. A provider whose account takes real code loses permit; approve still sets the same allowance, and an EIP-7702 delegation keeps working. Its two token balances are 0 and one account holds all but 1,000 of its LP tokens.

## Evidence

- [permit](https://etherscan.io/address/0xc956adde3fc15f0c9a191486be6ac3440028b8e6#code) reverts with 'RARESwap: INVALID_SIGNATURE' unless the recovery equals the provider named in the call; a signed call succeeds and a mismatched owner reverts.
- [approve](https://etherscan.io/address/0xc956adde3fc15f0c9a191486be6ac3440028b8e6#code) sets the caller's own allowance with no signature, so the same act stays open by a direct call.
- The pair's one permit ran in [a 2022 transaction](https://etherscan.io/tx/0x5d644d67c13962316d301e047ee80bd716177fdb8645b78dc79aefe851ee3571) (its approval log and the account's nonce of 1); that account now holds an EIP-7702 delegation, which the change still recovers.

## Reviewer notes

### Mechanism

The address is a Uniswap V2-style market pair, RARESwap-LP, trading a TEST token against WETH. Its runtime code holds the pair interface, among it approve, mint, burn and a permit taking the provider, spender, value, deadline and signature. Reading the permit bytecode: it checks the deadline, raises the provider's nonce, hashes the EIP-712 permit struct with the stored typehash and domain separator, and makes one static call to the ecrecover precompile passing the remaining gas (GAS is pushed immediately before the call; no 3,000-gas constant is pushed anywhere, and the study's scan agrees: one recovery site, no constant gas). The result must equal the provider argument, or the call reverts with 'RARESwap: INVALID_SIGNATURE'; the matching path sets that provider's allowance. Executed at the block: a permit signed by a fresh key succeeds; the same signature with the owner argument swapped reverts with that message; approve from the owner returns true. Under the change, ecrecover returns nothing for a provider whose account holds real code, so permit reverts; approve needs no signature, and an account holding only an EIP-7702 delegation still recovers. At the block both token balances are 0 and the recorded reserves date from 2024-03-04; the LP supply sits with one account that today holds an EIP-7702 delegation and whose permit nonce is 1, from one 2022 remove-liquidity through a router.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: ERC-1271: the code holds neither isValidSignature selector (absent checks); the executed permit shows the only guard.
- Ruled out: A fixed-gas recovery, which would be the rated fixed-gas issue: no 3,000-gas constant is pushed anywhere in the code.
- Ruled out: A closed path: a fresh key's permit call succeeds at the pinned block.
- Ruled out: No direct path: approve executes from the provider's own account with no signature and returns true.
- Ruled out: A second signed path: the study's scan finds one recovery site; the executed calls show no other recovery.
- Ruled out: A signature re-checked later (the rated re-checked shape): permit checks and uses the signature in the same call.
- Ruled out: Wrong code: every check reads the code and state at this address, a deployed pair with its own state (no proxy here).
- Ruled out: Other copies: three more addresses run this code (the study's count); this card reads this address's own state alone.

### Questions

- Which three other addresses run this code (the study counts 4 in the family), and do any of them hold reserves or LP tokens?

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
