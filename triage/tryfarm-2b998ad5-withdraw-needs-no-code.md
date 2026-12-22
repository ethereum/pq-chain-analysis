---
id: tryfarm-2b998ad5-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their WETH/TRY LP tokens back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x2b998ad5586b29891223cfccd136f1537db1f9c8"
  name: "TRYFarm"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2b998ad5586b29891223cfccd136f1537db1f9c8#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x76eff89cde6ff68103e76dd492e8b25a058fcb2b"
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
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 662
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 402
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 724
  has: function withdraw(uint256 amount) public updateReward(msg.sender) noContract(msg.sender) nonReentrant
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 729
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000145e07e84b7dc424'
  from: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  is: 0x
  says: an account without code can call withdraw for 1.46762 WETH/TRY LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000145e07e84b7dc424'
  from: '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b'
  override:
    '0x76eff89cde6ff68103e76dd492e8b25a058fcb2b':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x608095446de5500937d50fff7f0f39e307e7a62a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  is: 1467619222849700900
  says: the contract holds 1.46762 WETH/TRY LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0x2b998ad5586b29891223cfccd136f1537db1f9c8'
  file: TRYFarm.sol
  line: 674
  has: function recoverLostTokensExceptOurTokens(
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

This TRY farm keeps the WETH/TRY LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back.

## Evidence

- [withdraw](https://etherscan.io/address/0x2b998ad5586b29891223cfccd136f1537db1f9c8#code) refuses any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x2b998ad5586b29891223cfccd136f1537db1f9c8#code) holds 1.46762 WETH/TRY LP tokens. 0x76eff89c can take out 1.46762 WETH/TRY LP tokens today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The owner can't move the deposited tokens out: recoverLostTokensExceptOurTokens refuses them.

At the block, 1 account has a stake, 1.46762 WETH/TRY LP tokens in all; it has no code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x76eff89c, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
