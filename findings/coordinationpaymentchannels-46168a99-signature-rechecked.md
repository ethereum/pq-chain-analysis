---
id: coordinationpaymentchannels-46168a99-signature-rechecked
format: 2
title: ROOK channel keepers whose accounts take real code can exit on an older state
status: confirmed
severity: CRITICAL
justification: "No update path; users whose claims rest on a keeper's spent ROOK lose it, and only the keeper's own code can vouch."
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  name: CoordinationPaymentChannels
  code: verified
  code_url: https://etherscan.io/address/0x46168a99d15e6c620577d75ed7c453a6f53bafd5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Settle every keeper's latest co-signed state with settleSpentStake before EIP-8151 activates; a settled
  nonce refuses any older state.
evidence_level: source
checks:
- id: stake
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: stakedAmount[msg.sender] += _amount;
  says: stake() credits the ROOK a keeper deposits to its stake address
  lines:
  - 198
  - 203
  for:
  - what
  - whose
- id: settle-sig
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: require(recoveredStakeAddress == commitment.stakeAddress
  says: settleSpentStake recovers the keeper's signature with ECDSA and requires it to be the stake address
  lines:
  - 266
  - 269
  for:
  - what
- id: settle-store
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: stakeSpent[commitment.stakeAddress] = commitment.stakeSpent;
  says: a settled state records the keeper's spent ROOK and its nonce
  lines:
  - 284
  - 285
  for:
  - action
- id: accrue
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: totalClaimableAmount += _newStakeSpent - _oldStakeSpent;
  says: spent ROOK accrues to the pool that pays users' claims
  line: 237
  for:
  - justification
  - what
- id: challenger
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: require(msg.sender == _commitment.stakeAddress || msg.sender == coordinator,
  says: the keeper starts a withdrawal and the coordinator may answer it with a state of its own
  lines:
  - 312
  - 313
  for:
  - evidence-1
  - what
- id: exit-sig
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: require(recoveredStakeAddress == _commitment.stakeAddress, "recovered address is not the stake address");
  says: every withdrawal state, the coordinator's answer included, needs the keeper's ECDSA signature
  line: 318
  for:
  - evidence-1
  - justification
  - what
- id: nonce-old
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: require(_commitment.stakeNonce >= stakeNonce[_commitment.stakeAddress], "stake nonce is too old");
  says: a withdrawal state older than the stored nonce is refused
  line: 310
  for:
  - action
- id: timelock
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: block.timestamp + 7 days;
  says: a withdrawal state starts a 7-day timelock, reset by a newer state
  lines:
  - 329
  - 335
  for:
  - evidence-1
- id: payout
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: ROOK.safeTransfer(_stakeAddress, withdrawalAmount);
  says: 'after the timelock anyone completes the withdrawal: the keeper gets its stake minus the spent ROOK of that
    state, with no signature'
  lines:
  - 357
  - 363
  for:
  - evidence-2
  - justification
  - what
- id: claim
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: ROOK.safeTransfer(_claimAddress, claimAmount);
  says: claim() pays users from the claimable pool
  lines:
  - 433
  - 438
  for:
  - justification
  - what
  - whose
- id: ecdsa-zero
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: a recovery that returns no address reverts
  line: 80
  for:
  - what
- id: set-coord
  source: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  file: contracts/protocol/CoordinationPaymentChannels.sol
  has: coordinator = _newCoordinator;
  says: an operator can replace the coordinator key
  lines:
  - 177
  - 182
  for:
  - notes
- id: rook-held
  call: '0xfa5047c9c78b8877af97bdcb85db743fd7313d4a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  is: '2269776757486463283562'
  says: the contract holds 2,269.8 ROOK
  for:
  - evidence-3
- id: claimable
  call: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  fn: totalClaimableAmount()(uint256)
  is: '2109274691533839869011'
  says: 2,109.3 ROOK of it is counted as claimable by users
  for:
  - evidence-3
- id: coord
  call: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  fn: coordinator()(address)
  is: '0x02f82fb86e59292a4c9f5875c2e90111746d229b'
  says: the coordinator key
  for:
  - notes
- id: coord-eoa
  code: '0x02f82fb86e59292a4c9f5875c2e90111746d229b'
  is: empty
  says: the coordinator is an account without code
  for:
  - notes
- id: coord-then
  nonce: '0x02f82fb86e59292a4c9f5875c2e90111746d229b'
  is: 902
  at: 19500000
  says: the coordinator had sent 902 transactions by 2024-03-23
  for:
  - evidence-3
- id: coord-now
  nonce: '0x02f82fb86e59292a4c9f5875c2e90111746d229b'
  is: 902
  says: 'and still 902 at the block: it has sent none since'
  for:
  - evidence-3
- id: no-proxy
  storage: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
  - justification
- id: no-upgrade
  selector: '0x46168a99d15e6c620577d75ed7c453a6f53bafd5'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
  - justification
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: CRITICAL
  pattern: PQ-15
reviews:
- who: r-46168a99, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Rook (KeeperDAO) CoordinationPaymentChannels: keepers stake ROOK and co-sign channel states with
    a coordinator; spent ROOK funds users'' claims. A keeper leaves with initiateTimelockedWithdrawal on a co-signed
    state; within 7 days the coordinator may answer with a newer state, but every state, the answer included, must
    recover to the keeper (line 318). A keeper that starts a withdrawal on an older state and then moves its account
    to real code makes the answer fail, and executeTimelockedWithdrawal pays it against the older, lower spend.
    Kept as PQ-15 CRITICAL: a party that relied on a signature loses and there is no update path (no proxy, no upgrade).
    Fix: settle each keeper''s latest state with settleSpentStake before the fork. Correction: I removed the author''s
    one question (which addresses hold the roughly 160 ROOK of stake), on which no sentence of the card depends;
    it orders outreach only, so the card is confirmed. The refuter agreed, before and after that change.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: initiateTimelockedWithdrawal re-recovers the keeper's ECDSA signature on the coordinator's answer (line 318); executeTimelockedWithdrawal pays out with no signature; all node checks hold"
  claims: "945d818f9807d4971df01eb878054bed4a6c56017e8c51b4cc98b8fc79a948d8"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every state, the coordinator's answer included, must recover to the keeper (exit-sig); users who claim lose, cannot make the keeper vouch, and no-proxy/no-upgrade back no update path"
  claims: "5844e5921df7560fe22f42de8f98630c934f13eca2cab3a7ddb751da29d43b86"
related: []
---

## What happens

Keepers stake ROOK here and co-sign channel states with a coordinator; the ROOK they spend funds users' claims. Settling or answering a state rechecks the keeper's signature, so a keeper whose account takes real code can exit on an older state, keeping ROOK it spent.

## Evidence

- [initiateTimelockedWithdrawal](https://etherscan.io/address/0x46168a99d15e6c620577d75ed7c453a6f53bafd5#code) takes the coordinator's newer state within 7 days only with the keeper's ECDSA signature.
- [executeTimelockedWithdrawal](https://etherscan.io/address/0x46168a99d15e6c620577d75ed7c453a6f53bafd5#code) then pays the keeper its stake minus the spent ROOK of the older state, with no signature.
- [The contract](https://etherscan.io/address/0x46168a99d15e6c620577d75ed7c453a6f53bafd5#code) holds 2,269.8 ROOK, 2,109.3 of it claimable, with no upgrade path; its coordinator has sent nothing since March 2024.

## Reviewer notes

### Mechanism

A keeper stakes ROOK (stake, lines 198-205) and signs each channel state (stakeAddress, stakeSpent, stakeNonce, channelNonce, data) with the coordinator off chain. The coordinator relies on the latest state instead of settling it. To leave, the keeper calls initiateTimelockedWithdrawal with a state signed by both (lines 299-343), which starts a 7-day timelock; while it runs the coordinator may submit a newer state (lines 303-313), which resets the timelock and records the higher spend. Every state, the coordinator's answer included, passes ECDSA.recover of the keeper's signature and must equal stakeAddress (line 318); settleSpentStake does the same (lines 266-269). ECDSA.recover reverts when ecrecover returns no address (ECDSA.sol line 80). Under EIP-8151, once the keeper's account has real code, the coordinator can neither settle nor answer. executeTimelockedWithdrawal (lines 350-366) needs no signature and pays stakedAmount minus the stakeSpent of the older state, so the ROOK the keeper spent after that state never reaches totalClaimableAmount (line 237), from which claim() pays users (lines 421-440). The contract has no proxy slot and no upgrade function. At the block it holds 2,269.8 ROOK, 2,109.3 of it claimable; its coordinator, also the claim signer, has sent no transaction since 2024-03-23, so the channels are dormant but a live key could restart them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for the keeper: every check uses OpenZeppelin ECDSA.recover only (lines 266-269, 315-318, 389-392).
- Ruled out: the keeper taking the spend back without migrating: any older state it submits can be answered by the coordinator within 7 days (lines 303-313, 329-335); only a keeper with real code voids that answer.
- Ruled out: an update path: no EIP-1967 slot and no upgradeTo; addClaimable (lines 212-218) lets anyone add ROOK to the pool, which pays the loss from elsewhere but does not undo it.
- Ruled out: the coordinator key moving to real code: an operator can replace it with updateCoordinatorAddress (lines 177-182), a separate migration notice for the operator.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
