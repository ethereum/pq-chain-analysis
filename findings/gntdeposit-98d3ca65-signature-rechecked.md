---
id: gntdeposit-98d3ca65-signature-rechecked
format: 2
title: Golem providers go unpaid if a requestor moves its account to real code
status: confirmed
severity: CRITICAL
justification: "No update path: only the requestor's own code could vouch for its signed payments, which providers cannot make it do."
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
- id: comm
  source: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  file: GNTDeposit.sol
  line: 246
  has: _reimburse(_from, coldwallet, _amount);
  says: reimburseForCommunication moves a depositor's balance to the coldwallet with no signature
  for:
  - what
  - justification
- id: comm-concent
  source: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  file: GNTDeposit.sol
  lines:
  - 239
  - 245
  has: onlyConcent
  says: that function, too, is Concent's alone
  for:
  - justification
- id: concent
  call: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  fn: concent()(address)
  is: "0x9a7dcf55e2caaa85026cf65e5375a89d430f48e7"
  says: Concent is the account 0x9a7d...48e7
  for:
  - what
  - justification
  - notes
- id: coldwallet
  call: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  fn: coldwallet()(address)
  is: "0x9a7dcf55e2caaa85026cf65e5375a89d430f48e7"
  says: the coldwallet is the same account
  for:
  - what
  - justification
- id: concent-code
  code: "0x9a7dcf55e2caaa85026cf65e5375a89d430f48e7"
  is: empty
  says: that account has no code
  for:
  - notes
- id: concent-nonce
  nonce: "0x9a7dcf55e2caaa85026cf65e5375a89d430f48e7"
  is: 2504
  says: it has sent 2,504 transactions
  for:
  - what
  - notes
- id: concent-nonce-2020
  nonce: "0x9a7dcf55e2caaa85026cf65e5375a89d430f48e7"
  is: 2504
  at: 9600000
  says: 'the same count at block 9,600,000 (March 2020): silent since then'
  for:
  - what
  - notes
- id: set-concent
  source: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  file: GNTDeposit.sol
  line: 106
  has: function transferConcent(address _newConcent) onlyOwner external {
  says: the owner can replace Concent
  for:
  - notes
- id: owner-code
  code: "0x7da82c7ab4771ff031b66538d2fb9b0b047f6cf9"
  is: contract
  bytes: 4694
  says: the owner is a contract
  for:
  - notes
- id: no-upgrade
  selector: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - justification
  - notes
- id: no-impl
  storage: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - justification
  - notes
- id: no-1271
  bytecode: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - notes
- id: withdraw-gate
  source: "0x98d3ca6528a2532ffd9bdef50f92189568932570"
  file: GNTDeposit.sol
  line: 152
  has: function withdraw(address _to) onlyUnlocked external {
  says: a requestor withdraws only after its unlock wait has passed
  for:
  - notes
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
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - justification
sources:
- who: "skylenet:T-01a279ee-a373-77c4-ba6b-41a00411e77f, Anthropic Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Payout needs requestor ecrecover only (GNTDeposit.sol:183,300; no 1271 bytes); no upgradeTo, empty EIP-1967 slot; unsigned path pays coldwallet=Concent, not provider; unlock waits 172,800 s"
  claims: "f292ceea675f242d96a73f5ca4234786c9c00758756273291cadbd749d8b5b08"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Concent pays providers only on the requestor's ecrecover (GNTDeposit 183,210,300; no gas cap, no 1271); provider loses, Concent sends and cannot vouch; no upgrade path"
  claims: "6e53c117701f54da4ce632a780517af477b8a89c0c1e7a0d10398dbb7945ef60"
related: []
---

## What happens

A requestor signs a payment for a provider's subtask; Concent pays it from the requestor's locked deposit, checking ecrecover only. If the requestor's account has real code by then, the payout fails, but Concent can still move the deposit to its own wallet unsigned. Concent is silent since 2020.

## Evidence

- [reimburseForSubtask](https://repo.sourcify.dev/1/0x98d3ca6528a2532ffd9bdef50f92189568932570) pays a provider from the requestor's deposit only when ecrecover returns the requestor.
- [A provider was reimbursed](https://etherscan.io/tx/0x3e9a319ee6dcd9428d3d86d4e6bfda09303b6a3007f50c64666c612903be708f) from a requestor's deposit through this path at block 9,583,950.
- [The contract](https://etherscan.io/address/0x98d3ca6528a2532ffd9bdef50f92189568932570) holds about 151.8 GNTB of deposits; one locked deposit alone is 41.6 GNTB.

## Reviewer notes

### Mechanism

reimburseForSubtask (lines 170-187) and reimburseForNoPayment (lines 189-219), callable only by the Concent address (line 69), check the requestor's signature over (this contract, requestor, provider, amount, subtask id) with _isValidSignature (lines 283-301), which compares the requestor with a plain ecrecover (line 300), then move the amount from the requestor's balance to the provider (lines 252-267). There is no ERC-1271 path and no upgrade path (no upgradeTo, an empty EIP-1967 slot); the owner can only replace the Concent address and limits (lines 106-129). Under EIP-8151 a requestor whose account has real code recovers to nothing, so a signed payment the provider already worked for stops paying. The requestor gains from that and will not vouch, and Concent, which sends the call, cannot vouch for it, so the amended text does not help the provider. Concent is also the coldwallet (0x9a7d...48e7, no code, silent since block 9,600,000), and reimburseForCommunication (lines 239-248) moves any requestor's balance to it with no signature. That moves the money to Concent's own wallet, not to the provider who relied on the signature, so the rating stays CRITICAL: a party that relied on a signature loses unless Concent chooses to pay it. The owner, a contract, can replace Concent (line 106). A requestor cannot take its deposit back at once: it must call unlock and wait 172,800 seconds (lines 132-135, 152-157), so migrating gives it a way out that the lock does not.

### Checks

- Header facts: this address alone, at block 26,650,000.
- Scan: not a row of review/ and no card or triage entry names it (tools/find.py). Found by reading Golem's Concent deposit, a contract that pays one party on another party's earlier signature.
- Ruled out: an ERC-1271 path or a second signer: _isValidSignature uses ecrecover only (lines 283-301).
- Ruled out: a fix by the owner: no function replaces the signature check; the owner can only replace Concent.

### History

- 2026-12-18: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-18: judged for discover task #3424.
- 2026-12-18: confirmed by a second reader; CRITICAL kept: Concent's unsigned path pays Concent's own wallet, not the provider.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
