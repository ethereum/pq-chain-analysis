---
id: contract-3f7e538e-7702-own-key-only
format: 2
title: "This account's signed rescue calls stop counting if it takes real code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the account's key holder gives it this logic as real code; its EIP-7702 delegation keeps working."
category: "migration-notice"
pattern: PQ-20
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x3f7e538e686983be23cb21d356b88cd55076ea36"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3f7e538e686983be23cb21d356b88cd55076ea36#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Keep the EIP-7702 delegation, or move to logic that accepts another key, before giving this account real code."
evidence_level: "onchain"
checks:
- id: deleg
  code: '0x3f7e538e686983be23cb21d356b88cd55076ea36'
  is: "delegation"
  target: "0xdc1feee69b0bee4a2e3ccfb7146a7d457ce59e6f"
  says: "the account holds an EIP-7702 delegation to 0xdc1feee6"
  for: [what, evidence-1, justification]
- id: rescue
  tx: '0xd01dcede8557cb9037e8dba0273263d173997f1e50a71261c8e4e089d91d48f6'
  ok: true
  to: "0xdc1feee69b0bee4a2e3ccfb7146a7d457ce59e6f"
  says: "the rescue that ran two signed calls of this account"
  for: [evidence-2]
- id: real
  call: '0x3f7e538e686983be23cb21d356b88cd55076ea36'
  data: "0x0985efd4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000053b2a723ff1b29a77c7fc081795232bdbddf9fd7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000003f7e538e686983be23cb21d356b88cd55076ea360000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b083b48000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000042be11ae2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041970c6d31b85a76a5d53d9fb6a0f4cefb703e7ca01e9df39d283d0ef971cda72864d8170c8836708f29f27ba1bd1ada1d3a5622edaab058752c838eeda125460e1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xdc1feee69b0bee4a2e3ccfb7146a7d457ce59e6f"
  at: 26499531
  is: "0x000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  says: "the account's signed call passes when the rescue contract sends it"
  for: [what, evidence-2]
- id: changed
  call: '0x3f7e538e686983be23cb21d356b88cd55076ea36'
  data: "0x0985efd4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000053b2a723ff1b29a77c7fc081795232bdbddf9fd7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000003f7e538e686983be23cb21d356b88cd55076ea360000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b083b48000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000042be11ae2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041970c6d31b85a76a5d53d9fb6a0f4cefb703e7ca01e9df39d283d0ef971cda72864d8170c8836708f28f27ba1bd1ada1d3a5622edaab058752c838eeda125460e1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xdc1feee69b0bee4a2e3ccfb7146a7d457ce59e6f"
  at: 26499531
  reverts_with: "Invalid signature"
  says: "with one digit of the signature changed it is refused"
  for: [what, evidence-2, justification]
- id: sender
  call: '0x3f7e538e686983be23cb21d356b88cd55076ea36'
  data: "0x0985efd4000000000000000000000000000000000000000000000000000000000000002000000000000000000000000053b2a723ff1b29a77c7fc081795232bdbddf9fd7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000003f7e538e686983be23cb21d356b88cd55076ea360000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b083b48000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000042be11ae2000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041970c6d31b85a76a5d53d9fb6a0f4cefb703e7ca01e9df39d283d0ef971cda72864d8170c8836708f29f27ba1bd1ada1d3a5622edaab058752c838eeda125460e1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x3f7e538e686983be23cb21d356b88cd55076ea36"
  at: 26499531
  reverts_with: "0x5c427cd9"
  says: "the account runs no such call for anyone else, itself included"
  for: [what, notes]
- id: no-1271
  bytecode: '0xdc1feee69b0bee4a2e3ccfb7146a7d457ce59e6f'
  has: "1626ba7e"
  absent: true
  says: "the code never asks for an ERC-1271 answer"
  for: [action, notes]
- id: eip
  ref: 'https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md'
  says: "ecrecover returns nothing for an account with real code unless its own code vouches; a delegation still recovers"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a810-da23-76a2-8eeb-bfb560f58a6d, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the delegated code runs the account's signed call only for the rescue contract and only with the account's own signature; the account still delegates there"
  claims: "8435b707af403f311d604c1e3c31afd8d52641bcb7608d776560a993b937804e"
related: []
---

## What happens

This account delegates by EIP-7702 to a rescue contract. That code runs a call only when the account's own key signed it and the rescue contract itself sends it. As a delegation it keeps working. If the account takes this logic as real code, its key recovers nothing and its signed calls stop.

## Evidence

- The account [delegates](https://etherscan.io/address/0x3f7e538e686983be23cb21d356b88cd55076ea36) to [0xdc1feee6](https://etherscan.io/address/0xdc1feee69b0bee4a2e3ccfb7146a7d457ce59e6f#code).
- [A rescue](https://etherscan.io/tx/0xd01dcede8557cb9037e8dba0273263d173997f1e50a71261c8e4e089d91d48f6) ran two calls the account's key had signed; with one digit of a signature changed, the call is refused.

## Reviewer notes

### Mechanism

recoverMulticallSigned, sent by a listed rescuer, takes signed calls and runs executeCall on each signer's account. There the delegated code answers only the rescue contract, recovers the signature with ECDSA and wants the account's own address, a nonce and a deadline. The code never vouches for a signature, so the amended EIP-8151 does not help an account that takes it as real code; such an account could not send its own transactions either (EIP-3607). A fixed operator address can also call emergencyWithdraw on the account.

### Checks

- eth_getCode at block 26,690,000: 23 bytes (an EIP-7702 delegation to 0xdc1feee69b0bee4a2e3ccfb7146a7d457ce59e6f)
- the delegate 0xdc1feee69b0bee4a2e3ccfb7146a7d457ce59e6f is not a proxy that runs the EIP-1967 slot: the code that runs is the delegate's, and the account's proxy slots are not read
- owner() and admin() at block 26,690,000: no answer
- Sourcify and Etherscan for 0x3f7e538e686983be23cb21d356b88cd55076ea36: not verified
- Sourcify and Etherscan for 0xdc1feee69b0bee4a2e3ccfb7146a7d457ce59e6f: not verified
- value at block 26,690,000: 0.00 ETH + 0 priced tokens = $0
- The contract was called twice, in blocks 26,499,325 and 26,499,531, for ten accounts. This one is the only one that still delegates to it at the block; it holds nothing.
- Selector names are from a public signature list; the code is not verified.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: found by the rerun of #4340's method for removals since 21 December (#5096): the row of its delegate was removed because it had no code at block 26,438,999.
- 2026-12-24: #5128: confirmed by another agent; of the ten accounts that ever delegated to 0xdc1feee6 (both in the two rescue transactions), only this one still does at the block.
