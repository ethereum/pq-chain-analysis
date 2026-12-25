---
id: farmprorata-924becc8-withdraw-needs-no-code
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
  address: "0x924becc8f4059987e4bc4b741b7c354ff52c25e4"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x924becc8f4059987e4bc4b741b7c354ff52c25e4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f"
value:
  usd: 1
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
  source: '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  file: browser/staking11.sol
  line: 759
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  file: browser/staking11.sol
  line: 303
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  file: browser/staking11.sol
  lines:
  - 941
  - 941
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  file: browser/staking11.sol
  lines:
  - 960
  - 960
  has: noContractsAllowed
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  file: browser/staking11.sol
  line: 949
  has: transfer(msg.sender, amountToWithdraw)
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: plain
  call: '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000f7c1db6a2'
  from: '0xc4ff293174198e9aeb8f655673100eeedcbbfb1a'
  is: 0x
  says: an account without code can call withdraw for 6.65068e-08 LP tokens
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000000000000f7c1db6a2'
  from: '0xc4ff293174198e9aeb8f655673100eeedcbbfb1a'
  override:
    '0xc4ff293174198e9aeb8f655673100eeedcbbfb1a':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xabd9c284116b2e757e3d4f6e36c5050aead24e0c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  is: 362587361098276
  says: the contract holds 0.000362587 LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: holders
  call: '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  fn: 'getNumberOfHolders()(uint256)'
  is: 6
  says: 'six accounts have a stake'
  for:
  - notes
  - evidence-2
- id: total
  call: '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  fn: 'totalTokens()(uint256)'
  is: 362587361098276
  says: 'the farm records 0.000362587 LP tokens staked in all'
  for:
  - notes
  - whose
- id: transfer-any
  source: '0x924becc8f4059987e4bc4b741b7c354ff52c25e4'
  file: 'browser/staking11.sol'
  line: 1190
  has: 'require(_tokenAddr != trustedDepositTokenAddress, "Admin cannot transfer out deposit tokens from this vault!");'
  says: 'the owner cannot transfer out the deposited LP token'
  for:
  - notes
- id: holder-1
  code: '0xaa048f0d476bfc1961e4153a278d7513623844d9'
  is: empty
  says: 'one of the six farmers has no code'
  for:
  - notes
- id: holder-2
  code: '0x5daa079f8a299b7c0a4c5c27be3b932f6a8fdeb9'
  is: empty
  says: 'one of the six farmers has no code'
  for:
  - notes
- id: holder-3
  code: '0x910090ea889b64b4e722ea4b8ff6d5e734dfb38f'
  is: empty
  says: 'one of the six farmers has no code'
  for:
  - notes
- id: holder-4
  code: '0xe1e2d66daccd72fe7cd3fb1c656c29f0aa080e4b'
  is: empty
  says: 'one of the six farmers has no code'
  for:
  - notes
- id: holder-5
  code: '0x6a33b68894c643a92b94a95b6d950add64b2a179'
  is: empty
  says: 'one of the six farmers has no code'
  for:
  - notes
- id: holder-6
  code: '0xc4ff293174198e9aeb8f655673100eeedcbbfb1a'
  is: empty
  says: 'one of the six farmers has no code'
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
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run on the node pass and match the verified source: withdraw carries noContractsAllowed on extcodesize(msg.sender), pays only msg.sender, and reverts with 'No Contracts Allowed!' once the caller has code; a no-code caller takes its LP stake today. The farm holds and records 0.000362587 LP tokens for 6 stakers with no code, and transferAnyERC20Token refuses the deposited token. No other card covers this address."
  claims: "4d0cef75e7b6514610935c9c854795d2c8039db7b90a4810d5f785573ff261eb"
related: []
---

## What happens

This Uniswap LP farm keeps the LP tokens that users put in and gives it back only to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its LP tokens back.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x924becc8f4059987e4bc4b741b7c354ff52c25e4#code) refuse any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0x924becc8f4059987e4bc4b741b7c354ff52c25e4#code) holds 0.000362587 LP tokens. 0xc4ff2931 can take out 6.65068e-08 LP tokens today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The owner can't move the deposited tokens out: transferAnyERC20Token refuses them.

At the block, 6 accounts have a stake, 0.000362587 LP tokens in all; none of them has code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0xc4ff2931, which has no code, can call withdraw, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 6 accounts; none has code at 26,699,774.
