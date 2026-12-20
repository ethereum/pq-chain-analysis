---
id: logofclaimedmevblocks-00000000-signed-shortcut-lost
format: 2
title: MEV producers must withdraw before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A migrating producer loses signed payouts; its only other ETH exit has a 2,300-gas limit.
category: migration-notice
pattern: PQ-16
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  name: LogOfClaimedMEVBlocks
  code: verified
  code_url: https://etherscan.io/address/0x0000000020e0a4bc775eb0cbefc7cfbeafc88444#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Tell producers to withdraw their deposits before moving accounts to real code; withdrawUpTo sends ETH with
  only 2,300 gas.
evidence_level: source
checks:
- id: stipend
  bytecode: '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  has: 6108fc02
  says: the code's ETH sends use the 2,300-gas stipend (PUSH2 0x08fc MUL of transfer)
  for:
  - action
  - justification
  - what
- id: ecdsa
  source: '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  file: LogOfClaimedMEVBlocks.sol
  line: 70
  has: v,r,s) == mevProducerAddress) {
  says: submitClaim pays only when the work order's ECDSA signature recovers to the producer named in the call
  for:
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  file: LogOfClaimedMEVBlocks.sol
  line: 67
  has: msg.sender == miningPoolAddress
  says: the pool named in the order may submit the claim itself
  for:
  - justification
- id: pay
  source: '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 71
  - 75
  has: miningPoolAddress.transfer(blockPayment);
  says: a matching claim moves blockPayment from the producer's deposit to the pool, with no check of the producer's
    lock
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  file: LogOfClaimedMEVBlocks.sol
  line: 35
  has: depositedEther[msg.sender] += msg.value;
  says: deposits are credited to the producers who send them
  for:
  - whose
- id: withdraw
  source: '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 41
  - 50
  has: msg.sender.transfer(etherAmount);
  says: withdrawUpTo pays the caller its own deposit after its lock, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: operator-set
  source: '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  file: LogOfClaimedMEVBlocks.sol
  line: 23
  has: blockSubmissionsOperator[msg.sender] = newBlockSubmissionsOperator;
  says: any address sets its own claim operator, keyed to the caller, with no signature recovered
  for:
  - notes
- id: operator-submit
  source: '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  file: LogOfClaimedMEVBlocks.sol
  line: 67
  has: msg.sender == blockSubmissionsOperator[miningPoolAddress]
  says: the pool's operator may also send submitClaim
  for:
  - notes
- id: pool-signed
  source: '0x0000000020e0a4bc775eb0cbefc7cfbeafc88444'
  file: LogOfClaimedMEVBlocks.sol
  line: 68
  has: blockPayment, miningPoolAddress));
  says: the pool that receives the payment is inside the hash the producer signs
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: should be funds-locked, not liveness: the producer''s only ETH exit (withdrawUpTo, line
    49) is a 2,300-gas transfer and the other path (submitClaim) needs its signature (AGENTS.md, migration-notice
    impact rule); action: should tell producers to withdraw their deposits before moving their accounts to real
    code, not only to let pools claim first (the card was edited after this answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: LogOfClaimedMEVBlocks (the variant without a pool whitelist): submitClaim pays the pool named in
    a producer''s ECDSA-signed work order from the producer''s deposit, and the named pool may submit it itself
    with no lock check. Not PQ-15: a producer can already empty its deposit at once by naming itself, or a second
    address of its own, as the pool, so migrating takes nothing more from a pool. (The lane''s Ownable variant 0x91830c1f,
    whose pools the owner whitelists, stays PQ-15 CRITICAL.) Moved from PQ-15 CRITICAL to PQ-19 signed-shortcut-lost,
    INFORMATIONAL; holds no ETH. The refuter agreed with the pattern but objected that impact should be funds-locked
    (AGENTS.md: the producer''s only other exit, withdrawUpTo, sends ETH with the 2,300-gas stipend) and that the
    action should tell producers to withdraw first; I made both corrections with the refuter''s stipend check and
    resubmitted.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitClaim pays a pool only when ecrecover matches mevProducerAddress (line 70) with no other branch; withdrawUpTo (41-50) and all node checks hold"
  claims: "427d92fc9f0b586049ead7f389ff2459943148ccaaf64753e0fe61c3593be61f"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitClaim requires producer recovery (70-75); withdrawUpTo only transfers with a stipend (41-50), matching the migration-notice stipend rule; supplied node checks pass and no duplicate is listed."
  claims: "db461d4f1e3a7b123ec0957021e29c8f6ae96a586358e6dea405ebb1f2a07449"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the producer names an address it controls as pool, that address makes the producer's wallet its operator (setBlockClaimsOperator), and the producer's wallet vouches and sends submitClaim itself; the deposit is paid to the pool address it signed (checks operator-set, operator-submit, pool-signed, ecdsa, pay)."
related: []
---

## What happens

A pool claims an MEV producer's deposit with an ECDSA-signed work order. If the producer takes real code, claims stop paying and its only other ETH exit sends with 2,300 gas, risking locked deposits. Withdraw before migrating. An EIP-7702 delegation keeps working; it holds no ETH at the block.

## Evidence

- [submitClaim](https://etherscan.io/address/0x0000000020e0a4bc775eb0cbefc7cfbeafc88444#code) pays a pool from the producer's deposit only if the order recovers to the producer.
- [withdrawUpTo](https://etherscan.io/address/0x0000000020e0a4bc775eb0cbefc7cfbeafc88444#code) returns a depositor's balance after its lock by a signature-free transfer limited to 2,300 gas.

## Reviewer notes

### Mechanism

depositAndLock (lines 29-38) credits msg.value to the caller and sets its exit time at least one day ahead. submitClaim (lines 53-79) may be called by the pool address named in the call or its operator (line 67); it hashes the work order, recovers the signer with ecrecover and compares it with mevProducerAddress (line 70); on a match it moves blockPayment from that producer's deposit to the pool (lines 71-75). A mismatch does nothing, silently. Under EIP-8151 a producer whose account has real code recovers to no address, so its orders stop paying. submitClaim does not check the producer's lock, and the pool can be any address that calls it itself: a producer can sign an order naming a second address it controls (or itself) as pool and take its whole deposit at once. So a producer can already take back what a pool relies on without migrating; migrating adds nothing, and this is a notice for the producer, not a rated rechecked-signature finding. withdrawUpTo (lines 41-51) needs no signature after the lock, but transfer gives the caller only 2,300 gas to receive ETH. It cannot guarantee an exit for migrated account code. The migration-notice stipend rule therefore gives funds-locked and PQ-16, rather than PQ-19's surviving direct exit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a rated finding for a signature others relied on: the producer can empty its deposit at any time through a claim naming an address it controls as pool, since submitClaim checks no lock (lines 67-75), so migrating takes back nothing it could not already take.
- Ruled out: an ERC-1271 or code-size path for producers with code: submitClaim compares the ecrecover result directly (line 70) and has no other branch.
- Ruled out: a gas amount fixed for the recovery: the source calls the built-in ecrecover with no gas argument (line 70).
- Ruled out: funds at stake today: the address holds 0 ETH at the block, so no deposit backs any order now; the code stays usable by any new deposit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading moves PQ-19 to PQ-16: the direct ETH exit has a 2,300-gas stipend. INFORMATIONAL and funds-locked stay unchanged.
- 2026-12-19: #3673: moved to fixed/: the producer's own wallet, made operator of a pool address it controls, vouches and sends submitClaim itself.
