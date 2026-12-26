---
id: kanyestake-a95f4b4d-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their YE back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0"
  name: "KanyeStake"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x486721225af21d83972553d20e9f52763e611280"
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
  source: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  file: KanyeStake.sol
  line: 517
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  file: KanyeStake.sol
  line: 525
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  file: KanyeStake.sol
  lines:
  - 655
  - 657
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  file: KanyeStake.sol
  lines:
  - 679
  - 681
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  file: KanyeStake.sol
  line: 666
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000002b338f63a9f672a780000'
  from: '0x0f603b5077087e3297c14c610b0566f016abdf07'
  is: 0x
  says: an account without code can call withdraw for 3,264,206 YE
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  data: '0x2e1a7d4d00000000000000000000000000000000000000000002b338f63a9f672a780000'
  from: '0x0f603b5077087e3297c14c610b0566f016abdf07'
  override:
    '0x0f603b5077087e3297c14c610b0566f016abdf07':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0x781b758197d4089f7d784745e81ea224a17748ef'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  is: 25592062568719863900642908
  says: the contract holds 25,592,062.57 YE
  for:
  - whose
  - notes
  - evidence-2
- id: owner-fn
  source: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  file: KanyeStake.sol
  line: 746
  has: function recoverERC20(
  says: the function the notes name for the owner or admin
  for:
  - notes
- id: origin
  source: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  file: KanyeStake.sol
  line: 518
  has: 'require(msg.sender == tx.origin, "proxy contract not allowed");'
  says: 'the check also requires the caller to be the transaction''s origin'
  for:
  - notes
- id: exit
  source: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  file: KanyeStake.sol
  lines:
  - 697
  - 698
  has: 'withdraw(_balances[msg.sender]);'
  says: 'exit routes through withdraw, so it is refused too'
  for:
  - notes
- id: owner-only
  source: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  file: KanyeStake.sol
  lines:
  - 746
  - 748
  has: 'onlyOwner'
  says: 'only the owner can call recoverERC20'
  for:
  - notes
- id: owner-lock
  source: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  file: KanyeStake.sol
  line: 751
  has: 'require(block.timestamp >= periodFinish + 2 hours, "Lock Time is not over");'
  says: 'recoverERC20 only works two hours after the reward period ends'
  for:
  - notes
- id: locked
  call: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  fn: 'locked()(bool)'
  is: true
  says: 'the reward lock is on'
  for:
  - notes
- id: period
  call: '0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0'
  fn: 'periodFinish()(uint256)'
  is: 1668408139
  says: 'the reward period ended before the block, so the lock no longer blocks withdraw'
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
  claims: "ff33782a37f6e0fba44cad8522989ba72c1e4f3c2569cf6e843c4b4114acffbf"
related: []
---

## What happens

This YE staking pool keeps the YE that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its YE back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0#code) refuse every account with code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0xa95f4b4d84db06a660011ce5bc5f0974b7b458f0#code) holds 25,592,062.57 YE. 0x0f603b50 can take out 3,264,206 YE today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The check also requires the caller to be the transaction's origin, which a migrated account that sends its own transactions passes. Withdraw waits for the reward period to end while the contract is locked, and that period ended before the block. exit calls withdraw, so it is refused too. The owner can take any token out with recoverERC20 two hours after the reward period ends, so it could repay a refused user by hand; nothing obliges it to.

At the block, 6 accounts have a stake, 5,804,204 YE in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x0f603b50, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-23: #4615: checked; gate, exits, holders and guards re-read at the block; 6 stakers, none with code.
- 2026-12-24: #5097: at 26,690,000, 6 accounts; none has code at 26,699,774.
