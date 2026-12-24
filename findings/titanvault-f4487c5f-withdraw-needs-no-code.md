---
id: titanvault-f4487c5f-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d"
  name: "TITANVault"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x984d9d5a7180498beff203077887406b6b2004cf"
value:
  usd: 25
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  file: TITANVault.sol
  line: 954
  has: 'require(!isContract(_msgSender()), "Vault: Could not be contract.");'
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  file: TITANVault.sol
  line: 1356
  has: size := extcodesize(account)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  file: TITANVault.sol
  lines:
  - 1019
  - 1020
  has: '!isContract(_msgSender())'
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  file: TITANVault.sol
  line: 1045
  has: transfer(_msgSender(), amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  data: '0x2e17de78000000000000000000000000000000000000000000000000c60e0ab3dba2b095'
  from: '0x8a65c2ca18a7d4607c3aa6da94733566daa920a5'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: an account without code can call unstake for 14.2714 LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  data: '0x2e17de78000000000000000000000000000000000000000000000000c60e0ab3dba2b095'
  from: '0x8a65c2ca18a7d4607c3aa6da94733566daa920a5'
  override:
    '0x8a65c2ca18a7d4607c3aa6da94733566daa920a5':
      code: '0x00'
  reverts_with: 'Vault: Could not be contract.'
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: owner-fn
  source: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  file: TITANVault.sol
  line: 1211
  has: function emergencyWithdrawToken(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  fn: owner()(address)
  args: []
  is: '0x984d9d5a7180498beff203077887406b6b2004cf'
  says: the owner is 0x984d9d5a
  for:
  - notes
- id: owner-code
  code: '0x984d9d5a7180498beff203077887406b6b2004cf'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x984d9d5a7180498beff203077887406b6b2004cf'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: total
  call: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  fn: getTotalStakedAmount()(uint256)
  args: []
  is: 16564348771068109711
  says: the vault records 16.5643 LP tokens staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: enabled-lock
  call: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  fn: _enabledLock()(bool)
  args: []
  is: true
  says: the early-unstake lock is on
  for:
  - notes
- id: lock-fee
  call: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  fn: _earlyUnstakeFee()(uint16)
  args: []
  is: 1000
  says: unstake takes 10% while a staker's lock is active
  for:
  - notes
- id: lock-period
  call: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  fn: _lockPeriod()(uint256)
  args: []
  is: 7776000
  says: the lock lasts 90 days
  for:
  - notes
- id: lock
  source: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  file: TITANVault.sol
  line: 1038
  has: block.timestamp < _stakers[_msgSender()].lockedTo
  says: unstake takes a fee while a staker's lock is active
  for:
  - notes
- id: owner-token
  source: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  file: TITANVault.sol
  line: 1217
  has: _titan.transfer(_msgSender(), tokenAmount);
  says: the owner's emergencyWithdrawToken takes the reward token, not the LP tokens
  for:
  - notes
- id: odd-reservior
  source: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  file: TITANVault.sol
  line: 871
  has: require(msg.sender == _reservior);
  says: only the reservior can call removeOddTokens
  for:
  - notes
- id: odd-eth
  source: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  file: TITANVault.sol
  line: 882
  has: msg.sender.transfer(address(this).balance);
  says: removeOddTokens pays ETH to the reservior, not the LP tokens
  for:
  - notes
- id: claim-fn
  source: '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  file: TITANVault.sol
  line: 1107
  has: function claimTitanAvailableReward() public returns (bool) {
  says: the reward claim carries no caller-code check
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d'
  is: 16787248414951219
  says: the vault holds 0.0167872 ETH
  for:
  - notes
  - whose
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the lock and fee, the owner's token withdrawal, removeOddTokens, the reward claims and both stakers re-run at the block; the reward-claim wording corrected."
  claims: "5f0299f6d9a2fcb14facfe4e9150bb05fc33a746e4d8ab7b882cc73aba327de8"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the lock and fee, the owner's token withdrawal, removeOddTokens, the reward claims and both stakers re-run at the block; the reward-claim wording corrected."
  claims: "f898fb9e991b826ce8a1b422373cbe12161c63c47a2b36778557d9c5ad0841fc"
related: []
---

## What happens

TITANVault keeps the LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back.

## Evidence

- [unstake](https://etherscan.io/address/0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d#code) refuses a caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0xf4487c5ff9e911ebb32f429b00264a4b27f39f9d#code) lets 0x8a65c2ca take out 14.2714 LP tokens today, but not once that account has code.

## Reviewer notes

### Mechanism

unstake carries a check that reads the caller's code size, and pays only the caller. unstake also waits out the lock period, which has ended for every staker at the block, and takes a 10% fee only while a staker's lock is active. The owner can take out the vault's own token with emergencyWithdrawToken, but no function lets anyone else pay out a user's LP tokens. The reward claims carry no caller-code check, but they pay only rewards, not the stake.

At the block, 2 accounts have a stake, 16.5643 LP tokens in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. The reservior account can take its ETH, but not the LP tokens, with removeOddTokens.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x8a65c2ca, which has no code, can call unstake, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; owner, staked total, lock, owner token withdrawal and removeOddTokens added; the reward-claim wording corrected.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
