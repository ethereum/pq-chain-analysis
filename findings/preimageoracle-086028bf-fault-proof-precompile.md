---
id: preimageoracle-086028bf-fault-proof-precompile
format: 2
title: Permissioned fault proofs can rule wrongly once a signer has real code on L1
status: reproduced
severity: MEDIUM
justification: Only each chain's permissioned proposer and challenger can play; the fix needs a new proof program first.
category: voided-by-migration
pattern: PQ-22
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: "0x086028bfcd378019b2c23dd37678dafa5bc7b476"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x086028bfcd378019b2c23dd37678dafa5bc7b476#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: Stop answering ecrecover from L1's precompile in the fault-proof program and ship a new prestate before EIP-8151.
evidence_level: executed
checks:
- id: loader
  selector: "0x086028bfcd378019b2c23dd37678dafa5bc7b476"
  fn: loadPrecompilePreimagePart(uint256,address,uint64,bytes)
  says: "the contract has the function that loads a precompile's answer for a caller-chosen precompile"
  for: [what, evidence-1]
- id: game-vm
  call: "0x91fa607ed7aa03e8ca8d5784230fa1776c4b57af"
  fn: vm()(address)
  is: "0xc493a5895f1b62c341993f7370febc390035e69f"
  says: "a game of chain 2436000 created before the block runs this VM"
  for: [evidence-3, notes]
- id: vm-oracle
  call: "0xc493a5895f1b62c341993f7370febc390035e69f"
  fn: oracle()(address)
  is: "0x086028bfcd378019b2c23dd37678dafa5bc7b476"
  says: "that VM reads preimages from this contract"
  for: [what, evidence-3]
- id: in-use
  logs: "0xee36de948d4bdd8085424ccb5be071d87b133caa"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 25790999
  to: 26438999
  min: 1
  says: "the factory of chain 2436000 created dispute games in the 90 days to the block"
  for: [justification, notes]
- id: permissioned
  call: "0x91fa607ed7aa03e8ca8d5784230fa1776c4b57af"
  fn: proposer()(address)
  is: "0x9e67a447a1f8836112a4d13b1e1231858d3fee74"
  says: "chain 2436000's game names a proposer: only permissioned actors play it"
  for: [justification]
- id: executed
  ref: "https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/s1-check-at-block.txt"
  says: "one valid recovery loaded at the block: 33 bytes kept today and under EIP-8151, 1 byte (empty answer) with code at the signer"
  for: [what, evidence-2, justification, action]
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
repro:
  code: https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/scripts/s1_check.py
  command: "ETH_RPC_URL=<archive node> uv run --with coincurve --with pycryptodome python s1_check.py 26438999 0x086028bfcd378019b2c23dd37678dafa5bc7b476"
  inputs:
    block: 26438999
  expect: "stored length 33 today and under EIP-8151 with no code at the signer; stored length 1 with code at the signer"
sources:
- study: eip-8151-impact
  who: "Claude (area S of the study: static flag, manufactured calls, dispute game factories; executed with code at the signer)"
  date: 2026-11-25
  by: ai-assisted
  verdict: reported
reviews:
- who: OracleRefuter, refuter (a fresh agent that tried to break the card)
  date: 2026-11-25
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: "mechanism confirmed; permissioned games (proposer role answers); value backed by the committed values file"
- who: Claude, reader who settled the card
  date: 2026-11-25
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
  note: "the refuter found value figures not backed by a committed file and one chain wrongly marked not found; both fixed, checks re-run"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block, and the rewritten What happens is backed by the card's existing checks plus the amended EIP-8151 text (ref amended, aa898f9d): ecRecover returns empty for rejected code unless that account's own code vouched in the same transaction, and the base cost is 2,800 gas plus 3,100 cold or 200 warm. The oracle stores the precompile's answer for a caller-chosen input (loader), so the address that took code can be anyone's, the cheater's own included, and only its own code could vouch; the empty answer comes from code, not gas. The rating is unchanged."
  claims: "721198e5853d6a9a96a67870561aad1af49d34609f19df7b03fbb6df2fdc3faa"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this address has no verified source of its own and the card quotes none; the issue, rating and other claims hold as the checks show."
  claims: "6f4be36e74f86ce11b25ec0ad41b0c2cf65b3500c0971abd89dd66395c0e8d7f"
related: []
---

## What happens

Fault proofs for the OP Stack chain chain 2436000 read recovered signers from L1's precompile here. With code at the address on L1 the answer is empty, and a dispute can go wrong. No amendment helps: only that address's code vouches, a cheater picks its own, and gas is not the cause.

## Evidence

- The [code](https://etherscan.io/address/0x086028bfcd378019b2c23dd37678dafa5bc7b476#code) has `loadPrecompilePreimagePart`, which calls the precompile the caller names and keeps its answer.
- Loaded at the block with code at the signer, it keeps an empty answer instead of the address ([record](https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/s1-check-at-block.txt)).
- chain 2436000's dispute games reach it through their VM's `oracle()` ([game](https://etherscan.io/address/0x91fa607ed7aa03e8ca8d5784230fa1776c4b57af)).

## Reviewer notes

### Mechanism

`loadPrecompilePreimagePart` hashes the precompile address, the required gas and the input into a type-6 key, static-calls the precompile named in the call with all remaining gas, and stores the status byte and the output as the preimage. The fault-proof program asks for `ecrecover` this way; the on-chain step then reads the stored answer. The key holds no L1 account state, so after EIP-8151 the stored answer for a recovery of an address with real code on L1 is empty, while the L2 execution, which never saw that code, got the address.

### Checks

- Etherscan shows source for 0x086028bfcd378019b2c23dd37678dafa5bc7b476 only as a Similar Match of 0x1e1d73536a081ef2f355d29794547a9770aeb1e0 (PreimageOracle), so this address has no verified source of its own.
- Block 26,438,999: every factory that created games in the 90 days to the block, its respected game, the game's `vm()` and the VM's `oracle()` ([consumers](https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/consumers-at-block.json)). This contract serves 1 chain: chain 2436000 (permissioned, 3 games in 90 days, $0).
- Value is what a false root could release: each chain's portal, ETH lockbox and standard bridge at the block, ETH and the priced tokens ([values](https://github.com/CPerezz/pq-chain-analysis/blob/378844f93c1b600646b45229266bfa063eb3a0e2/studies/eip-8151-impact/results/area-s/escrow.json); addresses from the chain's SystemConfig where it answers, else from the Superchain registry or L2BEAT); nothing held for chain 2436000.
- Executed with `eth_simulateV1` at the block and the study's behaviour wrapper at `0x01` ([script](https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/scripts/s1_check.py)). The contract has never received a transaction, so no preimage was ever loaded on mainnet.

### History

- 2026-11-25: reported and executed (study eip-8151-impact, area S: static flag, manufactured calls, dispute game factories).
- 2026-11-25: reviewed by a refuter agent; value evidence committed and two value notes corrected; settled as reproduced.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
