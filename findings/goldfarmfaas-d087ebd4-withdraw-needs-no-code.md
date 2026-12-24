---
id: goldfarmfaas-d087ebd4-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their GOLD back'
status: confirmed
severity: INFORMATIONAL
justification: 'The only call that returns a stake refuses an account with code; one account with a stake already has some.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b"
  name: "GoldFarmFaaS"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b#code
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
  source: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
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
  source: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  file: GoldFarmFaaS.sol
  line: 397
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  file: GoldFarmFaaS.sol
  line: 800
  has: function withdraw(uint256 amount) public updateReward(msg.sender) noContract(msg.sender) nonReentrant
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  file: GoldFarmFaaS.sol
  line: 806
  has: lpToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000001e371005ed5b790000'
  from: '0x39928f6e3683aabd5bcd677ccc004664c49509c9'
  is: 0x
  says: an account without code can call withdraw for 557.37 $GOLD
  for:
  - what
  - justification
  - action
  - notes
- id: coded
  call: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000000001e371005ed5b790000'
  from: '0x39928f6e3683aabd5bcd677ccc004664c49509c9'
  override:
    '0x39928f6e3683aabd5bcd677ccc004664c49509c9':
      code: '0x00'
  reverts_with: Contracts are not allowed to interact with the farm
  says: the same call is refused once that account has one byte of code
  for:
  - what
  - justification
  - action
  - notes
- id: their-stake
  call: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  fn: balanceOf(address)(uint256)
  args:
  - '0x132db8234171cc9d8a65853cf03d5c0f46c8867e'
  is: 35999999967232
  says: 0x132db823 has 3.6e-05 $GOLD in it
  for:
  - evidence-2
  - notes
- id: their-code
  code: '0x132db8234171cc9d8a65853cf03d5c0f46c8867e'
  is: delegation
  says: that account already has code, an EIP-7702 delegation
  for:
  - evidence-2
  - notes
- id: refused
  call: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000020bde735c000'
  from: '0x132db8234171cc9d8a65853cf03d5c0f46c8867e'
  reverts_with: Contracts are not allowed to interact with the farm
  says: that account's own call is refused today
  for:
  - what
  - evidence-2
  - justification
  - action
- id: cleared
  call: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000000000020bde735c000'
  from: '0x132db8234171cc9d8a65853cf03d5c0f46c8867e'
  override:
    '0x132db8234171cc9d8a65853cf03d5c0f46c8867e':
      code: 0x
  is: 0x
  says: the same call goes through once its delegation is cleared
  for:
  - action
  - notes
- id: held
  call: '0xf1b8762a7fa8c244e36f7234edf40cfae24394e3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  is: 1236923428999998934792
  says: the contract holds 1,236.92 $GOLD
  for:
  - whose
  - notes
- id: owner-fn
  source: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  file: GoldFarmFaaS.sol
  line: 896
  has: function emergencySaveLostTokens(address _token) external onlyOwner {
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: exit
  source: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  file: GoldFarmFaaS.sol
  lines:
  - 815
  - 816
  has: 'withdraw(balanceOf(msg.sender));'
  says: 'exit routes through withdraw, so it is refused too'
  for:
  - notes
- id: breaker
  call: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  fn: 'withdrawBreaker()(bool)'
  is: false
  says: 'the owner''s pause on withdraw is off at the block'
  for:
  - notes
- id: breaker-fn
  source: '0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b'
  file: GoldFarmFaaS.sol
  line: 695
  has: 'function setBreaker(bool _breaker, uint256 _type) external onlyOwner {'
  says: 'the owner can pause withdrawals with setBreaker'
  for:
  - notes
- id: head-code
  code: '0x132db8234171cc9d8a65853cf03d5c0f46c8867e'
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
  claims: "ba8064891c5ab4eebbf7a71e74b0cfd684e9843d60f31a467a00e784116c4fd8"
- who: "skylenet:T-01a2a1bc-b664-758d-b537-379780ec9772, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card's checks re-run at the block (the exit refuses a coded caller); head-code reads the refused account as an EIP-7702 delegation at the head."
  claims: "aaef8a2f83cb4ac858b98c300e5097a026e47ead670e8479195e594b9b06bd31"
related: []
---

## What happens

This $GOLD farm keeps the $GOLD that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its $GOLD back. One account with a stake already has code.

## Evidence

- [withdraw](https://etherscan.io/address/0xd087ebd4ce520bc65faadc31ae8737fd16a6b05b#code) refuses every account with code. No other function returns a stake to its owner.
- [An account](https://etherscan.io/address/0x132db8234171cc9d8a65853cf03d5c0f46c8867e) with 3.6e-05 $GOLD in it already has code, a delegation. Its withdraw call is refused today.

## Reviewer notes

### Mechanism

withdraw carries a check that reads the caller's code size, and pays only the caller. exit calls withdraw, so it is refused too. The owner can pause withdrawals with setBreaker, off at the block. The owner can take tokens out with emergencySaveLostTokens, so it could repay a refused user by hand; nothing obliges it to.

At the block, 19 accounts have a stake, 1,236.92 $GOLD in all; 1 of them has code, an EIP-7702 delegation, with 3.6e-05 $GOLD. A delegated account can clear its delegation with its key and then withdraw; code adopted in place under EIP-8298 would stay. At the head (block 26,691,755), the refused account still has an EIP-7702 delegation (0xef0100), clearable with its key; none has other code.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x39928f6e, which has no code, can call withdraw, and is refused once it has one byte of code. 0x132db823 is refused as it is.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 19 stakers, 1 with code.
- 2026-12-23: #4773: code read at the head (block 26,691,755): the refused accounts are EIP-7702 delegations.
- 2026-12-24: #5097: at 26,690,000, 19 accounts; at 26,699,774, 1 has an EIP-7702 delegation: 0x132db8234171cc9d8a65853cf03d5c0f46c8867e.
