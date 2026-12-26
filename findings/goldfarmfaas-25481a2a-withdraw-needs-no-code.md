---
id: goldfarmfaas-25481a2a-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their FEG back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; 8 accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x25481a2a4c2f8a08c57056727a4b8c474e339aa1"
  name: "GoldFarmFaaS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x25481a2a4c2f8a08c57056727a4b8c474e339aa1#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Withdraw the stake before the account moves to code; a delegated account can clear its delegation first and then withdraw.'
evidence_level: onchain
checks:
- id: gate
  source: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  file: GoldFarmFaaS.sol
  line: 692
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  file: GoldFarmFaaS.sol
  line: 397
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  file: GoldFarmFaaS.sol
  line: 816
  has: function withdraw(uint256 amount) public updateReward(msg.sender) noContract(msg.sender) nonReentrant
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  file: GoldFarmFaaS.sol
  line: 821
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000298a8c7df7f5d60000'
  from: '0xcd379dcb3e30730ebc7ae0a1470a0c172205c39e'
  is: 0x
  says: an account without code can call withdraw for 766,300,000,000 FEG
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000298a8c7df7f5d60000'
  from: '0xcd379dcb3e30730ebc7ae0a1470a0c172205c39e'
  override:
    '0xcd379dcb3e30730ebc7ae0a1470a0c172205c39e':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe3ccc348542aa666cffa65004ea111a7fc88fc09'
  is: 970000000000000000
  says: 0xe3ccc348 has 970,000,000 FEG in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0xe3ccc348542aa666cffa65004ea111a7fc88fc09'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000d7621dc58210000'
  from: '0xe3ccc348542aa666cffa65004ea111a7fc88fc09'
  reverts_with: Contracts are not allowed to interact with the farm
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000d7621dc58210000'
  from: '0xe3ccc348542aa666cffa65004ea111a7fc88fc09'
  override:
    '0xe3ccc348542aa666cffa65004ea111a7fc88fc09':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0x389999216860ab8e0175387a0c90e5c52522c945'
  fn: balanceOf(address)(uint256)
  args:
  - '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  is: 1987567113909136913925
  says: the contract holds 1.988 trillion FEG
  for:
  - whose
  - notes
- id: exit
  source: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  file: GoldFarmFaaS.sol
  lines:
  - 827
  - 828
  has: 'withdraw(balanceOf(msg.sender));'
  says: 'exit routes through withdraw, so it is refused too'
  for:
  - notes
- id: owner
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  fn: 'owner()(address)'
  is: '0x0000000000000000000000000000000000000000'
  says: 'the farm''s owner is the zero address'
  for:
  - notes
- id: code-2
  code: '0x2431c72f45219bd080c18ea38a5979b4c52ed614'
  is: delegation
  says: 'one of the 8 stakers with code has a delegation'
  for:
  - notes
- id: stake-2
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x2431c72f45219bd080c18ea38a5979b4c52ed614'
  is: 830000000
  says: 'that coded staker has 0.83 FEG in it'
  for:
  - notes
- id: code-3
  code: '0x59ebb1da6fc3de22ffb45e8d25eac7d5f4b0c668'
  is: delegation
  says: 'one of the 8 stakers with code has a delegation'
  for:
  - notes
- id: stake-3
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x59ebb1da6fc3de22ffb45e8d25eac7d5f4b0c668'
  is: 539989772
  says: 'that coded staker has 0.539989772 FEG in it'
  for:
  - notes
- id: code-4
  code: '0x829b130e8e818c180f4492047f9eef8f4a18234d'
  is: delegation
  says: 'one of the 8 stakers with code has a delegation'
  for:
  - notes
- id: stake-4
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x829b130e8e818c180f4492047f9eef8f4a18234d'
  is: 380000667
  says: 'that coded staker has 0.380000667 FEG in it'
  for:
  - notes
- id: code-5
  code: '0xdac269fc700c2c9ec831949afd1863c593c6832a'
  is: delegation
  says: 'one of the 8 stakers with code has a delegation'
  for:
  - notes
- id: stake-5
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xdac269fc700c2c9ec831949afd1863c593c6832a'
  is: 79946057
  says: 'that coded staker has 0.079946057 FEG in it'
  for:
  - notes
- id: code-6
  code: '0xd2ddb0e1c223a873c77ee80497e9d82c1002e483'
  is: delegation
  says: 'one of the 8 stakers with code has a delegation'
  for:
  - notes
- id: stake-6
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xd2ddb0e1c223a873c77ee80497e9d82c1002e483'
  is: 4304733
  says: 'that coded staker has 0.004304733 FEG in it'
  for:
  - notes
- id: code-7
  code: '0xd1089fb6a58f2348d8eea31d1aafa5a05e7312eb'
  is: delegation
  says: 'one of the 8 stakers with code has a delegation'
  for:
  - notes
- id: stake-7
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0xd1089fb6a58f2348d8eea31d1aafa5a05e7312eb'
  is: 1898988
  says: 'that coded staker has 0.001898988 FEG in it'
  for:
  - notes
- id: code-8
  code: '0x0dea640e2cc913721ca83bc56c8602ee71547151'
  is: delegation
  says: 'one of the 8 stakers with code has a delegation'
  for:
  - notes
- id: stake-8
  call: '0x25481a2a4c2f8a08c57056727a4b8c474e339aa1'
  fn: 'balanceOf(address)(uint256)'
  args:
  - '0x0dea640e2cc913721ca83bc56c8602ee71547151'
  is: 96012
  says: 'that coded staker has 0.000096012 FEG in it'
  for:
  - notes
- id: head-code
  code: '0xe3ccc348542aa666cffa65004ea111a7fc88fc09'
  is: delegation
  at: 26691755
  says: at the head the refused account still has an EIP-7702 delegation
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
  claims: "7f0b91a43e4e003eb4ab84f29e57644be6684e894343f670c57eb28202a3f40c"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "e96e6d552992d98c3c3d9dee89b356316ffd95b8c5920b7e3756855d00faad49"
related: []
---

## What happens

This FEG farm keeps the FEG that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its FEG back. 8 accounts with a stake already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x25481a2a4c2f8a08c57056727a4b8c474e339aa1#code) refuses every account with code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xe3ccc348542aa666cffa65004ea111a7fc88fc09) with 970,000,000 FEG in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The farm has no owner left (owner() is the zero address), so nobody can repay a refused user by hand.

At the block, 55 accounts have a stake, 1.129 trillion FEG in all; 8 of them have code, EIP-7702 delegations, with 970,000,001.84 FEG. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 8 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xcd379dcb, which has no code, can call withdraw, and is refused once it has one byte of code. 0xe3ccc348 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 55 stakers, 8 with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 55 accounts; at 26,699,774, 8 have EIP-7702 delegations: 0xe3ccc348542aa666cffa65004ea111a7fc88fc09, 0x2431c72f45219bd080c18ea38a5979b4c52ed614, 0x59ebb1da6fc3de22ffb45e8d25eac7d5f4b0c668, 0x829b130e8e818c180f4492047f9eef8f4a18234d, 0xdac269fc700c2c9ec831949afd1863c593c6832a, 0xd2ddb0e1c223a873c77ee80497e9d82c1002e483, 0xd1089fb6a58f2348d8eea31d1aafa5a05e7312eb, 0x0dea640e2cc913721ca83bc56c8602ee71547151.
