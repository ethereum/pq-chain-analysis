---
id: transmutereth-8d513e65-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their alETH back'
status: candidate
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f"
  name: "TransmuterEth"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 117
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
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 234
  has: require(!address(msg.sender).isContract() && msg.sender == tx.origin, "no contract calls");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: '@openzeppelin/contracts/utils/Address.sol'
  line: 33
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-unstake
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 352
  has: function unstake(uint256 amount) public noContractAllowed()
  says: unstake carries that check
  for:
  - what
  - evidence-1
- id: exit-exit
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 484
  has: function exit() public noContractAllowed()
  says: exit carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  file: contracts/TransmuterEth.sol
  line: 358
  has: IERC20Burnable(alToken).safeTransfer(sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000cf1921efce38e7'
  from: '0x7f1574d79c5791f98a57ffc1a46833197ee1e908'
  is: 0x
  says: an account without code can call unstake for 0.058293 alETH
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  data: '0x2e17de7800000000000000000000000000000000000000000000000000cf1921efce38e7'
  from: '0x7f1574d79c5791f98a57ffc1a46833197ee1e908'
  override:
    '0x7f1574d79c5791f98a57ffc1a46833197ee1e908':
      code: '0x00'
  reverts_with: no contract calls
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x0100546f2cd4c9d97f798ffc9755e47865ff7ee6'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f'
  is: 78363094836549245
  says: the contract holds 0.0783631 alETH
  for:
  - whose
  - notes
  - evidence-2
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews: []
related: []
---

## What happens

TransmuterEth keeps the alETH that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its alETH back.

## Evidence

- [unstake and exit](https://etherscan.io/address/0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x8d513e6552aae771cabd6b2bf8875a8a2e38f19f#code) holds 0.0783631 alETH. 0x7f1574d7 can take out 0.058293 alETH today, but not once its account has code.

## Reviewer notes

### Mechanism

unstake and exit carry a check that reads the caller's code size, and pay only the caller. Governance can move ETH and the pool's WETH, but no function pays one account's alETH for it.

At the block, 3 accounts have a stake, 0.0783631 alETH in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first. claim and transmute, which turn the alETH into ETH, carry the same check.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x7f1574d7, which has no code, can call unstake, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
