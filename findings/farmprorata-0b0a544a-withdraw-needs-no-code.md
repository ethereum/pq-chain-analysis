---
id: farmprorata-0b0a544a-withdraw-needs-no-code
format: 2
title: 'Farmers whose account has code cannot get their LP tokens back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0b0a544ae6131801522e3ac1fbac6d311094c94c"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b0a544ae6131801522e3ac1fbac6d311094c94c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 27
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
  source: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  file: browser/staking2.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  file: browser/staking2.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  file: browser/staking2.sol
  line: 941
  has: function withdraw(uint amountToWithdraw) public noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  file: browser/staking2.sol
  line: 960
  has: function emergencyWithdraw(uint amountToWithdraw) public noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  file: browser/staking2.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000025ae7be14738db3e4'
  from: '0xbdf8b6faf38db23e6e70fd92a49fa502b63477ba'
  is: 0x
  says: an account without code can call emergencyWithdraw for 43.4439 DYP/WETH LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  data: '0x5312ea8e0000000000000000000000000000000000000000000000025ae7be14738db3e4'
  from: '0xbdf8b6faf38db23e6e70fd92a49fa502b63477ba'
  override:
    '0xbdf8b6faf38db23e6e70fd92a49fa502b63477ba':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xba7872534a6c9097d805d8bee97e030f4e372e54'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  is: 153703439822917075742
  says: the contract holds 153.703 DYP/WETH LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  file: browser/staking2.sol
  line: 1189
  has: function transferAnyERC20Token(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  fn: owner()(address)
  args: []
  is: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  says: the owner is 0x910090ea
  for:
  - notes
- id: owner-code
  code: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
- id: owner-rescue
  source: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  file: browser/staking2.sol
  line: 1190
  has: require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");
  says: the owner's transferAnyERC20Token refuses the deposit token
  for:
  - notes
  - evidence-1
- id: owner-rescue-call
  call: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  fn: transferAnyERC20Token(address,address,uint256)
  args:
  - '0xba7872534a6c9097d805d8bee97e030f4e372e54'
  - '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  - 1
  from: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  reverts_with: Admin cannot transfer out deposit tokens from this vault!
  says: the owner's rescue refuses the deposit token
  for:
  - notes
  - evidence-1
- id: count
  call: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  fn: getNumberOfHolders()(uint256)
  args: []
  is: 19
  says: 19 accounts have a stake
  for:
  - notes
  - evidence-2
- id: total
  call: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  fn: totalTokens()(uint256)
  args: []
  is: 153703439822917075742
  says: the pool records 153.703 UNI-V2 staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: cliff
  call: '0x0b0a544ae6131801522e3ac1fbac6d311094c94c'
  fn: cliffTime()(uint256)
  args: []
  is: 2592000
  says: withdraw waits 2,592,000 seconds after the last deposit
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the cliff, the staked total, the owner and the owner's rescue refusing the token re-run at the block; no other function pays the stake."
  claims: "db20b0e6ce6201d59c67f43dbf911b5e11ccc965ef3116387e8b940514e62416"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the cliff, the staked total, the owner and the owner's rescue refusing the token re-run at the block; no other function pays the stake."
  claims: "81e99fc693c0650bae7748483bbba91749bcfcf448826c3056faa9e3b7da00be"
related: []
---

## What happens

This DYP farm keeps the DYP/WETH LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x0b0a544ae6131801522e3ac1fbac6d311094c94c#code) refuse a caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x0b0a544ae6131801522e3ac1fbac6d311094c94c#code) holds 153.703 DYP/WETH LP tokens. 0xbdf8b6fa can take out 43.4439 DYP/WETH LP tokens today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. Both wait out a cliff after the last deposit, and the cliff has passed for every staker at the block. The owner can't move the deposited tokens out: transferAnyERC20Token and transferAnyOldERC20Token refuse them.

At the block, 19 accounts have a stake, 153.703 DYP/WETH LP tokens in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xbdf8b6fa, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; holder count, staked total, cliff, owner and owner rescue added.
- 2026-12-24: #5097: at 26,690,000, 19 accounts; none has code at 26,699,774.
