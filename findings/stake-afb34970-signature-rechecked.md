---
id: stake-afb34970-signature-rechecked
format: 2
title: ROOK stake spends stop settling once a staker's account takes real code
status: confirmed
severity: CRITICAL
justification: A staker who moves to real code voids its signed spends; ROOK is excluded from the operator's rescue.
category: voided-by-migration
pattern: PQ-15
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xafb3497035be453b26c7ef548093c87d99e64324'
  name: Stake
  code: verified
  code_url: https://etherscan.io/address/0xafb3497035be453b26c7ef548093c87d99e64324#code
  copies: 3
  family: 02357b41e9cfbf0ee4c3d2f9a6b334d6
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-loss
action: Settle every held staker commitment promptly, and deploy a version that asks stakers with real code through
  ERC-1271.
evidence_level: source
checks:
- id: staked
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1095
  has: stakedAmount[msg.sender] += _amount;
  says: ROOK sent in by stake is credited to the staker
  for:
  - what
  - whose
- id: settle-staker
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  lines:
  - 1142
  - 1145
  has: require(recoveredStakeAddress == commitment.stakeAddress, "recovered address is not the stake address");
  says: settling a commitment requires the recovered staker signature to match the stake address
  for:
  - evidence-1
  - justification
  - what
- id: settle-coordinator
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1149
  has: require(recoveredCoordinatorAddress == coordinator, "recovered address is not the coordinator");
  says: the same commitment must also carry the coordinator's signature
  for:
  - what
- id: settle-anyone
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1127
  has: used by the coordinator or users to settle spent stake
  says: settleSpentStake is meant to be called by the coordinator or users, with no caller check
  for:
  - action
- id: timelock-staker
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  lines:
  - 1184
  - 1187
  has: require(recoveredStakeAddress == _commitment.stakeAddress, "recovered address is not the stake address");
  says: the timelocked withdrawal and the coordinator's challenge require the staker's signature
  for:
  - evidence-2
  - what
- id: instant-staker
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  lines:
  - 1246
  - 1249
  has: require(recoveredStakeAddress == _commitment.stakeAddress, "recovered address is not the stake address");
  says: the instant withdrawal requires the staker's signature
  for:
  - evidence-2
  - what
- id: timed-payout
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  lines:
  - 1214
  - 1230
  has: ROOK.safeTransfer(_stakeAddress, withdrawalAmount);
  says: after an already-started timer expires, anyone pays the stored unspent stake without another signature
  for:
  - evidence-2
  - justification
  - what
  - notes
- id: timer-duration
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1203
  has: block.timestamp + 7 days;
  says: starting or challenging a withdrawal sets a seven-day timer
  for:
  - what
  - notes
- id: rook-unrecoverable
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1070
  has: blacklistRecoverableToken(address(ROOK));
  says: ROOK is excluded from the operator's token rescue at deployment
  for:
  - evidence-2
  - justification
  - what
- id: rescue-blacklist
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  lines:
  - 920
  - 923
  has: '!recoverableTokensBlacklist[_token],'
  says: recoverTokens refuses a blacklisted token
  for:
  - justification
- id: claim-pay
  source: '0xafb3497035be453b26c7ef548093c87d99e64324'
  file: Stake.sol
  line: 1287
  has: ROOK.safeTransfer(_claimAddress, claimAmount);
  says: claimable ROOK is paid to claimers
  for:
  - whose
- id: rook-balance
  call: '0xfa5047c9c78b8877af97bdcb85db743fd7313d4a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xafb3497035be453b26c7ef548093c87d99e64324'
  is: '2045886168132600612'
  says: the contract holds about 2.05 ROOK
  for:
  - what
- id: claimable
  call: '0xafb3497035be453b26c7ef548093c87d99e64324'
  fn: totalClaimableAmount()(uint256)
  is: '2004949643082654609'
  says: about 2.00 ROOK is booked as claimable
  for:
  - notes
- id: no-1271
  bytecode: '0xafb3497035be453b26c7ef548093c87d99e64324'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - action
  - what
- id: coordinator
  storage: '0xafb3497035be453b26c7ef548093c87d99e64324'
  slot: '0x2'
  is: '0x0000000000000000000000003a8f4dff08c45814d730b5f6b268ad8378bebb36'
  says: the coordinator is 0x3a8f4dff…
  for:
  - notes
- id: coordinator-eoa
  code: '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  is: empty
  says: the coordinator has no code
  for:
  - notes
- id: coordinator-operator
  call: '0xafb3497035be453b26c7ef548093c87d99e64324'
  fn: isOperator(address)(bool)
  args:
  - '0x3a8f4dff08c45814d730b5f6b268ad8378bebb36'
  is: 'true'
  says: the coordinator holds the operator role
  for:
  - notes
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
- who: r-afb34970, the row's refuter
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 'kept: Rook Stake: stakers'' ROOK is held here; each staker and the coordinator co-sign spends off chain,
    and settleSpentStake, initiateTimelockedWithdrawal (the coordinator''s challenge included) and executeInstantWithdrawal
    recover the staker''s own ECDSA signature later on chain. A staker whose account takes real code voids spends
    already served. Kept as PQ-15 CRITICAL: a party that relied on a signature loses, no proxy or upgrade, and ROOK
    is excluded from the operator''s token rescue. The refuter agreed with every part. Correction: I removed the
    author''s one question (whether any staker channel is still open; about 0.041 ROOK is not booked as claimable),
    on which no sentence of the card depends: value and activity decide neither the card nor its rating, so the
    card is confirmed.'
- who: "reader-10"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: settleSpentStake (Stake.sol:1145), the coordinator challenge (1187) and the withdrawals (1249) recheck the staker's ECDSA signature with no ERC-1271 path; ROOK is blacklisted from rescue (1070)"
  claims: "6847a9afa4c74b08013cc71dc35b543936f38d9cfbe6db4266dccb91d70306aa"
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Stake.sol:1184-1187 rechecks the newer challenge; 1214-1230 pays after an existing seven-day timer without recovery; the corrected card distinguishes migration before and after starting it."
  claims: "c6f25f6864b26584bde5b58c66169579abaad96c703cdc43bd4e223f710562fd"
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeTimelockedWithdrawal (1214-1230) pays without recovery after challenges recheck the staker (1187); the coordinator loses; coordinator, coordinator-eoa back the narrowed note"
  claims: "3ad58fc9335dc95f56912728e1ccdded873f78f6e06b327812327b0d6d220ee0"
related: []
---

## What happens

Stakers pay with co-signed ROOK spends. A staker that starts a timed withdrawal on an older state then takes real code blocks the coordinator's newer challenge and withdraws after seven days, keeping ROOK it spent. Only the staker's own code could vouch, which the coordinator cannot make it do.

## Evidence

- [settleSpentStake](https://etherscan.io/address/0xafb3497035be453b26c7ef548093c87d99e64324#code) recovers the staker's signature and requires it to match the stake address.
- [initiateTimelockedWithdrawal and executeTimelockedWithdrawal](https://etherscan.io/address/0xafb3497035be453b26c7ef548093c87d99e64324#code) recheck signatures on challenges, but not on the final payout.

## Reviewer notes

### Mechanism

A staker stakes ROOK (1090-1097) and co-signs cumulative spends with the coordinator off chain. settleSpentStake (1128-1164), callable by anyone, requires the staker's ECDSA signature (1145) and the coordinator's (1149), then accrues spend to totalClaimableAmount; claim (1270-1289) pays users on the claim generator's signature. initiateTimelockedWithdrawal (1169-1211) rechecks both signatures, including the staker's on a coordinator challenge (1187). A staker can start the seven-day timer on an older commitment before migrating. Under EIP-8151 real code at its account voids the newer signature held by the coordinator, but executeTimelockedWithdrawal (1214-1230) pays stored stake minus stored spend without recovery. Migration before any timer instead prevents starting one; executeInstantWithdrawal (1249) also needs the signature. EIP-7702 delegation still recovers. ROOK is blacklisted from recoverTokens (1070), with no removal function. No proxy or upgrade. At the block it holds 2.0459 ROOK, with 2.0049 booked as claimable; the coordinator is EOA 0x3a8f4dff08c45814d730b5f6b268ad8378bebb36, which holds the operator role.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: taken back without migrating: a staker can start a timelocked withdrawal with an older commitment only if it is the caller (line 1173), and while the 7-day timelock runs (line 1203) the coordinator can restart it with a newer commitment (lines 1172-1181), so the staker cannot take back served spends alone.
- Ruled out: an ERC-1271 path: the runtime code has no isValidSignature selector (1626ba7e absent).
- Ruled out: the coordinator key: it is the EOA 0x3a8f4dff… (no code), which holds the operator role and can replace it (updateCoordinatorAddress); that is a separate rotate-before-migrating notice.
- Ruled out: an unconditional locked-stake claim: executeTimelockedWithdrawal needs no signature once a timer exists; only migration before starting any timer blocks that exit.
- Ruled out: a template match: this is Stake (verified source, ROOK constant), not the PaymentChannels code of family f37d66cc; the mechanism was read from this address's own source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-08: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: OpenAI second reading corrects the locked-stake claim: an already-started timer pays without another signature.
- 2026-12-18: re-read for the amended EIP-8151; neither the vouch nor a warm signer helps the party that relied on the signature.
