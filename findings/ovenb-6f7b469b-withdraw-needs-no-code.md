---
id: ovenb-6f7b469b-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their fUSD back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x6f7b469b72f5627b3d663b4d1580622e6a7f7841"
  name: "OvenB"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6f7b469b72f5627b3d663b4d1580622e6a7f7841#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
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
  source: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  file: contracts/OvenB.sol
  line: 158
  has: require(!address(msg.sender).isContract() && msg.sender == tx.origin, 'no contract calls');
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 33
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  file: contracts/OvenB.sol
  lines:
  - 276
  - 276
  has: noContractAllowed
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-exit
  source: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  file: contracts/OvenB.sol
  lines:
  - 422
  - 422
  has: noContractAllowed
  says: exit carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  file: contracts/OvenB.sol
  line: 287
  has: IERC20Burnable(friesToken).safeTransfer(sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  data: '0x2e17de78000000000000000000000000000000000000000000000000020b995442ff4000'
  from: '0xe7ed9a92ed356e73ebdfc8a7b130183a036e77f6'
  is: 0x
  says: an account without code can call unstake for 0.14738 fUSD
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  data: '0x2e17de78000000000000000000000000000000000000000000000000020b995442ff4000'
  from: '0xe7ed9a92ed356e73ebdfc8a7b130183a036e77f6'
  override:
    '0xe7ed9a92ed356e73ebdfc8a7b130183a036e77f6':
      code: '0x00'
  reverts_with: no contract calls
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x42ef9077d8e79689799673ae588e046f8832cb95'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  is: 147380000000000000
  says: the contract holds 0.14738 fUSD
  for:
  - whose
  - notes
  - evidence-2
- id: total
  call: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  fn: 'totalSupplyFriesTokens()(uint256)'
  is: 147380000000000000
  says: 'the pool records 0.14738 fUSD staked in all'
  for:
  - notes
  - whose
- id: their-code
  code: '0xe7ed9a92ed356e73ebdfc8a7b130183a036e77f6'
  is: empty
  says: 'the sole staker has no code at the block'
  for:
  - notes
  - evidence-2
- id: claim
  source: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  file: 'contracts/OvenB.sol'
  line: 261
  has: 'function claim() public noContractAllowed {'
  says: 'claim carries the same check'
  for:
  - notes
- id: force-source
  source: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  file: 'contracts/OvenB.sol'
  line: 365
  has: 'function forceExchange(address toTransmute)'
  says: 'forceExchange pays an overfilled account its deposit in the base token'
  for:
  - notes
- id: force-reverts
  call: '0x6f7b469b72f5627b3d663b4d1580622e6a7f7841'
  data: '0x6ba478d2000000000000000000000000e7ed9a92ed356e73ebdfc8a7b130183a036e77f6'
  from: '0x5a0145065e7bc66d36a4722ad159c1305c8e42cd'
  reverts_with: '!overflow'
  says: 'forceExchange reverts for the sole staker because its pending yield does not exceed its stake'
  for:
  - notes

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-5bfe-71d9-a198-59f55b8fb9b8, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: unstake and exit carry noContractAllowed on extcodesize(msg.sender), pay only msg.sender, and revert with 'no contract calls' once the caller has code; claim carries the same check, no admin function pays a stake, and forceExchange reverts for the sole staker with 'oven: !overflow'. The contract holds 0.14738 fUSD and records 0.14738 staked for 1 staker with no code. No other card covers this address."
  claims: "05c9afee35ec55dcb9baff146af68524ab1f4e2b1d3bd36a4ab53b5c7dacf8b3"
related: []
---

## What happens

This Oven keeps the fUSD that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its fUSD back.

## Evidence

- [unstake and exit](https://etherscan.io/address/0x6f7b469b72f5627b3d663b4d1580622e6a7f7841#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x6f7b469b72f5627b3d663b4d1580622e6a7f7841#code) holds 0.14738 fUSD. 0xe7ed9a92 can take out 0.14738 fUSD today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake and exit carry a check that reads the caller's code size, and pay only the caller. claim, which pays out what a stake has been exchanged into, carries the check too. No admin function pays one account's stake for it. forceExchange(toTransmute) also carries the check on its caller and reverts for the sole staker (oven: !overflow), whose pending yield does not exceed its stake.

At the block, 1 account has a stake, 0.14738 fUSD in all; it has no code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xe7ed9a92, which has no code, can call unstake, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
