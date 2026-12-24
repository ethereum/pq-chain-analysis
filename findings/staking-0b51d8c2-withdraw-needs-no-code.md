---
id: staking-0b51d8c2-withdraw-needs-no-code
format: 2
title: 'Stakers whose account has code cannot get their OBTC back'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless a user moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7"
  name: "Staking"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa9ae43d7a45209f2a6c3feff2061bf5765f3d060"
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
  source: '0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7'
  file: Staking.sol
  line: 652
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7'
  file: Staking.sol
  line: 660
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7'
  file: Staking.sol
  lines:
  - 802
  - 804
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7'
  file: Staking.sol
  lines:
  - 824
  - 826
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7'
  file: Staking.sol
  line: 811
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000026e99e9d8dd52e8740'
  from: '0x4f5fff35ec6fcf5ddb70aa2079a78d19e94d57c3'
  is: 0x
  says: an account without code can call withdraw for 717.81 OBTC
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000026e99e9d8dd52e8740'
  from: '0x4f5fff35ec6fcf5ddb70aa2079a78d19e94d57c3'
  override:
    '0x4f5fff35ec6fcf5ddb70aa2079a78d19e94d57c3':
      code: '0x00'
  reverts_with: contract not allowed
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xbfba57800bce200915499078289299c86af4a379'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7'
  is: 5981691077811704019377
  says: the contract holds 5,981.69 OBTC
  for:
  - whose
  - notes
  - evidence-2
- id: total
  call: '0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7'
  fn: 'totalSupply()(uint256)'
  is: 1652515270450377800000
  says: 'the pool records 1,652.52 OBTC staked in all'
  for:
  - notes
  - whose
- id: owner-take
  source: '0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7'
  file: 'Staking.sol'
  lines:
  - 893
  - 896
  has: 'block.timestamp >= periodFinish + 2 hours, "Lock Time is not over"'
  says: 'the owner can take tokens out after the reward period'
  for:
  - notes
- id: holder-1
  code: '0x4f5fff35ec6fcf5ddb70aa2079a78d19e94d57c3'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-2
  code: '0x5b7bba5d0da508279365b80dae4220701dd13ea1'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-3
  code: '0xdc42a7787e569d2b8012dfd2357160d8375b8d73'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-4
  code: '0x8388e0f597e5671d658f88232193f98da0599f34'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-5
  code: '0x95d10e627890d33ed8711f9b879d04d1244f3e70'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-6
  code: '0xdd815fa5e30c8ef95fee09a62f8d74576a5a9eb5'
  is: empty
  says: 'one of the seven stakers has no code'
  for:
  - notes
- id: holder-7
  code: '0xfae0dee509498f98fd912d021f0c3ba89344a83c'
  is: empty
  says: 'one of the seven stakers has no code'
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
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw and emergencyWithdraw carry notContract reading extcodesize(msg.sender), pay only msg.sender, and revert with 'contract not allowed' once the caller has code; a no-code caller takes 717.81 OBTC today. The pool holds 5,981.69 OBTC and records 1,652.52 staked for 7 stakers, all with no code; the owner's removeTokens is locked until two hours after the reward period. No other card covers this address."
  claims: "3114a48f92f6e63c708d95d29327268a1dc18af79a767626603cd4d1a126153d"
related: []
---

## What happens

This OBTC staking pool keeps the OBTC that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its OBTC back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x0b51d8c24f05f34c0fa1b2058860423d0ced10a7#code) holds 5,981.69 OBTC. 0x4f5fff35 can take out 717.81 OBTC today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can take any token out with removeTokens two hours after the reward period, so it could repay a refused user by hand; nothing obliges it to.

At the block, 7 accounts have a stake, 1,652.52 OBTC in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x4f5fff35, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 7 accounts; none has code at 26,699,774.
