---
id: tokenizedstrategy-e5baf8b6-signed-shortcut-lost
format: 2
title: Yearn Aave V3 USDT Lender permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  name: TokenizedStrategy
  project: yearn-finance
  code: verified
  code_url: https://etherscan.io/address/0x254a93feff3beef9ca004e913bb5443754e8ab19#code
  proxy_of: '0x254a93feff3beef9ca004e913bb5443754e8ab19'
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: name
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: name()(string)
  is: Aave V3 USDT Lender
  says: the strategy is Yearn's Aave V3 USDT Lender
  for:
  - notes
- id: const-impl
  source: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  file: https://github.com/yearn/tokenized-strategy/blob/v3.0.3/src/BaseStrategy.sol
  lines:
  - 100
  - 101
  has: 0x254A93feff3BEeF9cA004E913bB5443754e8aB19;
  says: the share logic's address is a constant in the strategy's code
  for:
  - upgradeable
- id: fallback
  source: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  file: https://github.com/yearn/tokenized-strategy/blob/v3.0.3/src/BaseStrategy.sol
  lines:
  - 485
  - 499
  has: delegatecall(
  says: the fallback delegate-calls that constant logic for every other function
  for:
  - upgradeable
  - what
- id: no-upgrade
  selector: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: upgradeTo(address)
  absent: true
  says: the strategy has no upgrade function
  for:
  - upgradeable
- id: permit-recover
  source: '0x254a93feff3beef9ca004e913bb5443754e8ab19'
  file: TokenizedStrategy.sol
  line: 3311
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x254a93feff3beef9ca004e913bb5443754e8ab19'
  file: TokenizedStrategy.sol
  lines:
  - 3335
  - 3338
  has: recoveredAddress != address(0) && recoveredAddress == owner,
  says: the recovered address must be non-zero and equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x254a93feff3beef9ca004e913bb5443754e8ab19'
  file: TokenizedStrategy.sol
  lines:
  - 3080
  - 3082
  has: _approve(_strategyStorage(), msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: approve works from a plain address at the block
  for:
  - action
  - justification
  - what
- id: shutdown
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: isShutdown()(bool)
  is: 'true'
  says: the strategy is shut down
  for:
  - what
- id: shutdown-earlier
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: isShutdown()(bool)
  at: 25791000
  is: 'true'
  says: it was already shut down at block 25,791,000, before the redemptions
  for:
  - evidence-2
- id: shutdown-once
  source: '0x254a93feff3beef9ca004e913bb5443754e8ab19'
  file: TokenizedStrategy.sol
  line: 2670
  has: _strategyStorage().shutdown = true;
  says: the only write of the shutdown flag sets it to true
  for:
  - what
- id: maxdep-code
  source: '0x254a93feff3beef9ca004e913bb5443754e8ab19'
  file: TokenizedStrategy.sol
  line: 2207
  has: if (S.shutdown || receiver == address(this)) return 0;
  says: no deposit is allowed once the strategy is shut down
  for:
  - what
- id: maxdep
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  is: '0'
  says: nobody can deposit at the block
  for:
  - what
- id: redeem-eoa
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: maxRedeem(address)(uint256)
  args:
  - '0x2ddcd5e499c5b1ca1cdc8d0503caf78f257fa813'
  is: '12'
  says: the plain holder can still redeem all 12 of its share units
  for:
  - what
- id: supply
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: totalSupply()(uint256)
  is: '1684'
  says: 1,684 share units exist
  for:
  - what
  - whose
- id: assets
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: totalAssets()(uint256)
  is: '1454275026'
  says: the shares are backed by 1,454.28 USDT of assets
  for:
  - notes
- id: ausdt
  call: '0x23878914efe38d27c4d67ab83ed1b93a74d4086a'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  is: '1484946110'
  says: the strategy holds 1,484.95 aUSDT
  for:
  - notes
- id: vault-shares
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: balanceOf(address)(uint256)
  args:
  - '0x76cf74eba6413fd290f5599a2ec412882119af32'
  is: '1662'
  says: a Yearn V3 vault holds 1,662 share units
  for:
  - what
  - whose
- id: safe-shares
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d57bb1ad5eab2caacb50e8527eb0ee504f49e48'
  is: '10'
  says: a Safe holds 10 share units
  for:
  - what
  - whose
- id: eoa-shares
  call: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2ddcd5e499c5b1ca1cdc8d0503caf78f257fa813'
  is: '12'
  says: a plain account holds 12 share units; the three balances sum to the supply
  for:
  - what
  - whose
- id: vault-code
  bytecode: '0x76cf74eba6413fd290f5599a2ec412882119af32'
  has: d8063123bba3b480569244ae66bfe72b6c84b00d
  says: the largest holder is a clone of the Yearn V3 vault code
  for:
  - what
  - whose
- id: safe-code
  bytecode: '0x2d57bb1ad5eab2caacb50e8527eb0ee504f49e48'
  has: a619486e
  says: the second holder is a Safe proxy (masterCopy selector)
  for:
  - what
  - whose
- id: eoa-code
  code: '0x2ddcd5e499c5b1ca1cdc8d0503caf78f257fa813'
  is: empty
  says: the third holder is a plain account without code
  for:
  - what
  - whose
- id: tx-redeem
  tx: '0x2757c5f2e2c862b89e12a085c618716ee28f1e3c3fa4362fcffe6c3c3b989375'
  to: '0x76cf74eba6413fd290f5599a2ec412882119af32'
  ok: true
  says: a withdrawal from the vault succeeded on 2026-10-27
  for:
  - evidence-2
- id: log-redeem
  logs: '0xe5baf8b6be442811211e9339d9fbc1b8fb7d66df'
  topic: '0xfbde797d201c681b91056529119e0b02407c7bb96a4a2c75c01fc9667232c8db'
  from: 26286908
  to: 26286908
  count: 1
  says: that transaction redeemed shares of this strategy (Withdraw event in block 26,286,908)
  for:
  - evidence-2
- id: team
  source: '0x254a93feff3beef9ca004e913bb5443754e8ab19'
  file: TokenizedStrategy.sol
  line: 1395
  has: '@author yearn.finance'
  says: 'the verified source names the team: @author yearn.finance'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e5baf8b6, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (Yearn Aave V3 USDT Lender, shut down for good but still redeemed in the
    window): TokenizedStrategy permit ECDSA only (no ERC-1271) beside approve; shares held by a Yearn vault (its
    depositors''), a Safe and one plain account (users). INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team yearn-finance rests on `team`: TokenizedStrategy.sol lines 1395-1395: * @author yearn.finance"
  claims: "3348e8d87121c2b8db07cb62e622fa5394456b04bdcbd6c8437512b7c1704147"
related: []
---

## What happens

This Yearn strategy is shut down for good, so nobody can deposit; holders still redeem, and grant allowances by ECDSA permit or approve. A holder whose account takes real code loses permit; approve still works. A Yearn vault, a Safe and one plain account hold the shares.

## Evidence

- [permit](https://etherscan.io/address/0x254a93feff3beef9ca004e913bb5443754e8ab19#code) requires the recovered signer to be the owner; approve sets the caller's allowance with no signature.
- [A redemption on 2026-10-27](https://etherscan.io/tx/0x2757c5f2e2c862b89e12a085c618716ee28f1e3c3fa4362fcffe6c3c3b989375) went through after the shutdown.

## Reviewer notes

### Mechanism

The strategy (AaveV3Lender) delegate-calls the constant TokenizedStrategy 0x254a93fe (BaseStrategy lines 100-101, fallback 485-499) for the share functions, in its own storage. permit (TokenizedStrategy lines 3297-3342) recovers the signer with ecrecover (line 3311) and requires it to be non-zero and equal to the owner (lines 3335-3338); approve (lines 3080-3082) sets the caller's allowance with no signature. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for it; an EIP-7702 delegation still recovers. The strategy was shut down before block 25,791,000 (isShutdown true there); shutdownStrategy is the only write of the flag and sets it to true (line 2670), and _maxDeposit returns 0 when shut down (line 2207), so deposits are closed for good. Redemptions stay open: maxRedeem for the plain holder is its 12 share units, and two redemptions went through in October 2026. At the block 1,684 share units exist (6 decimals), backed by 1,454.28 USDT of assets; the strategy holds 1,484.95 aUSDT, which the price table does not price, so the card's value is $0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a holder with code: permit calls only ecrecover (line 3311) and compares the result with the owner (lines 3335-3338); there is no other branch.
- Ruled out: a break with nobody migrating: Solidity's ecrecover forwards no fixed gas amount; permit is the only recovery in TokenizedStrategy, and the strategy's own source (AaveV3Lender, BaseStrategy, swappers) calls no ecrecover.
- Ruled out: a path closed for good: the shutdown closes deposits only; permit, approve, transfer and redeem stay open, and two redemptions went through in the 90 days before the block (blocks 26,140,928 and 26,286,908).
- Ruled out: unused or retired: the strategy received those calls in the window and its shares are held by others (a Yearn vault, a Safe and a plain account), so it is in use although its aUSDT is unpriced.
- Ruled out: holders: rebuilt from the share token's Transfer logs from deployment (block 20,880,924) to block 24,512,924; the current balances of every address in them sum to totalSupply (1,662 + 12 + 10 = 1,684), so no other holder exists at the block.
- Ruled out: the family's other copies: Aave V3 USDC Lender 0x7d7f72d3 was removed in this review (its only holder is a vault); this card is this strategy alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
