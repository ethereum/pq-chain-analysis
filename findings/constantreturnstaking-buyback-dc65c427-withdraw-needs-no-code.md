---
id: constantreturnstaking-buyback-dc65c427-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their iDYP back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b"
  name: "ConstantReturnStaking_BuyBack"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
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
  source: '0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b'
  file: buyback_new.sol
  line: 847
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b'
  file: buyback_new.sol
  line: 188
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b'
  file: buyback_new.sol
  lines:
  - 1135
  - 1135
  has: noContractsAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b'
  file: buyback_new.sol
  line: 1150
  has: IERC20(TRUSTED_PLATFORM_TOKEN_ADDRESS).safeTransfer(msg.sender, amountToTransfer);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0xa44adcfed2b09cd13b97134bc37dcc3fe6964e5e'
  is: 0x
  says: an account without code can call unstake for 0.1 iDYP
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0xa44adcfed2b09cd13b97134bc37dcc3fe6964e5e'
  override:
    '0xa44adcfed2b09cd13b97134bc37dcc3fe6964e5e':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b'
  fn: depositedTokens(address)(uint256)
  args:
  - '0xc376ecff7b4b82c8b0a53a3043a0bc0b94c61ac3'
  is: 113930637216954061027596
  says: 0xc376ecff has 113,930.64 iDYP in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xc376ecff7b4b82c8b0a53a3043a0bc0b94c61ac3'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0xc376ecff7b4b82c8b0a53a3043a0bc0b94c61ac3'
  reverts_with: No Contracts Allowed!
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b'
  data: '0xbd97b375000000000000000000000000000000000000000000000000016345785d8a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000'
  from: '0xc376ecff7b4b82c8b0a53a3043a0bc0b94c61ac3'
  override:
    '0xc376ecff7b4b82c8b0a53a3043a0bc0b94c61ac3':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xbd100d061e120b2c67a24453cf6368e63f1be056'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b'
  is: 963392120603995375
  says: the contract holds 0.963392 iDYP
  for:
  - whose
  - notes
- id: head-code
  code: '0xc376ecff7b4b82c8b0a53a3043a0bc0b94c61ac3'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f89-b152-75ad-822a-5dce49778d0e, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on unstake, the delegated staker's refusal and the iDYP balance re-run at the block; no other function returns a stake."
  claims: "eab6c3bacb5fd24eef11d349d36264fdfccc7280914e3bd0b2e8a82dd053f9e8"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "cf7b181c0f995a773c083cb52447c1719f6a823c089728832fffadc90d2b29e1"
related: []
---

## What happens

This iDYP staking pool keeps the iDYP that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its iDYP back. One account with a stake already has code.

## Evidence

- [unstake](https://etherscan.io/address/0xdc65c4277d626d6a29c9dc42eb396d354fa5e85b#code) refuses a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xc376ecff7b4b82c8b0a53a3043a0bc0b94c61ac3) with 113,930.64 iDYP in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

unstake carries a check that reads the caller's code size, and pays only the caller. The owner can move tokens out with claimAnyToken once a waiting time is over, so it could repay a refused user by hand; nothing obliges it to. unstake swaps the stake into another token before it pays it out.

At the block, 2 accounts have a stake, 113,932.62 iDYP in all; 1 of them has code, all of it EIP-7702 delegations, with 113,930.64 iDYP. The contract holds 0.963392 iDYP, less than the recorded total, so whoever withdraws first is paid first. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. The executed calls take out 0.1 iDYP, because the pool holds too little for a full withdrawal. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xa44adcfe, which has no code, can call unstake, and is refused once it has one byte of code. 0xc376ecff is refused as it is.
- The contract's holder list was read at the block, and each holder's stake and code read.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 2 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0xc376ecff7b4b82c8b0a53a3043a0bc0b94c61ac3.
