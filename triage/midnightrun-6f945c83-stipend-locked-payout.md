---
id: midnightrun-6f945c83-stipend-locked-payout
format: 2
title: Top stakers lose the midnight prize once their account has code
status: candidate
severity: INFORMATIONAL
justification: The prize is paid only by 2,300-gas transfers a caller without code sends; a coded staker blocks it.
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90"
  name: "MidnightRun"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe4042ae1c40913ba00619392de669bdb3beced50"
value:
  usd: 1246
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Replace the transfers with call in a new deployment; the revert-only staker blocks the midnight prize.
evidence_level: onchain
sources:
- who: "skylenet:T-01a28f1f-7b1c-71f9-b11c-a24a16726d72, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews: []
related: []
checks:
- id: ishuman
  source: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  file: MidnightRun.sol
  line: 110
  has: revert("Inhuman");
  says: isHuman reverts with Inhuman when the caller has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: do-midnight
  source: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  file: MidnightRun.sol
  line: 315
  has: function doMidnightRun() public isHuman {
  says: doMidnightRun is public and requires a caller without code
  for:
  - what
  - evidence-1
  - justification
- id: pay-1
  source: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  file: MidnightRun.sol
  line: 331
  has: stakeIDToDepositIndex[currentPrizeStakeID].user.transfer(
  says: doMidnightRun pays the first staker its share by a 2,300-gas transfer
  for:
  - what
  - evidence-1
  - justification
  - action
- id: pay-5
  source: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  file: MidnightRun.sol
  line: 343
  has: stakeIDToDepositIndex[currentPrizeStakeID - 4].user.transfer(
  says: doMidnightRun pays the fifth staker its share by a 2,300-gas transfer
  for:
  - what
  - justification
- id: deposit-calls
  source: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  file: MidnightRun.sol
  lines:
  - 240
  - 241
  has: doMidnightRun();
  says: a deposit also calls doMidnightRun when the prize time has passed
  for:
  - notes
- id: prize
  call: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  fn: midnightPrize()(uint256)
  is: 795547200000000003
  says: the midnight prize is 0.7955472 ETH
  for:
  - what
  - whose
  - justification
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  is: 795580521000011734
  says: the contract holds 0.795580521 ETH, the prize plus dust
  for:
  - whose
  - what
  - notes
- id: next-prize
  call: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  fn: nextPrizeTime()(uint256)
  is: 1538006400
  says: nextPrizeTime is 2018-09-27, so the time check passes now
  for:
  - notes
- id: stake-id
  call: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  fn: currentPrizeStakeID()(uint256)
  is: 365
  says: the current prize stake is 365
  for:
  - notes
- id: staker-365
  call: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  fn: stakeIDToDepositIndex(uint256)(uint256,address)
  args:
  - 365
  is:
  - 10000000000000000
  - '0x3d1c4ba04d76e5334ed31ebc16a771292f110ea7'
  says: stake 365 is 0.01 ETH of 0x3d1c4ba04d76e5334ed31ebc16a771292f110ea7
  for:
  - whose
  - notes
- id: staker-364
  call: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  fn: stakeIDToDepositIndex(uint256)(uint256,address)
  args:
  - 364
  is:
  - 100000000000000000
  - '0x7f143219f89df4ddc574f012d256ab653e586416'
  says: stake 364 is 0.1 ETH of 0x7f143219f89df4ddc574f012d256ab653e586416
  for:
  - whose
  - notes
- id: staker-363
  call: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  fn: stakeIDToDepositIndex(uint256)(uint256,address)
  args:
  - 363
  is:
  - 100000000000000000
  - '0x123a092b9b84ce848a3daf28d957eab30383fd2d'
  says: stake 363 is 0.1 ETH of 0x123a092b9b84ce848a3daf28d957eab30383fd2d
  for:
  - whose
  - notes
- id: staker-362
  call: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  fn: stakeIDToDepositIndex(uint256)(uint256,address)
  args:
  - 362
  is:
  - 10000000000000000
  - '0x614319d59d17f24a3ef1f815b4d8ced7d9419527'
  says: stake 362 is 0.01 ETH of 0x614319d59d17f24a3ef1f815b4d8ced7d9419527
  for:
  - what
  - evidence-2
  - whose
  - justification
- id: staker-361
  call: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  fn: stakeIDToDepositIndex(uint256)(uint256,address)
  args:
  - 361
  is:
  - 10000000000000000
  - '0xc63ea85cc823c440319013d4b30e19b66466642d'
  says: stake 361 is 0.01 ETH of 0xc63ea85cc823c440319013d4b30e19b66466642d
  for:
  - whose
  - notes
- id: staker-362-code
  code: '0x614319d59d17f24a3ef1f815b4d8ced7d9419527'
  is: contract
  bytes: 53
  says: the staker at stake 362 has 53 bytes of code
  for:
  - what
  - evidence-2
  - justification
- id: staker-362-revert
  bytecode: '0x614319d59d17f24a3ef1f815b4d8ced7d9419527'
  has: '0x600080fd'
  says: its code runs PUSH1 00 DUP1 REVERT on every call
  for:
  - what
  - evidence-2
  - justification
- id: staker-362-call
  call: '0x614319d59d17f24a3ef1f815b4d8ced7d9419527'
  data: '0x00000000'
  reverts: true
  says: a call to the staker reverts, so it cannot take the stipend even warm
  for:
  - what
  - evidence-2
  - justification
- id: staker-364-code
  code: '0x7f143219f89df4ddc574f012d256ab653e586416'
  is: delegation
  says: the staker at stake 364 has an EIP-7702 delegation
  for:
  - notes
- id: run-reverts
  call: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  fn: doMidnightRun()()
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: doMidnightRun called from an account without code reverts at the block
  for:
  - what
  - evidence-3
  - justification
- id: run-cleared
  call: '0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90'
  fn: doMidnightRun()()
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x614319d59d17f24a3ef1f815b4d8ced7d9419527':
      code: '0x'
  is: '0x'
  says: clearing the staker's code makes doMidnightRun succeed
  for:
  - what
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0xe4042ae1c40913ba00619392de669bdb3beced50'
  min: 1
  says: the owner has sent transactions
  for:
  - notes
---

## What happens

The top five stakers' midnight prize is paid only when a caller without code runs doMidnightRun, which sends each staker its share by a 2,300-gas transfer. A staker whose account has code that cannot take the stipend blocks the whole payout; one staker already has revert-only code.

## Evidence

- [doMidnightRun](https://etherscan.io/address/0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90#code) pays the top five stakers by transfer; one staker's revert-only code makes the call revert.
- [The staker's code](https://etherscan.io/address/0x614319d59d17f24a3ef1f815b4d8ced7d9419527#code) runs PUSH1 00 DUP1 REVERT on every call, so it cannot take the 2,300-gas transfer.
- Called from an account without code, [doMidnightRun](https://etherscan.io/address/0x6f945c83f9ddc4ebd9cad21e7c08cc3c82a21c90#code) reverts; clearing that staker's code makes it succeed.

## Reviewer notes

### Mechanism

doMidnightRun (MidnightRun.sol lines 315-346) is public with isHuman (lines 103-113: reverts "Inhuman" when extcodesize(msg.sender) > 0). It requires now > nextPrizeTime (line 316; nextPrizeTime is 1538006400, 2018-09-27) and currentPrizeStakeID > 5 (line 321; it is 365). It sets toPay = midnightPrize (line 322; 795547200000000003 wei), caps it at the contract's balance (lines 325-327), sums the values of the stakes from currentPrizeStakeID down to currentPrizeStakeID - 4 (line 329), and sends each staker's share with stakeIDToDepositIndex[...].user.transfer(...) (lines 331, 334, 337, 340, 343). The five stakers are the users stored at stakes 365 to 361. A transfer reverts when the recipient's code cannot accept 2,300 gas, and the first failing transfer reverts the whole call, so the 0.7955 ETH stays in the contract. deposit (line 207) also calls doMidnightRun when now > nextPrizeTime (lines 240-241), so new deposits revert at the same transfer. collectPayout (line 274) and getRewardForAddress (line 281) are the daily dividend path, not this prize. The owner (0xe4042ae1c40913ba00619392de669bdb3beced50, nonce 155) can add to the prize (addToMidnightPrize, line 192) but no function pays the prize another way; the contract is not upgradeable.

The stakers at the block: 365 0x3d1c4ba04d76e5334ed31ebc16a771292f110ea7 (no code), 364 0x7f143219f89df4ddc574f012d256ab653e586416 (23-byte EIP-7702 delegation), 363 0x123a092b9b84ce848a3daf28d957eab30383fd2d (no code), 362 0x614319d59d17f24a3ef1f815b4d8ced7d9419527 (53-byte code), 361 0xc63ea85cc823c440319013d4b30e19b66466642d (no code). Only stake 362 fails: its code runs PUSH1 0x80 PUSH1 0x40 MSTORE PUSH1 0x00 DUP1 REVERT (0x600080fd) on every call; clearing its code makes doMidnightRun succeed with the 7702 delegation still present.

The caller is someone other than the stakers: doMidnightRun is public and isHuman, so an account without code can send it and a coded account cannot call it. The caller does not lose by the failure beyond gas. The 53-byte code cannot take the stipend even warm (leg 2), and the caller is not a staker (leg 1). The contract is dormant since 2018 but doMidnightRun is callable now and the prize is still held.

### Checks

- Header facts: this address alone, at block 26,663,900.
- Stakes 361 to 365 hold the five stakers; stake 362 is 0x614319d59d17f24a3ef1f815b4d8ced7d9419527, whose 53-byte code always reverts.
- doMidnightRun from an account without code reverts at the block; with the staker's code cleared it succeeds.
- Ruled out: the stakers cannot call doMidnightRun for themselves once their account has code (isHuman).
- Ruled out: collectPayout pays the caller only its daily dividend; getRewardForAddress is onlyOwner and pays only the daily dividend.
- Ruled out: no upgrade and no other payout path pays the stake users.

### History

- 2026-12-19: scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: filed as a candidate under PQ-40.
