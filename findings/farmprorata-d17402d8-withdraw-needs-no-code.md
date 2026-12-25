---
id: farmprorata-d17402d8-withdraw-needs-no-code
format: 2
title: 'The farmer in this LP farm cannot leave once its account has code'
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks unless the farmer moves its account to code; then the only call that returns its stake refuses it.'
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0xd17402d83646c94bd3b7c70225f49d8deaa726d0"
  name: "FarmProRata"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd17402d83646c94bd3b7c70225f49d8deaa726d0#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xf00f86d98e6c05caa5194c8f3c2a774fefd03204"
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
  source: '0xd17402d83646c94bd3b7c70225f49d8deaa726d0'
  file: FarmProRata.sol
  line: 1006
  has: require(!(address(msg.sender).isContract()) && tx.origin == msg.sender, "No Contracts Allowed!");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0xd17402d83646c94bd3b7c70225f49d8deaa726d0'
  file: FarmProRata.sol
  line: 429
  has: assembly { size := extcodesize(account) }
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0xd17402d83646c94bd3b7c70225f49d8deaa726d0'
  file: FarmProRata.sol
  lines:
  - 1323
  - 1334
  has: noContractsAllowed
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0xd17402d83646c94bd3b7c70225f49d8deaa726d0'
  file: FarmProRata.sol
  line: 1353
  has: IERC20(withdrawAsToken).safeTransfer(msg.sender, withdrawTokenReceived);
  says: the proceeds of the LP tokens are paid to the caller
  for:
  - what
  - notes
- id: stake
  call: '0xd17402d83646c94bd3b7c70225f49d8deaa726d0'
  fn: depositedTokens(address)(uint256)
  args:
  - '0x0c61c4a43a4389e63439f179d7ceea59226713e4'
  is: 2187942841274214097777
  says: 0x0c61c4a4 has 2,187.94 LP tokens in the farm
  for:
  - evidence-2
  - notes
- id: plain
  call: '0xd17402d83646c94bd3b7c70225f49d8deaa726d0'
  data: '0xa6f5388c000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000769bce75ebc067a371000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0c61c4a43a4389e63439f179d7ceea59226713e4'
  is: 0x
  says: a farmer without code can take out its 2,187.94 LP tokens as WETH
  for: &id001
  - what
  - evidence-2
  - justification
  - action
- id: coded
  call: '0xd17402d83646c94bd3b7c70225f49d8deaa726d0'
  data: '0xa6f5388c000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc20000000000000000000000000000000000000000000000769bce75ebc067a371000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0c61c4a43a4389e63439f179d7ceea59226713e4'
  override:
    '0x0c61c4a43a4389e63439f179d7ceea59226713e4':
      code: '0x00'
  reverts_with: No Contracts Allowed!
  says: the same call is refused once that account has one byte of code
  for: *id001
- id: held
  call: '0xfa4a60310b275c49c4687f591b0e2ba3a4044f32'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd17402d83646c94bd3b7c70225f49d8deaa726d0'
  is: 2187942841274214097777
  says: the contract holds 2,187.94 LP tokens
  for:
  - whose
  - notes
  - evidence-2
- id: holder-1
  code: '0x0c61c4a43a4389e63439f179d7ceea59226713e4'
  is: empty
  says: the only farmer has no code
  for:
  - notes
- id: owner-rescue
  source: '0xd17402d83646c94bd3b7c70225f49d8deaa726d0'
  file: FarmProRata.sol
  line: 1610
  has: function claimAnyToken(address token, address recipient, uint amount) external onlyOwner {
  says: the owner can move tokens out with claimAnyToken
  for:
  - notes
- id: rescue-time
  source: '0xd17402d83646c94bd3b7c70225f49d8deaa726d0'
  file: FarmProRata.sol
  line: 1612
  has: require(now > adminClaimableTime, "Contract not expired yet!");
  says: the owner's rescue waits until adminClaimableTime
  for:
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a29f53-6a3b-72e4-8114-b9406c0a56f0, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The gate on withdraw, the owner's timed claimAnyToken, the 2,187.94 LP tokens held and the farmer's code re-run at the block; no other function returns the stake."
  claims: "d523cdb0ff81e54894afb1dea3a686dd8d9c5f47072311668d3e97f19854bb55"
related: []
---

## What happens

This farm keeps the Uniswap LP tokens that users put in. withdraw turns a user's LP tokens into one token and pays it to the user itself. That call refuses an account that has code. A user whose account moves to code can no longer get its stake back.

## Evidence

- [withdraw](https://etherscan.io/address/0xd17402d83646c94bd3b7c70225f49d8deaa726d0#code) refuses any caller that has code. No other function returns a stake to its owner.
- [The contract](https://etherscan.io/address/0xd17402d83646c94bd3b7c70225f49d8deaa726d0#code) holds 2,187.94 LP tokens. 0x0c61c4a4 can take out 2,187.94 today, but not once its account has code.

## Reviewer notes

### Mechanism

withdraw(address,uint256,uint256[],uint256) carries noContractsAllowed, which reads the caller's code size. It removes the liquidity, swaps it into the token the caller names from the farm's list, and pays only the caller. claim carries the check too. After a waiting time the owner can move tokens out with claimAnyToken, so it could repay a refused user by hand; nothing obliges it to.

At the block, one account has a stake: 0x0c61c4a4, with 2,187.94 LP tokens. It has no code. Code adopted in place under EIP-8298 stays, and so does the check's answer; an EIP-7702 delegation can be cleared first.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Source: Sourcify's copy of the verified source.
- Executed as read-only calls at the block: 0x0c61c4a4, which has no code, can withdraw its whole stake as WETH, and is refused once it has one byte of code.
- Every account that ever sent the contract a transaction or moved a token with it was listed, and its stake and code read at the block.

### History

- 2026-12-22: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-22: #4582: filed as a PQ-26 candidate from a scan of every mainnet contract's code for exits that refuse a caller with code.
- 2026-12-24: #5097: at 26,690,000, 1 account; none has code at 26,699,774.
