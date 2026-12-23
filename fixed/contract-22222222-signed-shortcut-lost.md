---
id: contract-22222222-signed-shortcut-lost
format: 2
title: Depositors whose accounts take real code lose relayed signed withdrawals
status: candidate
severity: INFORMATIONAL
justification: Only the relayed signed path stops for a user with real code; a direct withdrawal still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2222222216460df561c56bb450bd7847baa1f7b5'
  code: bytecode
  code_url: https://etherscan.io/address/0x2222222216460df561c56bb450bd7847baa1f7b5#code
  copies: 1
  admin: '0xe77995829c6f90cf848d83fc75eaf6fee4520f5e'
value:
  usd: 3812
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell depositors to withdraw by a direct call, not a relayed signature, once their accounts take real code.
evidence_level: bytecode
checks:
- id: relayed-tx
  tx: '0x97805a1d9393b038e838041ea3053fccbfe3232479dceb01b061c767382ff707'
  to: '0x2222222216460df561c56bb450bd7847baa1f7b5'
  ok: true
  says: a signed withdrawal sent by a relayer succeeded
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x2222222216460df561c56bb450bd7847baa1f7b5'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: relayer
  call: '0x2222222216460df561c56bb450bd7847baa1f7b5'
  fn: isRelayer(address)(bool)
  args:
  - '0x57e78a658145a2966ac4401bef1fb80849465a36'
  is: 'true'
  says: the signed trade's sender is a listed relayer
  for:
  - evidence-2
  - what
- id: user-balance
  storage: '0x2222222216460df561c56bb450bd7847baa1f7b5'
  slot: '0xc1488d1c563cbda5ad979d895a5845001a58a55ce7a51410e53ab48401e813f7'
  is: '0x000000000000000000000000000000000000000000000000013d772605614000'
  says: depositor 0xb1620466 holds 0.0894 WETH in the balance map at slot 11
  for:
  - what
  - whose
- id: direct-eth-user
  call: '0x2222222216460df561c56bb450bd7847baa1f7b5'
  data: '0x4782f779000000000000000000000000b162046627dd7251171bd6c3d4e5c473d4507dd9000000000000000000000000000000000000000000000000013d772605614000'
  from: '0xb162046627dd7251171bd6c3d4e5c473d4507dd9'
  is: 0x
  says: the depositor withdraws its balance as ETH by a direct call
  for:
  - justification
  - what
- id: direct-token-user
  call: '0x2222222216460df561c56bb450bd7847baa1f7b5'
  data: '0xd9caed12000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000b162046627dd7251171bd6c3d4e5c473d4507dd9000000000000000000000000000000000000000000000000013d772605614000'
  from: '0xb162046627dd7251171bd6c3d4e5c473d4507dd9'
  is: 0x
  says: the depositor withdraws its balance as a token by a direct call
  for:
  - action
  - justification
  - what
- id: direct-eth-other
  call: '0x2222222216460df561c56bb450bd7847baa1f7b5'
  data: '0x4782f779000000000000000000000000b162046627dd7251171bd6c3d4e5c473d4507dd9000000000000000000000000000000000000000000000000013d772605614000'
  from: '0x57e78a658145a2966ac4401bef1fb80849465a36'
  reverts_with: 'FalconSwapV2: Insufficient Balance'
  says: another caller cannot take that balance
  for:
  - evidence-1
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22222222-b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-29, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified relayed-trade contract: the recovered key is the depositor whose balance (slot 11) the
    signed call debits, not a stored signer (relayers are checked as senders, set by the owner). withdrawETH and
    withdraw(token) let the same depositor take out the same balance to any recipient with no signature. Moved from
    rotate-signer-before-migrating to signed-shortcut-lost, INFORMATIONAL PQ-19, impact liveness. Holds about $3.8k
    (whose open). Stays a candidate (bytecode only). The second refuter agreed with the redraft.'
- who: "reader-29"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs as stated: a listed relayer's signed withdrawal succeeded, there is no ERC-1271 selector, and the depositor withdraws its own slot-11 balance directly while another caller reverts. PQ-19 as an INFORMATIONAL migration notice with liveness impact follows the rules, since the direct ERC-20 withdraw remains."
  claims: "0bec52c6696a4fed251711b22406b855726b721e0c40a0d77f371393c390d0a1"
related: []
---

## What happens

This contract holds users' deposits and lets a listed relayer spend a user's balance on that user's ECDSA signature. A user whose account moves to real code can no longer sign it; an EIP-7702 delegation keeps working. The user still withdraws the same balance by a direct call.

## Evidence

- [Code](https://etherscan.io/address/0x2222222216460df561c56bb450bd7847baa1f7b5#code): unverified; no ERC-1271 check, and direct withdraw functions debit the caller's own balance.
- [A signed withdrawal](https://etherscan.io/tx/0x97805a1d9393b038e838041ea3053fccbfe3232479dceb01b061c767382ff707) sent by a listed relayer.

## Reviewer notes

### Mechanism

Unverified code. Selector 0x8ccce5a1 (and 0x3c9748d0) take token, amount, a word and a signature; they require msg.sender to be a relayer (isRelayer, set by the owner with setRelayer), mark the signature used, recover the signer with ecrecover (staticcall forwarding all gas) and debit the signer's balance in the per-user map at slot 11. withdraw(address,address,uint256) and withdrawETH(address,uint256) debit the caller's own slot-11 balance with no signature; withdrawETH sends ETH with a 2,300-gas transfer, withdraw sends the token by an ERC-20 call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-17 (the row's old issue): the relayer list is the sender check, not a recovered key; no signer key exists to rotate.
- Ruled out: ERC-1271: selector 0x1626ba7e is absent from the code.
- Ruled out: funds-locked: withdrawETH uses a 2,300-gas transfer, but withdraw(token) pays by an ERC-20 call with no signature, so a migrated user still exits.
- Ruled out: PQ-15: the signature is checked and used in the same relayed call.
- Ruled out: PQ-14: the recovery forwards all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
