---
id: contract-4e677e6d-frost-approved-withdrawal
format: 2
title: A custody contract releases vault withdrawals on a forgeable FROST signature
status: confirmed
severity: CRITICAL
justification: A forged FROST signature gets any operation approved for the vault; the contract has no admin to fix it.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x4e677e6d523981d7c810a0af008dc4aeda64787c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 5
  last:
impact: funds-loss
action: Stand up a new custody group on a post-quantum scheme and move the vault's custodians to it; this address cannot be changed.
evidence_level: executed
checks:
- id: coordinator
  call: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: coordinator()(address)
  is: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  says: the contract's FROST signing coordinator is fixed to 0x1e7a...9fbd
  for: [what, evidence-1]
- id: threshold
  call: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: threshold()(uint256)
  is: 2
  says: a 2-of-2 FROST group approves operations here
  for: [what]
- id: approved-real
  call: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: approvedOperations(bytes32)(bool)
  args: ["0xd439c6246ebbbc7d636daea98223eee05f64b73ab77600011481fd8d8ba836e2"]
  is: true
  says: a real operation hash the FROST group approved is recorded true
  for: [what, evidence-2]
- id: executed-real
  call: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: executedOperations(bytes32)(bool)
  args: ["0xd439c6246ebbbc7d636daea98223eee05f64b73ab77600011481fd8d8ba836e2"]
  is: true
  says: that same operation hash has already been consumed, by the vault
  for: [what, evidence-2, justification]
- id: claim-tx
  tx: "0x182736bfc196f5d45f11b5111b909b50f6e9d415f8ec6ca65b34c7dcd00429eb"
  to: "0xad0833199dd7592da8ad066ba66a706353b453e7"
  ok: true
  says: the vault's call that consumed the approved operation succeeded
  for: [evidence-2, action]
- id: approve-call-site
  bytecode: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  has: "01e7aaacbda6af49398198e74ad255fea8e159fbd"
  says: the approval function calls out to the coordinator address before recording an operation as approved
  for: [notes]
- id: approved-selector
  selector: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: approvedOperations(bytes32)
  says: approvedOperations is a public getter
  for: [what]
- id: no-upgrade
  selector: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no UUPS upgrade function
  for: [upgradeable, justification, action]
- id: no-upgrade-to
  selector: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  selector: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
  fn: owner()
  absent: true
  says: the code has no owner function and no selector besides the ones listed by the scaffold
  for: [admin, justification, action]
- id: no-proxy
  storage: "0x4e677e6d523981d7c810a0af008dc4aeda64787c"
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
  note: "tools/verify_card.py, another model, from --prepare: A real FROST-approved operation is recorded approved and executed and the vault's claim transaction succeeded; no update path exists, so the exposure is as claimed."
  claims: "f9c483b247b9ae84f693e2ca6425ed3df7d2bc7d9dbb3b724926a3d900fcd6fb"
- who: "skylenet:T-01a2b168-96db-72f0-b387-4a2e4c8b45e4, DeepSeek"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the notes change: the bytecode check reads 3,975 bytes and the code at block 26,590,000 is 3,975 bytes, matching the header; the corrected size and the rest of the card hold, and CRITICAL stays."
  claims: "60e9f769647a359a24b2530be90347ccc796825909aa8338715f9b82a5fa2492"
related: []
---

## What happens

This contract records operations a 2-of-2 FROST group has approved, and lets the named address consume one, once. A vault relies on it: a withdrawal it approved was claimed. A quantum attacker who recovers the group's secret could approve any withdrawal, with nothing here to stop it.

## Evidence

- The contract's FROST [coordinator](https://etherscan.io/address/0x1e7aaacbda6af49398198e74ad255fea8e159fbd#code) is fixed in its code and checked before an operation is marked approved.
- Operation `0xd439c624...36e2` is recorded `approvedOperations = true` and `executedOperations = true`, consumed by the [vault](https://etherscan.io/address/0xad0833199dd7592da8ad066ba66a706353b453e7#code) in [transaction 0x182736bf](https://etherscan.io/tx/0x182736bfc196f5d45f11b5111b909b50f6e9d415f8ec6ca65b34c7dcd00429eb).

## Reviewer notes

### Mechanism

`approve(sessionId, opId, executor)` (selector `0x370a2ab5`) calls the fixed FROST coordinator `0x1e7aaacb...` to check the session, then records `approvedOperations[opId] = true` with `executor` as the only address allowed to consume it. `claim(opId)` (selector `0x8bae850f`) requires `approvedOperations[opId]` true, `executedOperations[opId]` false, and `msg.sender == executor`, then sets `executedOperations[opId] = true` and emits `Event_001d1d6b(opId, msg.sender)`. At block 26,588,570 (the latest of several such approvals, deployer `0x46CbF096...` as caller) session 11 approved an operation naming the vault as executor; a transaction with method `0x6fbf4151` from the deployer to the vault (block 26,581,275) led the vault to call `claim` on an earlier-approved operation, which succeeded (both getters read true above, and the event in that transaction's logs names the vault as executor). The security of every approval rests entirely on the FROST coordinator's signature check: a quantum computer that recovers the group's secret from the aggregate public key it has published can forge a valid session result for any `sessionId`/`opId`/`executor` of the attacker's choosing, approve it here, and claim it, with no owner, upgrade function or proxy anywhere in this contract's 3,975 bytes to repoint it to a safer scheme.

### Checks

- Header facts from `tools/new_finding.py` at block 26,590,000; 5 direct transactions in the last 90 days, all from `0x46CbF096...`, all method `0x370a2ab5`.
- The vault (`0xad083319...`), the coordinator (`0x1e7aaacb...`), the BIP-340 verifier (`0xf06b5cd2...`) and the group-key registry (`0x94185d6b...`) are the same system; the latter three are reported separately (triage `contract-1e7aaacb-frost-signing-sessions`, `contract-f06b5cd2-bip340-schnorr-verifier`, `contract-94185d6b-frost-group-key`), which do the curve arithmetic this contract trusts without doing any of its own.
- Not established: the real-dollar value the vault will hold once funded; at block 26,590,000 the vault holds $0 (its share token has 0 supply), so `value.usd` here is $0 and `whose` is the custody operator's design, not yet any depositor's money.

### History

- 2026-12-09: reported; created at block 26,574,117, in the same transaction as the vault (`0x3fF8a8cb...` as the immediate deployer via the factory), deployed after the study's snapshot (task #465).
- 2026-12-09: confirmed for #671 by a participant other than the finder (parithosh:01a25bae-faff). Settled the one question: whether the coordinator's group can be replaced belongs to the coordinator's own finding; this contract cannot be repointed (no owner, upgrade function or proxy).
- 2026-12-26: the notes' code size corrected from 3,976 to 3,975 bytes (skylenet's second reading, #5441).
