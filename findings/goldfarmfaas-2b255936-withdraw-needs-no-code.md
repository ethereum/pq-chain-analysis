---
id: goldfarmfaas-2b255936-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their GOLD back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2b25593654f913d02ea22bfe076565cd0f7649f0"
  name: "GoldFarmFaaS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2b25593654f913d02ea22bfe076565cd0f7649f0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xdc3745944b6b619b2ee48f1fd35556bf7d86e0c6"
value:
  usd: 0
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
  source: '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  file: GoldFarmFaaS.sol
  line: 686
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  file: GoldFarmFaaS.sol
  line: 397
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  file: GoldFarmFaaS.sol
  line: 800
  has: function withdraw(uint256 amount) public updateReward(msg.sender) noContract(msg.sender) nonReentrant
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  file: GoldFarmFaaS.sol
  line: 806
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000028048c5ec000'
  from: '0xd44c11e1fa3de1ed005e974a30aca94aac20fafe'
  is: 0x
  says: an account without code can call withdraw for 4.4e-05 $GOLD
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000028048c5ec000'
  from: '0xd44c11e1fa3de1ed005e974a30aca94aac20fafe'
  override:
    '0xd44c11e1fa3de1ed005e974a30aca94aac20fafe':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xf1b8762a7fa8c244e36f7234edf40cfae24394e3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  is: 44000000200000
  says: the contract holds 4.4e-05 $GOLD
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  file: GoldFarmFaaS.sol
  line: 896
  has: function emergencySaveLostTokens(address _token) external onlyOwner {
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: exit
  source: '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  file: GoldFarmFaaS.sol
  lines:
  - 815
  - 816
  has: 'withdraw(balanceOf(msg.sender));'
  says: 'exit routes through withdraw, so it is refused too'
  for:
  - notes
- id: breaker
  call: '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  fn: 'withdrawBreaker()(bool)'
  is: false
  says: 'the owner''s pause on withdraw is off at the block'
  for:
  - notes
- id: breaker-fn
  source: '0x2b25593654f913d02ea22bfe076565cd0f7649f0'
  file: GoldFarmFaaS.sol
  line: 695
  has: 'function setBreaker(bool _breaker, uint256 _type) external onlyOwner {'
  says: 'the owner can pause withdrawals with setBreaker'
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a058-257d-7426-8d64-497c13c8880c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok: the gate refuses an account with code, exits pay only the caller, stakers and coded stakers match the block, no other return path; no duplicate card."
  claims: "01077272097eb7089bcd013cfe5892b7f6164de77d96a8d9c6237e1141e3f822"
related: []
---

## What happens

This $GOLD farm keeps the $GOLD that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its $GOLD back.

## Evidence

- [withdraw](https://etherscan.io/address/0x2b25593654f913d02ea22bfe076565cd0f7649f0#code) refuses every account with code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x2b25593654f913d02ea22bfe076565cd0f7649f0#code) holds 4.4e-05 $GOLD. 0xd44c11e1 can take out 4.4e-05 $GOLD today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The owner can pause withdrawals with setBreaker, off at the block. The owner can take tokens out with emergencySaveLostTokens, so it could repay a refused user by hand; nothing obliges it to.

At the block, 2 accounts have a stake, 4.4e-05 $GOLD in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xd44c11e1, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 2 stakers, none with code.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; none has code at 26,699,774.
