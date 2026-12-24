---
id: goldfarmfaasforone-9ac22f8e-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their SHINJA back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; some accounts with a stake already have some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x9ac22f8e5a70f57a40b5890338be8ba771183dfe"
  name: "GoldFarmFaaSForOne"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9ac22f8e5a70f57a40b5890338be8ba771183dfe#code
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
  source: '0x9ac22f8e5a70f57a40b5890338be8ba771183dfe'
  file: GoldFarmFaaSForOne.sol
  line: 1174
  has: require(Address.isContract(account) == false, "Contracts are not allowed to interact with the farm");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x9ac22f8e5a70f57a40b5890338be8ba771183dfe'
  file: GoldFarmFaaSForOne.sol
  line: 393
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x9ac22f8e5a70f57a40b5890338be8ba771183dfe'
  file: GoldFarmFaaSForOne.sol
  line: 1289
  has: function withdraw(uint256 amount) public updateReward(msg.sender)
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x9ac22f8e5a70f57a40b5890338be8ba771183dfe'
  file: GoldFarmFaaSForOne.sol
  line: 1295
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x9ac22f8e5a70f57a40b5890338be8ba771183dfe'
  data: '0x2e1a7d4d000000000000000000000000000000000000000028730ff37140285bdd7b0000'
  from: '0x38fc00523a9a85d1d4256fa33571c86902bce854'
  is: 0x
  says: an account without code can call withdraw for 12,518,502 trillion SHINJA
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0x9ac22f8e5a70f57a40b5890338be8ba771183dfe'
  data: '0x2e1a7d4d000000000000000000000000000000000000000028730ff37140285bdd7b0000'
  from: '0x38fc00523a9a85d1d4256fa33571c86902bce854'
  override:
    '0x38fc00523a9a85d1d4256fa33571c86902bce854':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0x9ac22f8e5a70f57a40b5890338be8ba771183dfe'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb192775ac0ea4ba6f46d1be97c81b153538bac29'
  is: 116550703905425014500000000
  says: 0xb192775a has 116,551 trillion SHINJA in it
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: their-code
  code: '0xb192775ac0ea4ba6f46d1be97c81b153538bac29'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
  - what
  - justification
- id: refused
  call: '0x9ac22f8e5a70f57a40b5890338be8ba771183dfe'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000060689251a6a162d3628100'
  from: '0xb192775ac0ea4ba6f46d1be97c81b153538bac29'
  reverts_with: Contracts are not allowed to interact with the farm
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0x9ac22f8e5a70f57a40b5890338be8ba771183dfe'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000060689251a6a162d3628100'
  from: '0xb192775ac0ea4ba6f46d1be97c81b153538bac29'
  override:
    '0xb192775ac0ea4ba6f46d1be97c81b153538bac29':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xab167e816e4d76089119900e941befdfa37d6b32'
  fn: balanceOf(address)(uint256)
  args:
  - '0x9ac22f8e5a70f57a40b5890338be8ba771183dfe'
  is: 14361358024305128292761351318
  says: the contract holds 14,361,358 trillion SHINJA
  for:
  - whose
  - notes
- id: head-code
  code: '0xb192775ac0ea4ba6f46d1be97c81b153538bac29'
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
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw and exit, the delegated staker's refusal and the SHINJA balance re-run at the block; the holder counts match totalSupply."
  claims: "bb933623dc80a26009350e51bcd0227c48bdbc8b783e369542a49a5644765ea2"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "ae4bf1f08de33256a2fd4b4022e96665d1ac87d7bdfe076f07861c16ddb48b29"
related: []
---

## What happens

This SHINJA farm keeps the SHINJA that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its SHINJA back. Some accounts with a stake already have code.

## Evidence

- [withdraw](https://etherscan.io/address/0x9ac22f8e5a70f57a40b5890338be8ba771183dfe#code) refuses a caller that has code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0xb192775ac0ea4ba6f46d1be97c81b153538bac29) with 116,551 trillion SHINJA in it already has code, a delegation. Its withdrawal is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The owner can take tokens out with emergencySaveLostTokens, so it could repay a refused user by hand; nothing obliges it to.

At the block, 770 accounts have a stake, 36,321,648 trillion SHINJA in all; 52 of them have code, all of it EIP-7702 delegations, with 709,381 trillion SHINJA. The contract holds 14,361,358 trillion SHINJA, less than the recorded total, so whoever withdraws first is paid first. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), all 52 refused accounts still have EIP-7702 delegations (0xef0100), clearable with their keys; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x38fc0052, which has no code, can call withdraw, and is refused once it has one byte of code. 0xb192775a is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4545: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
