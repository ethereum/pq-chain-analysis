---
id: goldfarmfaas-f475b373-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their DIREWOLF back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; some accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xf475b3738d4809406f1865d6cfec9ff0d42c4816"
  name: "GoldFarmFaaS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf475b3738d4809406f1865d6cfec9ff0d42c4816#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x27318b9165b0713a2342cc109ddabdee86b32840"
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
  source: '0xf475b3738d4809406f1865d6cfec9ff0d42c4816'
  file: GoldFarmFaaS.sol
  line: 706
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xf475b3738d4809406f1865d6cfec9ff0d42c4816'
  file: GoldFarmFaaS.sol
  line: 397
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xf475b3738d4809406f1865d6cfec9ff0d42c4816'
  file: GoldFarmFaaS.sol
  line: 849
  has: function withdraw(uint256 amount) public updateReward(msg.sender)
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xf475b3738d4809406f1865d6cfec9ff0d42c4816'
  file: GoldFarmFaaS.sol
  line: 855
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xf475b3738d4809406f1865d6cfec9ff0d42c4816'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000025cbedd397867'
  from: '0x87325e6dab6a2e8a0e841bde4a74014da26ed700'
  is: 0x
  says: an account without code can call withdraw for 6.649 trillion DIREWOLF
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xf475b3738d4809406f1865d6cfec9ff0d42c4816'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000000000025cbedd397867'
  from: '0x87325e6dab6a2e8a0e841bde4a74014da26ed700'
  override:
    '0x87325e6dab6a2e8a0e841bde4a74014da26ed700':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xf475b3738d4809406f1865d6cfec9ff0d42c4816'
  fn: balanceOf(address)(uint256)
  args:
  - '0xdac269fc700c2c9ec831949afd1863c593c6832a'
  is: 179663424398410
  says: 0xdac269fc has 1.797 trillion DIREWOLF in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0xdac269fc700c2c9ec831949afd1863c593c6832a'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0xf475b3738d4809406f1865d6cfec9ff0d42c4816'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000a3672697244a'
  from: '0xdac269fc700c2c9ec831949afd1863c593c6832a'
  reverts_with: Contracts are not allowed to interact with the farm
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xf475b3738d4809406f1865d6cfec9ff0d42c4816'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000a3672697244a'
  from: '0xdac269fc700c2c9ec831949afd1863c593c6832a'
  override:
    '0xdac269fc700c2c9ec831949afd1863c593c6832a':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xbdea5bb640dbfc4593809deec5cdb8f99b704cd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf475b3738d4809406f1865d6cfec9ff0d42c4816'
  is: 3693986461672432
  says: the contract holds 36.94 trillion DIREWOLF
  for:
  - whose
  - notes
- id: head-code
  code: '0xdac269fc700c2c9ec831949afd1863c593c6832a'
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
- who: "skylenet:T-01a29e60-2bc9-75cb-99fd-2d11b440a26b, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and exit, the delegated staker's refusal and the DIREWOLF balance re-run at the block; no other function returns the stake."
  claims: "3aa65b97705ae7c86dcebf05329d32b5a0ab397bfc90eb9f1790e292d9958237"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "11a155c5137d25f5f86c48db4c7dc4848717512bd0c96b2b7baba37a206a7c8d"
related: []
---

## What happens

This DIREWOLF farm keeps the DIREWOLF that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its DIREWOLF back. Some accounts with a stake already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0xf475b3738d4809406f1865d6cfec9ff0d42c4816#code) refuses a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xdac269fc700c2c9ec831949afd1863c593c6832a) with 1.797 trillion DIREWOLF in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The owner can take tokens out with emergencySaveLostTokens, so it could repay a refused user by hand; nothing obliges it to.

At the block, 48 accounts have a stake, 35.55 trillion DIREWOLF in all; 2 of them have code, all of it EIP-7702 delegations, with 2.151 trillion DIREWOLF. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 2 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x87325e6d, which has no code, can call withdraw, and is refused once it has one byte of code. 0xdac269fc is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 48 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0xdac269fc700c2c9ec831949afd1863c593c6832a.
