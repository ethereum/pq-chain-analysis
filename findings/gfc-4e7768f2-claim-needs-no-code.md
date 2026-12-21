---
id: gfc-4e7768f2-claim-needs-no-code
format: 2
title: Users whose accounts take code lose their GFC rewards and balance
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a user's account takes code; then watch and course refuse it and its balance stays locked.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  name: "GFC"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4e7768f2ce8e45351d42571168d69449d8ca2c95#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin:
value:
  usd: 7571
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell users to run watch and course before their accounts take code.
evidence_level: onchain
checks:
- id: gate-extcodesize
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 137
  has: "assembly {codeLength := extcodesize(addr)}"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 138
  has: "require(codeLength == 0, \"sorry, humans only\");"
  says: "isHuman refuses a caller that has code"
  for:
  - what
  - evidence-1
  - justification
- id: gate-origin
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 139
  has: "require(tx.origin == msg.sender, \"sorry, humans only\");"
  says: "isHuman also requires the caller to be the transaction origin"
  for:
  - notes
- id: watch-gated
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 345
  has: "function watch() external isHuman {"
  says: "watch carries isHuman"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: course-gated
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 296
  has: "function course() external isHuman() {"
  says: "course carries isHuman"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: watch-path
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  lines:
  - 345
  - 346
  has: "rapid(msg.sender);"
  says: "watch runs rapid for the caller"
  for:
  - what
  - evidence-1
  - notes
- id: watch-pay
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 397
  has: "care(awardSend,dayBon,addr);"
  says: "rapid sends the caller's accrued reward through care"
  for:
  - what
  - evidence-1
  - notes
- id: transfer
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 478
  has: "usdT.transfer(userAddress,money);"
  says: "stalks transfers USDT to the reward recipient"
  for:
  - what
  - evidence-1
  - notes
- id: course-payout
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 303
  has: "stalks(msg.sender, resWad);"
  says: "course pays the caller's freeAmount through stalks"
  for:
  - what
  - evidence-1
  - notes
- id: course-freeze
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 383
  has: "user.freeAmount = user.freeAmount.add(user.freezeAmount);"
  says: "after five watch calls the freeze amount becomes freeAmount"
  for:
  - evidence-3
  - notes
- id: admin-watch
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 349
  has: "function merchandise(uint start, uint end) external onlyWhitelistAdmin {"
  says: "a whitelist admin can trigger rapid for users"
  for:
  - notes
- id: admin-watch-rapid
  source: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  file: "GFC.sol"
  line: 352
  has: "rapid(userAddr);"
  says: "merchandise lets an admin pay watch rewards for a user"
  for:
  - notes
- id: dispose
  call: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  fn: "dispose()(bool)"
  is: true
  says: "the game has started, so watch and rapid run"
  for:
  - notes
- id: usdt-balance
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args:
  - "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  is: 7579000000
  says: "the contract holds 7,579 USDT"
  for:
  - notes
- id: user-code
  code: "0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360"
  is: "empty"
  says: "user 28's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360"
  is: 10
  says: "user 28's key has sent transactions"
  for:
  - notes
- id: user-chip
  call: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  fn: "chip(address,uint256)(uint256[17],string,string)"
  args:
  - "0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360"
  - 1
  from: "0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360"
  is:
  - [28, 70000000, 0, 0, 1000000, 1, 5000000, 1591691056, 0, 0, 1, 0, 1591691056, 7770000000, 30000000, 0, 0]
  - "MCJM1F"
  - "H6UGEI"
  says: "user 28 has 70 USDT freeze, 30 USDT frozen, 1 USDT daily bonus and 5 USDT invite bonus"
  for:
  - evidence-3
  - notes
- id: watch-ok
  call: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  data: "0x3489d874"
  from: "0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360"
  is: "0x"
  says: "watch from user 28 succeeds"
  for:
  - evidence-2
  - justification
- id: watch-safe-code
  call: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  data: "0x3489d874"
  from: "0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360"
  override:
    '0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360':
      code: '0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032'
  reverts_with: "sorry, humans only"
  says: "watch reverts when user 28's account carries a Safe's code"
  for:
  - evidence-2
  - justification
  - what
- id: watch-7702-code
  call: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  data: "0x3489d874"
  from: "0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360"
  override:
    '0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360':
      code: '0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b'
  reverts_with: "sorry, humans only"
  says: "watch reverts when user 28's account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
- id: course-none
  call: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  data: "0xdcf63591"
  from: "0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360"
  reverts_with: "user has no freeAmount"
  says: "course reaches its balance check from user 28 without code"
  for:
  - notes
- id: course-safe-code
  call: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  data: "0xdcf63591"
  from: "0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360"
  override:
    '0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360':
      code: '0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032'
  reverts_with: "sorry, humans only"
  says: "course reverts at the code gate when user 28 carries a Safe's code"
  for:
  - notes
- id: course-7702-code
  call: "0x4e7768f2ce8e45351d42571168d69449d8ca2c95"
  data: "0xdcf63591"
  from: "0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360"
  override:
    '0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360':
      code: '0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b'
  reverts_with: "sorry, humans only"
  says: "course reverts at the code gate when user 28 carries an EIP-7702 designator"
  for:
  - notes
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
sources:
- who: "skylenet:T-01a28ee0-cb82-7706-bbcd-69123624e557, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman on watch and course; only course pays freeAmount and no admin calls it; user 28's watch reverts with Safe code or a 7702 designator; no owner USDT sweep"
  claims: "ca5482395fd7981dabe6797a404505eec88ca567d39a2284cf785d46865ed3ae"
related: []
---

## What happens

GFC holds users' USDT rewards and pays them only through watch and course, both guarded by isHuman, which reverts unless the caller has no code. A user whose account takes code cannot collect the daily rewards watch pays or the balance course pays.

## Evidence

- The [verified source](https://etherscan.io/address/0x4e7768f2ce8e45351d42571168d69449d8ca2c95#code) puts isHuman on watch and course; it reverts with "sorry, humans only" when the caller has code.
- Called from user [0xfa3cf343](https://etherscan.io/address/0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360#code), watch succeeds; with a Safe's code or an EIP-7702 designator it reverts "sorry, humans only".
- The same user has [70 USDT](https://etherscan.io/address/0x4e7768f2ce8e45351d42571168d69449d8ca2c95#code) in freezeAmount and 30 USDT frozen; after five watch calls the 70 USDT becomes freeAmount, paid only by course.

## Reviewer notes

### Mechanism

watch (line 345) calls rapid(msg.sender), which calls care (line 397) and stalks (line 476) to transfer USDT to the caller (line 478). course (line 296) pays the caller's freeAmount through stalks(msg.sender, resWad) (line 303). Both carry isHuman, which reads extcodesize(msg.sender) (line 137) and reverts with "sorry humans only" unless it is zero (line 138); it also requires tx.origin == msg.sender (line 139). User 28 (0xfa3cf343cb81cd4d17905dd34ac6ab69fa475360) has freezeAmount 70 USDT, frozenAmount 30 USDT, dayBonAmount 1 USDT and dayInvAmount 5 USDT at the block; watch pays 6 USDT today. Five watch calls move freezeAmount to freeAmount (line 383), and course is the only function that pays freeAmount. merchandise (line 349) lets a whitelist admin trigger rapid for a user (line 352), so it can pay the watch rewards, but no admin function calls course.

### Checks

- Header facts: this address alone, at block 26,660,000. The contract holds 7,579 USDT and 0.0001 USDtb.
- At block 26,660,000: dispose() is true; user 28 has no code and has sent 10 transactions. chip(0xfa3c..., 1) from user 28 returns freezeAmount 70,000,000, frozenAmount 30,000,000, dayBonAmount 1,000,000, dayInvAmount 5,000,000 and investTimes 0.
- watch() from user 28 succeeds. With the Safe proxy code from 0x690f0581ececcf8389c223170778cd9d029606f2 or the 0xef0100 designator for 0x63c0c19a282a1b52b07dd5a65b58948a07dae32b placed on user 28, watch() reverts with "sorry, humans only".
- course() from user 28 without code reverts with "user has no freeAmount" after passing isHuman; with either code override it reverts with "sorry, humans only" at the gate.
- The other 65 users have no freezeAmount, freeAmount or daily bonus left; their frozenAmount is not paid by watch or course.

### History

- 2026-12-19: filed from the scan of #3514's non-token matches holding priced tokens (#3714).
- 2026-12-19: confirmed by a second reader (#3772).
