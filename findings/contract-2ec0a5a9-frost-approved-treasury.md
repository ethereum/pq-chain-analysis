---
id: contract-2ec0a5a9-frost-approved-treasury
format: 2
title: A reward treasury's payouts are gated by a forgeable 3-of-3 FROST signature
status: confirmed
severity: CRITICAL
justification: A forged FROST signature gets any operation approved for the treasury; the contract has no admin to fix it.
category: quantum-exposure
pattern: PQ-11
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2#code
  proxy_of:
  copies: 2
  family: "0xc1597becfcd47bf107e655e33070bfbd327215cffb83aa5f04f3e59bdc4c0b51"
  upgradeable: "no"
  admin: none
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 3
  last:
impact: funds-loss
action: Stand up a new treasury custody group on a post-quantum scheme and move the reward distributor to it; this address cannot be changed.
evidence_level: onchain
checks:
- id: coordinator
  call: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  fn: coordinator()(address)
  is: "0x1e7aaacbda6af49398198e74ad255fea8e159fbd"
  says: the contract's FROST signing coordinator is the same one the custody DAO 0x4e677e6d uses
  for: [what, evidence-1]
- id: threshold
  call: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  fn: threshold()(uint256)
  is: 3
  says: a 3-of-3 FROST group approves operations here
  for: [what]
- id: caller
  bytecode: "0x16422b0b34e0d635115819404b43e60a78d20d45"
  has: "7f0000000000000000000000002ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  says: the reward-distributor contract (incomeVault 0x16422B0b...) has this address baked in as a fixed constant
  for: [evidence-2, notes]
- id: claim-log
  logs: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  topic: "0x001d1d6b8d664ddc069841e54d003c4a632a7392aa33ef7f83806380c2bc6873"
  from: 26572197
  to: 26573054
  count: 2
  has: "16422b0b34e0d635115819404b43e60a78d20d45"
  says: in both of the treasury's transactions this gate emitted its claim event naming the treasury as executor
  for: [what, evidence-3, notes]
- id: approved-selector
  selector: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  fn: approvedOperations(bytes32)
  says: approvedOperations is a public getter
  for: [what]
- id: approve-call-site
  bytecode: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  has: "01e7aaacbda6af49398198e74ad255fea8e159fbd"
  says: the approval function calls out to the coordinator address before recording an operation as approved
  for: [notes]
- id: no-upgrade
  selector: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no UUPS upgrade function
  for: [upgradeable, justification, action]
- id: no-upgrade-to
  selector: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for: [upgradeable, justification, action]
- id: no-owner
  selector: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  fn: owner()
  absent: true
  says: the code has no owner function
  for: [admin, justification, action]
- id: no-proxy
  storage: "0x2ec0a5a958d6d1875879c39f0c9f58d581a900d2"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for: [proxy_of, upgradeable, justification, action]
- id: copy-code
  code: "0x9ad02a6bf4c092f78f5875c94ec7555e8a0bb25b"
  is: contract
  bytes: 3975
  says: the second copy of this code (0x9ad02a6b..., created at block 26,573,709 through a different federation factory) runs byte-identical code
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok; the payout-flow claim is settled by the gate's claim events in the treasury's two transactions, which name the treasury as executor."
  claims: "fac31b43f8090c460398bd3b865e94334eb01532a2b992fdd8eeccc9dc620e92"
- who: "skylenet:T-01a2af0a-3cab-714c-83e1-be8b29d84128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate uses the same FROST coordinator with threshold 3 of 3 participants, the treasury claims through it, and the gate and treasury have no owner or upgrade path."
  claims: "fac31b43f8090c460398bd3b865e94334eb01532a2b992fdd8eeccc9dc620e92"
related: []
---

## What happens

This contract records operations a 3-of-3 FROST group has approved, letting the named address consume one, once. A reward treasury claims approved operations from it. A quantum attacker who recovers the group's secret could approve any operation, with nothing here to stop it.

## Evidence

- The contract's FROST [coordinator](https://etherscan.io/address/0x1e7aaacbda6af49398198e74ad255fea8e159fbd#code) is the same fixed address the sibling custody DAO at `0x4e677e6d...` uses, with the same approve-then-record logic.
- The [reward treasury](https://etherscan.io/address/0x16422b0b34e0d635115819404b43e60a78d20d45#code) has this address baked in as a fixed constant in its own bytecode.
- [Transaction 0x58549e3b](https://etherscan.io/tx/0x58549e3b6f8ab4c9b04b2e03f03de00abbe7dced46c1f9a6c0bf5c83b10c81bd) is one of two where the reward treasury claims an approved operation from this gate; its claim event names the treasury as executor.

## Reviewer notes

### Mechanism

Same `approve(sessionId, opId, executor)` / `claim(opId)` pair as `contract-4e677e6d-frost-approved-withdrawal`, with `threshold() == 3` and `getParticipants()` returning `0x46CbF096..., 0xBa3D6088..., 0x200e2E1c...`. The reward treasury `0x16422B0b...` (selectors `treasury()`, `incomeVault()`, `rewardToken()`, `authorizedPayers(address)`, `operationNonce()`) claims approved operations from this address, one claim per transaction in two transactions at blocks 26,572,197 and 26,573,054, each ending in this gate's claim event naming the treasury as executor. A forged FROST signature over any session lets an attacker approve an arbitrary operation and claim it under an address they control, the same way as the sibling DAO.

### Checks

- Header facts from `tools/new_finding.py` at block 26,590,000; created at block 26,571,107 by the deployer EOA `0x46CbF096...`; 3 direct transactions in the last 90 days.
- The second copy, `0x9ad02a6bf4c092f78f5875c94ec7555e8a0bb25b`, was created at block 26,573,709 by a different chain of factories (a `deployFederation` call through `0x105A1fc4...`), has the identical `resultHash()` and `participantsHash()` as this address (same group, same 3 participants), and has had zero direct or internal transactions to it since construction (re-checked on Blockscout: no transactions to it, its only internal entries are its own creation-time staticcalls); `activity.txs_90d` and `value.usd` above cover this address only; the copy is not separately filed, per AGENTS.md ("each copy in use is its own finding").
- The treasury itself (`0x16422B0b...`, 4,898 bytes of runtime code) has no `owner()`, `upgradeTo` or `upgradeToAndCall` selector and an empty EIP-1967 slot (read at block 26,590,000): it cannot be repointed to a different gate, so a redeployment is the only fix.
- Not established: whether the operations the treasury claimed moved funds downstream; `value.usd` is $0 at block 26,590,000 (treasury and reward token both hold nothing yet).

### History

- 2026-12-09: reported; created at block 26,571,107, deployed after the study's snapshot (task #465).
- 2026-12-09: confirmed for #671 by a participant other than the finder (parithosh:01a25bae-faff). Corrected the treasury's call blocks to 26,572,197 and 26,573,054 (the filed numbers were this gate's own coordinator callouts) and added the claim-log check showing the gate's claim event names the treasury as executor in both of its transactions; the treasury's own immutability was read from its bytecode, so a redeployment is the only fix and CRITICAL stands.
