---
id: gntdeposit-98d3ca65-signature-rechecked
format: 2
title: Golem providers go unpaid if a requestor moves its account to real code
status: candidate
severity: CRITICAL
justification: "No update path: a requestor that moves to real code voids its signed payments, and providers who did the work go unpaid."
category: voided-by-migration
pattern: PQ-15
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  name: "GNTDeposit"
  project: golem
  label:
  code: verified
  code_url: https://etherscan.io/address/0x98d3ca6528a2532ffd9bdef50f92189568932570#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
  last:
impact: funds-loss
action: Settle any open subtask claims now, and take future deposits only in a version that also accepts ERC-1271 signatures.
evidence_level: source
checks:
- id: recover
  source: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  file: GNTDeposit.sol
  line: 300
  has: return _from == ecrecover(
  says: the requestor's signature is checked with ecrecover only
  for:
  - what
  - evidence-1
  - justification
  - action
- id: subtask-check
  source: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  file: GNTDeposit.sol
  line: 183
  has: require(_isValidSignature(_requestor, _provider, _amount, _subtask_id, _v, _r, _s), "Invalid signature");
  says: reimburseForSubtask pays only on the requestor's signature for that provider and subtask
  for:
  - what
  - evidence-1
- id: subtask-pay
  source: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  file: GNTDeposit.sol
  line: 185
  has: _reimburse(_requestor, _provider, _reimburse_amount);
  says: the provider is paid from the requestor's deposit
  for:
  - what
  - evidence-1
  - whose
- id: nopayment-check
  source: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  file: GNTDeposit.sol
  line: 210
  has: require(_isValidSignature(_requestor, _provider, _amount[i], _subtask_id[i], _v[i], _r[i], _s[i]), "Invalid signature");
  says: reimburseForNoPayment checks every one of the requestor's signatures the same way
  for:
  - what
- id: only-concent
  source: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  file: GNTDeposit.sol
  line: 69
  has: require(msg.sender == concent, "Concent only method");
  says: only the Concent service calls the payouts, not the requestor
  for:
  - what
  - justification
- id: unlock-delay
  source: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  file: GNTDeposit.sol
  line: 133
  has: locked_until[msg.sender] = block.timestamp + withdrawal_delay;
  says: a requestor must unlock and wait before withdrawing, so it cannot take its deposit back at once
  for:
  - what
  - notes
- id: delay
  call: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  fn: withdrawal_delay()(uint256)
  is: "172800"
  says: the wait is 172,800 seconds, two days
  for:
  - notes
- id: payout
  tx: "0x3e9a319ee6dcd9428d3d86d4e6bfda09303b6a3007f50c64666c612903be708f"
  ok: true
  says: a reimbursement of a provider from a requestor's deposit succeeded at block 9,583,950
  for:
  - evidence-2
- id: payout-log
  logs: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  topic: "0x5e73339b88b13a2882423746a5db6cbef7a80b5cfc43dfeaf6a54ff944f6a998"
  from: 9583950
  to: 9583950
  count: 1
  says: that transaction emitted ReimburseForSubtask
  for:
  - evidence-2
- id: held
  call: "0xa7dfb33234098c66fde44907e918dad70a3f211c"
  fn: balanceOf(address)(uint256)
  args:
  - "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  is: "151823851834199135977"
  says: the contract holds about 151.8 GNTB of requestors' deposits
  for:
  - evidence-3
  - whose
- id: depositor
  call: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  fn: balanceOf(address)(uint256)
  args:
  - "0xe5dd2b19e70660937ae538aa3c557a6adaee1ac1"
  is: "41600000000000000000"
  says: one requestor still holds 41.6 GNTB here
  for:
  - evidence-3
- id: depositor-locked
  call: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  fn: isLocked(address)(bool)
  args:
  - "0xe5dd2b19e70660937ae538aa3c557a6adaee1ac1"
  is: "true"
  says: that deposit is locked
  for:
  - evidence-3
  - notes
- id: project
  call: "0xa7dfb33234098c66fde44907e918dad70a3f211c"
  fn: name()(string)
  is: Golem Network Token Batching
  says: the deposits are in Golem's token
  for:
  - project
sources:
- who: "skylenet:T-01a279ee-a373-77c4-ba6b-41a00411e77f, Anthropic Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

A Golem requestor signs a payment to a provider for a subtask. Once the work is done, Golem's Concent service has the contract pay the provider from the requestor's locked deposit, checking the signature with ecrecover only. If the requestor's account has real code by then, the provider goes unpaid.

## Evidence

- [reimburseForSubtask](https://repo.sourcify.dev/1/0x98d3ca6528a2532ffd9bdef50f92189568932570) pays a provider from the requestor's deposit only when ecrecover returns the requestor.
- [A provider was reimbursed](https://etherscan.io/tx/0x3e9a319ee6dcd9428d3d86d4e6bfda09303b6a3007f50c64666c612903be708f) from a requestor's deposit through this path in February 2020.
- [The contract](https://etherscan.io/address/0x98d3ca6528a2532ffd9bdef50f92189568932570) holds about 151.8 GNTB of deposits; one locked deposit alone is 41.6 GNTB.

## Reviewer notes

### Mechanism

reimburseForSubtask (lines 170-187) and reimburseForNoPayment (lines 189-219), callable only by the Concent address (line 69), check the requestor's signature over (this contract, requestor, provider, amount, subtask id) with _isValidSignature (lines 283-301), which compares the requestor with a plain ecrecover (line 300), then move the amount from the requestor's balance to the provider (lines 252-267). There is no ERC-1271 path and no upgrade path; the owner can only replace the Concent address and limits (lines 106-129). Under EIP-8151 a requestor whose account has real code recovers to nothing, so a signed payment the provider already worked for stops paying. The requestor gains from that and will not vouch, and Concent, which sends the call, cannot vouch for it, so the amended text does not help the provider. A requestor cannot take its deposit back at once: it must call unlock and wait 172,800 seconds (lines 132-135, 152-157), so migrating gives it a way out that the lock does not.

### Checks

- Header facts: this address alone, at block 26,650,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py). Found by reading Golem's Concent deposit, a contract that pays one party on another party's earlier signature.
- Logs read through Blockscout for this address: 2,266 ReimburseForSubtask and 132 ReimburseForNoPayment events, from block 9,088,586 to 9,583,950; 65 depositors, 61 with a balance at the block, most of them locked.
- The only calls in the 90 days to the block: none; the last successful call was an unlock in January 2024, and five calls in September 2025 failed.
- Ruled out: an ERC-1271 path or a second signer: _isValidSignature uses ecrecover only (lines 283-301).
- Ruled out: a fix by the owner: no function replaces the signature check.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: judged for discover task #3424.
