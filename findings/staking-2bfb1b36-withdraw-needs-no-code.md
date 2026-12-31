---
id: staking-2bfb1b36-withdraw-needs-no-code
format: 2
title: Stakers whose account has code cannot call for their MANYU back
status: confirmed
severity: INFORMATIONAL
justification: The only call that returns a stake refuses an account with code; the pool is empty, so nothing gets locked today.
category: migration-notice
pattern: PQ-26
study: null
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  name: Staking
  project: null
  label: null
  code: verified
  code_url: https://etherscan.io/address/0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122#code
  proxy_of: null
  copies: 2
  family: '0xf6cc6d22f23dd45b5ea55cdbd93c1bebb400095a6aae3b5314e360c0a89881d9'
  upgradeable: 'no'
  admin: '0x6d3e375a349826814b5d2fe4453305e5b8c375d4'
value:
  usd: 0
  whose: null
  basis: held
activity:
  txs_90d: null
  last: null
impact: liveness
action: If the pool is ever filled again, clear the delegation or withdraw before the account moves to code.
evidence_level: onchain
checks:
- id: gate
  source: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  file: Staking.sol
  line: 516
  has: require(!_isContract(msg.sender), "contract not allowed");
  says: the check refuses a caller that has code
  for:
  - what
  - evidence-1
  - justification
  - action
- id: size
  source: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  file: Staking.sol
  line: 524
  has: size := extcodesize(addr)
  says: isContract reads the account's code
  for:
  - what
  - evidence-1
- id: exit-withdraw
  source: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  file: Staking.sol
  lines:
  - 646
  - 648
  has: notContract
  says: withdraw carries that check
  for:
  - what
  - evidence-1
- id: exit-emergencywithdraw
  source: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  file: Staking.sol
  lines:
  - 670
  - 672
  has: notContract
  says: emergencyWithdraw carries that check
  for:
  - what
  - evidence-1
- id: pay
  source: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  file: Staking.sol
  line: 657
  has: stakingToken.safeTransfer(msg.sender, amount);
  says: the stake is paid to the caller
  for:
  - what
  - notes
- id: token
  call: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  fn: stakingToken()(address)
  is: '0x95af4af910c28e8ece4512bfe46f1f33687424ce'
  says: the token users stake is MANYU
  for:
  - what
  - notes
- id: empty
  call: '0x95af4af910c28e8ece4512bfe46f1f33687424ce'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  is: 0
  says: the pool holds no MANYU
  for:
  - what
  - evidence-2
  - justification
  - action
  - notes
- id: owed
  call: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  fn: totalSupply()(uint256)
  is: 936637156353000000000
  says: the pool still records stakes of 936,637,156,353 MANYU
  for:
  - what
  - evidence-2
  - notes
- id: plain-today
  call: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000153239a01e30f03600'
  from: '0xc95b13a637941826ca27cd1e8c5cedd38ad0268d'
  reverts_with: 'ERC20: transfer amount exceeds balance'
  says: 'the largest staker, an account without code, cannot withdraw either: the pool has nothing to pay'
  for:
  - what
  - evidence-2
  - justification
- id: plain-funded
  call: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  data: '0x2e1a7d4d0000000000000000000000000000000000000000000000153239a01e30f03600'
  from: '0xc95b13a637941826ca27cd1e8c5cedd38ad0268d'
  override:
    '0x95af4af910c28e8ece4512bfe46f1f33687424ce':
      stateDiff:
        '0xf57c1f0db5186a8d00caf20fc102c9737ee4cbab1f685c5aa589bdcd00cf6345': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  is: 0x
  says: with 1,000,000,000,000 MANYU put in the pool by an override, that account can withdraw
  for:
  - what
  - justification
  - action
  - notes
- id: coded-stake
  call: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd5e21df77d5593a15ee0f552114946ce91789954'
  is: 55000000000000000000
  says: 0xd5e21df7 has 55,000,000,000 MANYU recorded
  for:
  - notes
- id: coded
  code: '0xd5e21df77d5593a15ee0f552114946ce91789954'
  is: delegation
  says: that account has code, an EIP-7702 delegation
  for:
  - what
  - notes
- id: coded-funded
  call: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000002fb474098f67c0000'
  from: '0xd5e21df77d5593a15ee0f552114946ce91789954'
  override:
    '0x95af4af910c28e8ece4512bfe46f1f33687424ce':
      stateDiff:
        '0xf57c1f0db5186a8d00caf20fc102c9737ee4cbab1f685c5aa589bdcd00cf6345': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
  reverts_with: contract not allowed
  says: it is refused for its code, even with the pool filled
  for:
  - what
  - justification
  - action
  - notes
- id: cleared-funded
  call: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  data: '0x2e1a7d4d000000000000000000000000000000000000000000000002fb474098f67c0000'
  from: '0xd5e21df77d5593a15ee0f552114946ce91789954'
  override:
    '0x95af4af910c28e8ece4512bfe46f1f33687424ce':
      stateDiff:
        '0xf57c1f0db5186a8d00caf20fc102c9737ee4cbab1f685c5aa589bdcd00cf6345': '0x00000000000000000000000000000000000000000000003635c9adc5dea00000'
    '0xd5e21df77d5593a15ee0f552114946ce91789954':
      code: 0x
  is: 0x
  says: without its delegation the same call goes through
  for:
  - action
  - notes
- id: taken
  tx: '0x9876add7365f37981811a3b8141660e4eb40b9ea96ecfe0b084bded904059bf5'
  to: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  ok: true
  says: the transaction in which the last MANYU left the pool
  for:
  - notes
- id: taken-log
  logs: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  topic: '0x8c1256b8896378cd5044f80c202f9772b9d77dc85c8a6eb51967210b09bfaa28'
  from: 25190817
  to: 25190817
  count: 1
  says: it is the owner's removeTokens call, at block 25,190,817
  for:
  - notes
- id: owner-takes
  source: '0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122'
  file: Staking.sol
  lines:
  - 737
  - 743
  has: IERC20(tokenAddress).safeTransfer(msg.sender, tokenAmount);
  says: removeTokens pays any amount to the owner once the reward period is over
  for:
  - notes
sources:
- who: parithosh:01a25a43-beea, Claude
  date: 2026-12-30
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Card text is the earlier one, only the status changed; all 17 checks re-ran ok. The pool holds 0 MANYU and withdraw refuses an account with code (override runs), so `liveness` holds."
  claims: "5202f5fbfa112deb6406fd2da44e6601e1d0011bdce42103d4ae1c7dc5545602"
related:
- staking-4f9edd43-withdraw-needs-no-code
---

## What happens

This MANYU staking pool gives a stake back only to the staker itself, and that call refuses an account that has code. Today the pool holds no MANYU, so no staker can withdraw, with or without code. If it's filled again, a staker whose account has code still gets nothing.

## Evidence

- [withdraw and emergencyWithdraw](https://etherscan.io/address/0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122#code) refuse a caller that has code. No other function returns a stake to its owner.
- [The pool](https://etherscan.io/address/0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122) still records 936,637,156,353 MANYU of stakes and holds none; its largest staker, an account without code, can't withdraw.

## Reviewer notes

### Mechanism

withdraw and emergencyWithdraw carry a check that reads the caller's code size, and pay only the caller. The same code as the pool at 0x4f9edd43, whose card (related) has a staker that is refused while the money is there. The owner took the last 957,669,739,475 MANYU out with removeTokens at block 25,190,817, after the reward period; the code allows it. Nothing obliges the owner to put it back.

### Checks

- eth_getCode at block 26,660,000: 6,531 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,660,000: 0x6d3e375a349826814b5d2fe4453305e5b8c375d4
- Etherscan for 0x2bfb1b36a3b82b4548dbdac851a141fa7f0b6122: verified, name Staking
- value at block 26,660,000: 0.00 ETH + 0 priced tokens = $0
- 17 of the 121 accounts named in the pool's events still have a stake recorded at the block, and four of them have code, all EIP-7702 delegations. Each was read one by one.
- The runs with a filled pool set its MANYU balance with an override; both contracts run their real code.
- Impact liveness: with an empty pool, moving an account to code locks nothing that could be withdrawn today.

### History

- 2026-12-30: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-30: written by hand (#6234), because tools/copies.py can't ask the parent's withdraw run of an empty pool.
