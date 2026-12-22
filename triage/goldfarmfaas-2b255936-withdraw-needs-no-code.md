---
id: goldfarmfaas-2b255936-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their GOLD back'
status: candidate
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
  has: function emergencySaveLostTokens(
  says: the function the notes name for the owner or admin
  for:
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

This $GOLD farm keeps the $GOLD that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its $GOLD back.

## Evidence

- [withdraw](https://etherscan.io/address/0x2b25593654f913d02ea22bfe076565cd0f7649f0#code) refuses any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x2b25593654f913d02ea22bfe076565cd0f7649f0#code) holds 4.4e-05 $GOLD. 0xd44c11e1 can take out 4.4e-05 $GOLD today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The owner can take tokens out with emergencySaveLostTokens, so it could repay a refused user by hand; nothing obliges it to.

At the block, 2 accounts have a stake, 4.4e-05 $GOLD in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xd44c11e1, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
