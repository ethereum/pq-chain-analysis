---
id: farmprorata-13f421aa-withdraw-needs-no-code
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
  address: "0x13f421aa823f7d90730812a33f8cac8656e47dfa"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x13f421aa823f7d90730812a33f8cac8656e47dfa#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 3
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
  source: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  file: browser/staking7.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  file: browser/staking7.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  file: browser/staking7.sol
  line: 941
  has: function withdraw(uint amountToWithdraw) public noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  file: browser/staking7.sol
  line: 960
  has: function emergencyWithdraw(uint amountToWithdraw) public noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  file: browser/staking7.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  data: '0x5312ea8e000000000000000000000000000000000000000000000000000022661756a71a'
  from: '0xc0bc4f3e0a429572ebfc425f0b6cf205194a294a'
  is: 0x
  says: an account without code can call emergencyWithdraw for 3.78219e-05 DYP/USDT LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  data: '0x5312ea8e000000000000000000000000000000000000000000000000000022661756a71a'
  from: '0xc0bc4f3e0a429572ebfc425f0b6cf205194a294a'
  override:
    '0xc0bc4f3e0a429572ebfc425f0b6cf205194a294a':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x76911e11fddb742d75b83c9e1f611f48f19234e4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  is: 66367309900258
  says: the contract holds 6.63673e-05 DYP/USDT LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  file: browser/staking7.sol
  line: 1189
  has: function transferAnyERC20Token(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: owner
  call: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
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
  source: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  file: browser/staking7.sol
  line: 1190
  has: require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");
  says: the owner's transferAnyERC20Token refuses the deposit token
  for:
  - notes
  - evidence-1
- id: owner-rescue-call
  call: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  fn: transferAnyERC20Token(address,address,uint256)
  args:
  - '0x76911e11fddb742d75b83c9e1f611f48f19234e4'
  - '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  - 1
  from: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  reverts_with: Admin cannot transfer out deposit tokens from this vault!
  says: the owner's rescue refuses the deposit token
  for:
  - notes
  - evidence-1
- id: count
  call: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  fn: getNumberOfHolders()(uint256)
  args: []
  is: 8
  says: 8 accounts have a stake
  for:
  - notes
  - evidence-2
- id: total
  call: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  fn: totalTokens()(uint256)
  args: []
  is: 66367309900258
  says: the pool records 6.63673e-5 UNI-V2 staked in all
  for:
  - notes
  - evidence-2
  - whose
- id: cliff
  call: '0x13f421aa823f7d90730812a33f8cac8656e47dfa'
  fn: cliffTime()(uint256)
  args: []
  is: 5184000
  says: withdraw waits 5,184,000 seconds after the last deposit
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
  claims: "03784bf0c9253b82e3b6445c28499e4aaaff0c576326a2f56f857fe4945aa883"
- who: "skylenet:T-01a29ffa-0ffe-7673-b78b-27f91ffc8a5c, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gates on withdraw and emergencyWithdraw, the cliff, the staked total, the owner and the owner's rescue refusing the token re-run at the block; no other function pays the stake."
  claims: "a9f9f41ed813a6d2be89661f232cb4c5e6ff3c88b641c3d032e0dcb0501ae7a7"
related: []
---

## What happens

This DYP farm keeps the DYP/USDT LP tokens that users put in and gives them back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get them back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x13f421aa823f7d90730812a33f8cac8656e47dfa#code) refuse a caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x13f421aa823f7d90730812a33f8cac8656e47dfa#code) holds 6.63673e-05 DYP/USDT LP tokens. 0xc0bc4f3e can take out 3.78219e-05 DYP/USDT LP tokens today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. Both wait out a cliff after the last deposit, and the cliff has passed for every staker at the block. The owner can't move the deposited tokens out: transferAnyERC20Token and transferAnyOldERC20Token refuse them.

At the block, 8 accounts have a stake, 6.63673e-05 DYP/USDT LP tokens in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xc0bc4f3e, which has no code, can call emergencyWithdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4614: every claim checked against the chain at the block; holder count, staked total, cliff, owner and owner rescue added.
- 2026-12-24: #5097: at 26,690,000, 8 accounts; none has code at 26,699,774.
