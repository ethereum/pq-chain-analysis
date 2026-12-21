---
id: logofclaimedmevblocks-91830c1f-signature-rechecked
format: 2
title: MEV work orders stop paying pools if the producer's account takes real code
status: confirmed
severity: CRITICAL
justification: A pool that mined against a signed order loses its pay if the producer takes real code; nothing can
  upgrade it.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x91830c1ff56f82776dd5acc00f8ec803129d5b9d'
  name: LogOfClaimedMEVBlocks
  code: verified
  code_url: https://etherscan.io/address/0x91830c1ff56f82776dd5acc00f8ec803129d5b9d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xd4a216c411250d602fb9cd0998a641622c79a35a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Retire this contract before EIP-8151 and tell whitelisted pools that a producer with real code voids its
  signed orders.
evidence_level: source
checks:
- id: orders
  source: '0x91830c1ff56f82776dd5acc00f8ec803129d5b9d'
  file: LogOfClaimedMEVBlocks.sol
  line: 86
  has: which will receive signed work orders directly from mev producers
  says: pools receive work orders signed by MEV producers
  for:
  - what
- id: recover
  source: '0x91830c1ff56f82776dd5acc00f8ec803129d5b9d'
  file: LogOfClaimedMEVBlocks.sol
  line: 143
  has: ),v,r,s) == mevProducerAddress) {
  says: the claim proceeds only if the work order's signature recovers to the producer; otherwise nothing happens
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x91830c1ff56f82776dd5acc00f8ec803129d5b9d'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 144
  - 148
  has: miningPoolAddress.transfer(blockPayment);
  says: a matching claim pays the pool from the producer's deposit
  for:
  - evidence-1
  - what
- id: withdraw
  source: '0x91830c1ff56f82776dd5acc00f8ec803129d5b9d'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 114
  - 122
  has: require(block.timestamp > timestampOfPossibleExit[msg.sender]);
  says: the producer withdraws its deposit once its lock has passed
  for:
  - what
- id: deposit
  source: '0x91830c1ff56f82776dd5acc00f8ec803129d5b9d'
  file: LogOfClaimedMEVBlocks.sol
  lines:
  - 102
  - 110
  has: depositedEther[msg.sender] += msg.value;
  says: deposits are the producers' own ETH, credited only with what they send
  for:
  - what
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x91830c1ff56f82776dd5acc00f8ec803129d5b9d'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - what
- id: noupgrade
  selector: '0x91830c1ff56f82776dd5acc00f8ec803129d5b9d'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - justification
- id: eip1967
  storage: '0x91830c1ff56f82776dd5acc00f8ec803129d5b9d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: no EIP-1967 implementation is set
  for:
  - justification
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-91830c1f, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: LogOfClaimedMEVBlocks (Ownable variant): submitClaim pays a whitelisted pool from an MEV producer''s
    deposit only if the producer''s work order, signed before the pool mined, recovers to the producer (line 143);
    a producer whose account takes real code voids every pending claim at once. Kept as PQ-15 CRITICAL: a party
    that relied on a signature loses, and no update path exists (no upgradeTo, no EIP-1967 slot; the owner, a live
    key, can only whitelist pools). Taken-back test: the producer can shorten its lock with a zero depositAndLock,
    but any lock lasts at least 24 hours (lines 105-106, 118), so migrating still voids claims the pool could otherwise
    make in that window. The contract holds no ETH and had no call in 90 days, which the card states. Refuter agreed;
    no correction.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitClaim (line 143) pays a pool for an order it already mined only if ecrecover matches the producer; no ERC-1271 or upgrade path; all checks ok"
  claims: "75d1f2d9dc7f99dc040fc4334d5b289adac8103787304630269e544999c9ecad"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitClaim pays the pool only if plain ecrecover equals mevProducerAddress (line 143); the pool loses and cannot make the producer vouch; no upgrade (noupgrade, eip1967)"
  claims: "9db0546daca872e862c4c6e3bab1b5e3e6745eaa1c28a150dee24059ae1cced5"
related: []
---

## What happens

Pools claim payment from a producer's deposit with a work order it signed before they mined. If the producer takes real code meanwhile, the claim pays nothing. Neither amended rule helps: only the producer's own code could vouch, which the pool cannot force, and warming it changes only the price.

## Evidence

- [submitClaim](https://etherscan.io/address/0x91830c1ff56f82776dd5acc00f8ec803129d5b9d#code) pays the pool only when the signature recovers to the producer; otherwise it does nothing.

## Reviewer notes

### Mechanism

A producer deposits ETH with depositAndLock (lock of 1 to 365 days from the call) and signs work orders off chain. A whitelisted pool's operator later calls submitClaim; it recovers the order's signature with ecrecover and, only if the result equals mevProducerAddress, moves blockPayment from the producer's deposit to the pool. On a mismatch the call does nothing. The pool acts on the order (mines) before it claims, so a producer whose account takes real code in between makes every pending claim pay nothing, and then withdraws with withdrawUpTo once its lock ends. remainingDurationForWorkClaim, the view a pool can use to check an order, recovers the same way. The contract is not a proxy and has no upgrade function; the owner can only whitelist pools. At the block it holds 0 ETH; deposits only grow by msg.value and every payout subtracts what it sends, so every deposit is zero and the contract is dormant until a producer deposits again.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a producer with code: submitClaim has only the ecrecover comparison (line 143).
- Ruled out: taken-back: the producer can withdraw only after its lock, and any new depositAndLock sets the lock at least 24 hours ahead (lines 105-106, 118), so a pool has that time to claim; migrating voids the claim at once.
- Ruled out: an update path: no upgradeTo selector in the code and the EIP-1967 implementation slot is empty; the owner (an account without code) can only whitelist pools.
- Ruled out: the 2,300-gas transfer to the pool (line 148) is not affected by EIP-8151.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
