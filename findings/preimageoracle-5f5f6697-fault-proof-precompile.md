---
id: preimageoracle-5f5f6697-fault-proof-precompile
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
  address: "0x5f5f669747b58b77f7c9536539730f4b7b7708e7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x5f5f669747b58b77f7c9536539730f4b7b7708e7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 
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
  selector: "0x5f5f669747b58b77f7c9536539730f4b7b7708e7"
  fn: loadPrecompilePreimagePart(uint256,address,uint64,bytes)
  says: "the contract has the function that loads a precompile's answer for a caller-chosen precompile"
  for: [what, evidence-1]
- id: game-vm
  call: "0xf671f4ce21174c121724b0c99fc150eb60ca95ac"
  fn: vm()(address)
  is: "0x5f162b76593ad225d39b46fda80424b4036111cb"
  says: "a game of chain 1679 created before the block runs this VM"
  for: [evidence-3, notes]
- id: vm-oracle
  call: "0x5f162b76593ad225d39b46fda80424b4036111cb"
  fn: oracle()(address)
  is: "0x5f5f669747b58b77f7c9536539730f4b7b7708e7"
  says: "that VM reads preimages from this contract"
  for: [what, evidence-3]
- id: in-use
  logs: "0x6c00fba0d59747d22a9a78ee4eb08dd39390c86c"
  topic: "0x5b565efe82411da98814f356d0e7bcb8f0219b8d970307c5afb4a6903a8b2e35"
  from: 25790999
  to: 26438999
  min: 1
  says: "the factory of chain 1679 created dispute games in the 90 days to the block"
  for: [justification, notes]
- id: permissioned
  call: "0xf671f4ce21174c121724b0c99fc150eb60ca95ac"
  fn: proposer()(address)
  is: "0x9efa9f4de191918e9e24c70c55282afd20da8784"
  says: "chain 1679's game names a proposer: only permissioned actors play it"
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
  command: "ETH_RPC_URL=<archive node> uv run --with coincurve --with pycryptodome python s1_check.py 26438999 0x5f5f669747b58b77f7c9536539730f4b7b7708e7"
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
  claims: "bbf8e03e6c607996d048f7cfdc3df7a51bb6b6df0ccaa27b0773ba2a5c3b93f1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Code facts corrected: this address has no verified source of its own and the card quotes none; the issue, rating and other claims hold as the checks show."
  claims: "8148e822a7a6472f6fdc23ae7832994dc818fef9a365816e83938188b325ec44"
related: []
---

## What happens

Fault proofs for the OP Stack chain chain 1679 read recovered signers from L1's precompile here. With code at the address on L1 the answer is empty, and a dispute can go wrong. No amendment helps: only that address's code vouches, a cheater picks its own, and gas is not the cause.

## Evidence

- The [code](https://etherscan.io/address/0x5f5f669747b58b77f7c9536539730f4b7b7708e7#code) has `loadPrecompilePreimagePart`, which calls the precompile the caller names and keeps its answer.
- Loaded at the block with code at the signer, it keeps an empty answer instead of the address ([record](https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/s1-check-at-block.txt)).
- chain 1679's dispute games reach it through their VM's `oracle()` ([game](https://etherscan.io/address/0xf671f4ce21174c121724b0c99fc150eb60ca95ac)).

## Reviewer notes

### Mechanism

`loadPrecompilePreimagePart` hashes the precompile address, the required gas and the input into a type-6 key, static-calls the precompile named in the call with all remaining gas, and stores the status byte and the output as the preimage. The fault-proof program asks for `ecrecover` this way; the on-chain step then reads the stored answer. The key holds no L1 account state, so after EIP-8151 the stored answer for a recovery of an address with real code on L1 is empty, while the L2 execution, which never saw that code, got the address.

### Checks

- Etherscan shows source for 0x5f5f669747b58b77f7c9536539730f4b7b7708e7 only as a Similar Match of 0x5b9bef4d8c36fb013c70d0a6f455807c6bd5270b (PreimageOracle), so this address has no verified source of its own.
- Block 26,438,999: every factory that created games in the 90 days to the block, its respected game, the game's `vm()` and the VM's `oracle()` ([consumers](https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/consumers-at-block.json)). This contract serves 1 chain: chain 1679 (permissioned, 301 games in 90 days, $0).
- Value is what a false root could release: each chain's portal, ETH lockbox and standard bridge at the block, ETH and the priced tokens ([values](https://github.com/CPerezz/pq-chain-analysis/blob/378844f93c1b600646b45229266bfa063eb3a0e2/studies/eip-8151-impact/results/area-s/escrow.json); addresses from the chain's SystemConfig where it answers, else from the Superchain registry or L2BEAT); not established for chain 1679 (portal not found).
- Executed with `eth_simulateV1` at the block and the study's behaviour wrapper at `0x01` ([script](https://github.com/CPerezz/pq-chain-analysis/blob/86507b9d77f948595a7f41dca46bd53fe22a9f45/studies/eip-8151-impact/results/area-s/scripts/s1_check.py)). The contract has never received a transaction, so no preimage was ever loaded on mainnet.

### History

- 2026-11-25: reported and executed (study eip-8151-impact, area S: static flag, manufactured calls, dispute game factories).
- 2026-11-25: reviewed by a refuter agent; value evidence committed and two value notes corrected; settled as reproduced.
- 2026-11-25: the code was verified on Blockscout after the card was written; name and code updated, id renamed.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-27: code facts corrected (#5760): this address has no verified source of its own. Nothing else changes.
