---
id: contract-b5b47449-7702-own-key-only
format: 2
title: Delegated account's signed calls stop if it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if this account takes this logic as real code; its EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-20
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5b474499833e686a3bc281224604cb2415f2ca1'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5b474499833e686a3bc281224604cb2415f2ca1#code
  copies: 198
  family: '0x92ab3519da2853a62cfe92b444994b0041e20d58c0607da973079f09052258f7'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xb5b474499833e686a3bc281224604cb2415f2ca1'
  is: delegation
  target: '0x6ed83f85518cb8817fb0600e92a96304e56b3c02'
  says: the account's code is an EIP-7702 delegation to 0x6ed83f85
  for:
  - evidence-3
  - justification
  - what
  - whose
- id: nonce
  nonce: '0xb5b474499833e686a3bc281224604cb2415f2ca1'
  is: 1
  says: the account's nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb5b474499833e686a3bc281224604cb2415f2ca1'
  is: '0'
  says: the account holds 0 ETH
  for:
  - evidence-3
- id: sel
  bytecode: '0x6ed83f85518cb8817fb0600e92a96304e56b3c02'
  has: 8063699d4a7214
  says: the logic has the signed execute function 0x699d4a72
  for:
  - what
- id: own
  bytecode: '0x6ed83f85518cb8817fb0600e92a96304e56b3c02'
  has: 306103066102ff6102fa87610499565b610746565b858561078c565b6001600160a01b03161461032d57604051635cd5d233
  says: the logic compares ADDRESS with the recovery helper's result and reverts with 0x5cd5d233 when they differ
  for:
  - action
  - evidence-1
  - justification
  - what
- id: rec
  bytecode: '0x6ed83f85518cb8817fb0600e92a96304e56b3c02'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the recovery helper STATICCALLs precompile 0x01 with all gas
  for:
  - evidence-1
  - what
- id: tx
  tx: '0x7f716b6c606f1a22de648625c27cf8e967e0fa9c3d6cfc6e5266e11c779c35e5'
  to: '0xb5b474499833e686a3bc281224604cb2415f2ca1'
  ok: true
  says: a signed call to the account succeeded
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5b47449, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EOA with an EIP-7702 delegation to unverified logic 0x6ed83f85 whose only entry runs a signed
    batch only when ECDSA recovers the account''s own address; as real code it would lose that. PQ-20, INFORMATIONAL
    (re-rated from LOW), liveness, candidate on bytecode. Refuter agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: deleg, own and rec checks pass: the 7702 logic 0x6ed83f85 requires ecrecover to equal ADDRESS; the cited tx recovered the account itself; PQ-20 fits"
  claims: "215005849ae2486c519165503232b86fcf3c28a306254dfd7201176af9010abc"
- who: "skylenet:T-01a27183-48c9-71ae-930e-d03f26315325, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks ok at the block: signed execute reverts unless recovery equals ADDRESS, a signed call succeeded, delegation/nonce/balance read; no other finding filed."
  claims: "b1ea8e5606790f5390c04f0a48bae15c8c73162518255e7dd04b627d32791574"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the recovered address with ADDRESS and reverts 0x5cd5d233; the logic has no CALLER opcode (disassembly at the block); 0 ETH, liveness matches"
  claims: "ba96a88af9bdb096a3f72c7c853cda2141af604dfb92f74843209593766d3e81"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: family is the hash of the delegation code this account holds; copies 198 equals its list, all on that delegate; the rest of the claims are as on main or checked before"
  claims: "c76e4782db38839da055bb8604bdbef6659006276cd14d14688b7e8c886df97c"
related: []
---

## What happens

This account runs unverified logic through an EIP-7702 delegation, which keeps working. Its signed call runs a batch only when the ECDSA signature recovers to the account itself. As real code its own key would recover nothing and it could not send transactions.

## Evidence

- The [logic's bytecode](https://etherscan.io/address/0x6ed83f85518cb8817fb0600e92a96304e56b3c02#code) compares the address ECDSA recovers with the account's own address and reverts otherwise.
- A [signed call](https://etherscan.io/tx/0x7f716b6c606f1a22de648625c27cf8e967e0fa9c3d6cfc6e5266e11c779c35e5) to the account succeeded at block 26,376,381.
- The [account](https://etherscan.io/address/0xb5b474499833e686a3bc281224604cb2415f2ca1) delegates to this logic, has nonce 1 and holds 0 ETH.

## Reviewer notes

### Mechanism

The address is an EOA whose code is the EIP-7702 indicator to 0x6ed83f85518cb8817fb0600e92a96304e56b3c02 (unverified, 4,747 bytes). Disassembly: selectors 0x3644e515 (domain separator, built with ADDRESS and CHAINID), 0x699d4a72 (signed execute), 0x94d0d3a6 (nonceUsed), 0xd1093b6d (pure hash), 0xd55be8c6 (constant 2000, a fee cap). 0x699d4a72 checks a deadline, the fee cap and an unused nonce, marks the nonce, then at 0x2eb pushes ADDRESS, hashes the call, runs the recovery helper at 0x78c and requires its result to equal ADDRESS, else reverts 0x5cd5d233. The helper STATICCALLs precompile 0x01 with all gas (GAS before STATICCALL at 0x8b9) and reverts 0x5cd5d233 on a zero result. It then makes the batch's calls and may pay a fee in a token. No CALLER opcode appears in the code, so no unsigned path through the logic exists; the key itself can still send transactions as an EOA. As a delegation the account keeps recovering under EIP-8151. If it took this logic as real code, ecrecover would return nothing for it and EIP-3607 would stop it sending.

### Checks

- Header facts: this address alone, at block 26,438,999; 201 addresses run this code.
- Ruled out: a stored key, owner or ERC-1271 path: the only state-changing function compares the recovered address with ADDRESS; the code has no CALLER opcode and no SLOAD of a key (its only storage is the nonce map).
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS, so nothing breaks under EIP-8151 by itself; the family's replay (tx 0xded965ac…, another account) succeeds under EIP-8151.
- Ruled out: a fault usable today: none seen; the signed path needs the account's own signature and a fresh nonce.
- Ruled out: other accounts delegating to the same logic (200 more) are rows of their own.
- Copies (#3670): 198 accounts on this code are in use at the card's block (they hold ETH, or were called in the 90 days to block 26,660,000) and form its copies list; the earlier count, 201, was every account the scan found on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: copies 201 -> 198, the in-use accounts, with their list (#3670, parithosh:01a25a43-beea).
- 2026-12-23: `family` and the list renamed to the delegate's key, the hash of the delegation code its accounts hold (the owner's ruling on PQ-20, #4933; #3670).
