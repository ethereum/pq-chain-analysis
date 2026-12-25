---
id: goldfarmfaas-6da1e353-withdraw-needs-no-code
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
  address: "0x6da1e353773be93aa1c1c3d7dc3323939117f268"
  name: "GoldFarmFaaS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6da1e353773be93aa1c1c3d7dc3323939117f268#code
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
  source: '0x6da1e353773be93aa1c1c3d7dc3323939117f268'
  file: StakeEvergrape.sol
  line: 686
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x6da1e353773be93aa1c1c3d7dc3323939117f268'
  file: StakeEvergrape.sol
  line: 397
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x6da1e353773be93aa1c1c3d7dc3323939117f268'
  file: StakeEvergrape.sol
  line: 800
  has: function withdraw(uint256 amount) public updateReward(msg.sender)
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x6da1e353773be93aa1c1c3d7dc3323939117f268'
  file: StakeEvergrape.sol
  line: 806
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x6da1e353773be93aa1c1c3d7dc3323939117f268'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000008963dd8c2c5e0000'
  from: '0x2b7c4af43fe373ca9d4fbef3a0c9299b23dfe758'
  is: 0x
  says: an account without code can call withdraw for 9.9 $GOLD
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x6da1e353773be93aa1c1c3d7dc3323939117f268'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000008963dd8c2c5e0000'
  from: '0x2b7c4af43fe373ca9d4fbef3a0c9299b23dfe758'
  override:
    '0x2b7c4af43fe373ca9d4fbef3a0c9299b23dfe758':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xf1b8762a7fa8c244e36f7234edf40cfae24394e3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6da1e353773be93aa1c1c3d7dc3323939117f268'
  is: 16040256999999997973
  says: the contract holds 16.0403 $GOLD
  for:
  - whose
  - notes
  - evidence-2
- id: holder-1
  code: '0x29c05a3641f7349c77f3eadb3bc2370477961db6'
  is: empty
  says: one of the ten stakers has no code
  for:
  - notes
- id: holder-2
  code: '0x29c831bf9a129671a7215ad78e6932dd31d0eb31'
  is: empty
  says: one of the ten stakers has no code
  for:
  - notes
- id: holder-3
  code: '0x2b7c4af43fe373ca9d4fbef3a0c9299b23dfe758'
  is: empty
  says: one of the ten stakers has no code
  for:
  - notes
- id: holder-4
  code: '0x37be2e5302022c0574b3d088d3f1fd250af050ee'
  is: empty
  says: one of the ten stakers has no code
  for:
  - notes
- id: holder-5
  code: '0x39928f6e3683aabd5bcd677ccc004664c49509c9'
  is: empty
  says: one of the ten stakers has no code
  for:
  - notes
- id: holder-6
  code: '0x97b4945fbd0ebdfba328e284d1877fdc0e41e6d4'
  is: empty
  says: one of the ten stakers has no code
  for:
  - notes
- id: holder-7
  code: '0xa01728ea82cc8fc7c8d622bf58c18c0e4cf5c192'
  is: empty
  says: one of the ten stakers has no code
  for:
  - notes
- id: holder-8
  code: '0xb32232eb2d1c7034b2adbc7c211aa436b0babfb6'
  is: empty
  says: one of the ten stakers has no code
  for:
  - notes
- id: holder-9
  code: '0xb9eff387ee527a2eb925286a3f0efcda703b81c9'
  is: empty
  says: one of the ten stakers has no code
  for:
  - notes
- id: holder-10
  code: '0xe41056eebf24283717b540fde7b3fcd2d53f27be'
  is: empty
  says: one of the ten stakers has no code
  for:
  - notes
- id: owner-rescue
  source: '0x6da1e353773be93aa1c1c3d7dc3323939117f268'
  file: StakeEvergrape.sol
  line: 896
  has: function emergencySaveLostTokens(address _token) external onlyOwner {
  says: the owner can move tokens out with emergencySaveLostTokens
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-6a3b-72e4-8114-b9406c0a56f0, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, the owner's rescue, the 16.0403 $GOLD held and the ten holders' code re-run at the block; no other exit pays the stake."
  claims: "15c7446b5ca5dc37a1d78591e24105387619de68d1b1b5ac041d3bb0ff81ee97"
related: []
---

## What happens

This $GOLD farm keeps the $GOLD that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its $GOLD back.

## Evidence

- [withdraw](https://etherscan.io/address/0x6da1e353773be93aa1c1c3d7dc3323939117f268#code) refuses any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x6da1e353773be93aa1c1c3d7dc3323939117f268#code) holds 16.0403 $GOLD. 0x2b7c4af4 can take out 9.9 $GOLD today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The owner can take tokens out with emergencySaveLostTokens, so it could repay a refused user by hand; nothing obliges it to.

At the block, 10 accounts have a stake, 16.0403 $GOLD in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x2b7c4af4, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 10 accounts; none has code at 26,699,774.
