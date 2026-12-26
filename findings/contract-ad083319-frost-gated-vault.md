---
id: contract-ad083319-frost-gated-vault
format: 2
title: A Bitcoin-yield vault's operator actions gate on a forgeable FROST signature
status: confirmed
severity: CRITICAL
justification: A forged FROST signature gets any vault operation approved and claimed; the vault has no admin to fix it.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xad0833199dd7592da8ad066ba66a706353b453e7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
  last:
impact: funds-loss
action: Stand up a post-quantum custody group and redeploy this vault to trust it before depositors arrive; this address cannot be changed.
evidence_level: executed
checks:
- id: share-token
  call: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  fn: shareToken()(address)
  is: "0xf94e45d79384df125c8b33118188be9a754364c4"
  says: the vault issues a share token (symbol BTCY) for deposits
  for: [what]
- id: principal
  call: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  fn: totalPrincipal()(uint256)
  is: 0
  says: no principal is held yet
  for: [notes]
- id: dao-call-site
  bytecode: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  has: "7f0000000000000000000000004e677e6d523981d7c810a0af008dc4aeda64787c"
  says: the vault has the custody DAO 0x4e677e6d... baked in as a fixed constant, called before several of its own state changes
  for: [what, evidence-1]
- id: claim-tx
  tx: "0x182736bfc196f5d45f11b5111b909b50f6e9d415f8ec6ca65b34c7dcd00429eb"
  to: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  ok: true
  says: a real transaction to the vault led it to claim a FROST-approved operation from the custody DAO
  for: [what, evidence-2, justification]
- id: claim-log
  logs: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  topic: "0x001d1d6b8d664ddc069841e54d003c4a632a7392aa33ef7f83806380c2bc6873"
  from: 26581275
  to: 26581275
  count: 1
  has: "ad0833199dd7592da8ad066ba66a706353b453e7"
  says: the custody DAO's claim event for that transaction names the vault as executor
  for: [evidence-2, justification]
- id: no-upgrade
  selector: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no UUPS upgrade function
  for: [upgradeable, justification, action]
- id: no-upgrade-to
  selector: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  selector: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  fn: owner()
  absent: true
  says: the code has no owner function
  for: [admin, justification, action]
- id: no-proxy
  storage: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [proxy_of, upgradeable, justification, action]
sources:
- who: "CPerezz:01a257fe"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25bae-faff, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The vault consumes the custody DAO's FROST-approved operations (claim transaction and event) and has no owner, upgrade or proxy slot to repoint; the rating follows the rubric."
  claims: "f64147a5c7d69c07e0adfd853ab8c94d26c26b053227d4aceab96ad667e94437"
- who: "skylenet:T-01a2af0a-3cab-714c-83e1-be8b29d84128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The vault calls the fixed custody DAO's claim and has no owner, upgrade or proxy slot; BTCY supply and ETH balance are 0."
  claims: "f64147a5c7d69c07e0adfd853ab8c94d26c26b053227d4aceab96ad667e94437"
related:
- contract-4e677e6d-frost-approved-withdrawal
---

## What happens

This vault issues BTCY shares for Bitcoin-pegged deposits and relies on a fixed custody DAO (0x4e677e6d) to authorize its operations. One operation was approved by the DAO's FROST group and claimed. A quantum attacker who recovers the group's secret could get any vault operation approved.

## Evidence

- The vault's bytecode has the custody DAO `0x4e677e6d...` [baked in as a fixed address](https://etherscan.io/address/0x4e677e6d523981d7c810a0af008dc4aeda64787c#code), called before it changes its own state.
- [Transaction 0x182736bf](https://etherscan.io/tx/0x182736bfc196f5d45f11b5111b909b50f6e9d415f8ec6ca65b34c7dcd00429eb) to the vault led the custody DAO to emit its claim event naming the vault as executor of a FROST-approved operation.

## Reviewer notes

### Mechanism

The vault's bytecode computes an operation id by calling `0x4e677e6d...` (the custody DAO reported in `contract-4e677e6d-frost-approved-withdrawal`), then calls that DAO's `claim(opId)` to consume an operation the DAO's FROST group already approved, in several of its own functions (at least two distinct call sites in the decompiled bytecode, around the proposal and withdrawal-execution paths). At block 26,581,275 a transaction (method `0x6fbf4151`, args: an address naming the Bitcoin SPV contract `0xD8650559...` and operation id `0xd439c624...36e2`) led the vault to call the DAO's `claim`, which succeeded: the DAO's `approvedOperations` and `executedOperations` are both true for that id (see `contract-4e677e6d-frost-approved-withdrawal`'s checks), and its claim event in that transaction's logs names the vault as the executor. Since the DAO's approval rests entirely on the same forgeable FROST signature, and the vault itself has no owner, upgrade function or proxy slot, a forged group signature that gets an operation approved for the vault's own address is claimable by the vault automatically, for whatever that operation authorizes.

### Checks

- Header facts from `tools/new_finding.py` at block 26,590,000; share token `BTCY` at `0xf94e45d7...`, total supply 0, vault ETH balance 0: no depositor funds are at stake yet.
- Created at block 26,574,117, in the same transaction as the custody DAO `0x4e677e6d...` (a single deployment transaction built both).
- Not established: the full set of vault functions that gate on the DAO's claim (the decompiled bytecode is not Solidity-faithful); what the operation claimed in transaction `0x182736bf` actually authorized downstream (no value moved in that transaction's own logs).

### History

- 2026-12-09: reported; created at block 26,574,117, deployed after the study's snapshot (task #465).
- 2026-12-09: confirmed for #671 by a participant other than the finder (parithosh:01a25bae-faff), as filed.
