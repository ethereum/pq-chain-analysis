---
id: luckycoin-b3b3fa00-withdraw-needs-no-code
format: 2
title: Players who move their account to code cannot withdraw their balance
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it.
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  name: "LuckyCoin"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 2665
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Tell players to withdraw their vaults before they move their accounts to code; the game's code cannot change.
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman gates withdraw (363); other sends pay community_addr and prize_addr; player 7 (1.704 ETH) withdraws without code and reverts with Safe code or a 7702 designator"
  claims: "06c212c7d9412533c579e3df7b25332a83593f47385af18f1ad389fb21db2489"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; the only one owed is the operator's own address; whose users to operator."
  claims: "8be2cea6712f9179a53e5700129fab7ee544c52fc4deb55b095951ade99a9daa"
related: []
checks:
- id: gate
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 148
  has: "extcodesize(_addr)"
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 149
  has: "require(_codeLength == 0, \"sorry humans only=================\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: gate-origin
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 147
  has: "require(tx.origin == msg.sender"
  says: "isHuman also requires the caller to be the transaction origin"
  for:
  - notes
- id: withdraw-gated
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  lines:
  - 347
  - 349
  has: "isHuman()"
  says: "withdraw carries isHuman"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 363
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: withdraw-earnings-private
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  lines:
  - 398
  - 399
  has: "private"
  says: "withdrawEarnings is private, so only withdraw reaches a player's vaults"
  for:
  - notes
- id: other-send-community
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 550
  has: "community_addr.transfer(_com);"
  says: "the other ETH send pays community_addr"
  for:
  - notes
- id: other-send-prize
  source: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  file: "LuckyCoin.sol"
  line: 586
  has: "prize_addr.transfer(prize_callback);"
  says: "the prize send pays prize_addr"
  for:
  - notes
- id: caller-with-code
  call: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only================="
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - what
  - evidence-2
  - justification
- id: weth-code
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - evidence-2
- id: caller-without-code
  call: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  data: "0x3ccfd60b"
  from: "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  is: "0x"
  says: "withdraw called from player 7, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: player-code
  code: "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  is: 514
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-info
  call: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  fn: "getPlayerInfoByAddress(address)(uint256,bytes32,uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  is:
  - 7
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  - 0
  - 0
  - 1704191924393800227
  - 0
  - 1
  says: "player 7 has 1.704192 ETH in its affiliate vault"
  for:
  - evidence-2
  - notes
- id: caller-code-override
  call: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  data: "0x3ccfd60b"
  from: "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  override:
    "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e":
      code: "0x00"
  reverts_with: "sorry humans only================="
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: caller-safe-code
  call: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  data: "0x3ccfd60b"
  from: "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  override:
    "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e":
      code: "0x608060405273ffffffffffffffffffffffffffffffffffffffff600054167fa619486e0000000000000000000000000000000000000000000000000000000060003514156050578060005260206000f35b3660008037600080366000845af43d6000803e60008114156070573d6000fd5b3d6000f3fea265627a7a72315820d8a00dc4fe6bf675a9d7416fc2d00bb3433362aa8186b750f76c4027269667ff64736f6c634300050e0032"
  reverts_with: "sorry humans only================="
  says: "the same call reverts at the gate when the account carries a Safe proxy's code"
  for:
  - evidence-2
  - justification
- id: caller-7702-code
  call: "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  data: "0x3ccfd60b"
  from: "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e"
  override:
    "0x180a14af38384dc15ce96cbcabcfc8f47794ac3e":
      code: "0xef010063c0c19a282a1b52b07dd5a65b58948a07dae32b"
  reverts_with: "sorry humans only================="
  says: "the same call reverts at the gate when the account carries an EIP-7702 designator"
  for:
  - evidence-2
  - justification
- id: contract-balance
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d"
  is: "1704191924393800327"
  says: "the contract holds 1.704192 ETH"
  for:
  - notes
- id: safe-code
  code: "0x690f0581ececcf8389c223170778cd9d029606f2"
  is: "contract"
  says: "the Safe code used in the override is deployed contract code"
  for:
  - evidence-2
- id: community
  source: '0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d'
  file: LuckyCoin.sol
  line: 71
  has: community_addr = 0x180A14aF38384dc15Ce96cbcabCfC8F47794AC3E
  says: the player owed is the community address the source fixes
  for:
  - whose
  - notes
---

## What happens

LuckyCoin keeps each player's winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw, and the game's code cannot change.

## Evidence

- The [verified source](https://etherscan.io/address/0xb3b3fa00a534ab0c7437bc5e9f4f97f1f98b930d#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only================="; [player 7](https://etherscan.io/address/0x180a14af38384dc15ce96cbcabcfc8f47794ac3e), owed 1.704192 ETH, succeeds; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

isHuman reads extcodesize of the caller (LuckyCoin.sol lines 144-151) and reverts with "sorry humans only=================" unless it is zero; it also requires tx.origin == msg.sender (line 147). withdraw (lines 347-349) carries isHuman and calls withdrawEarnings (lines 398-400), which is private, then pays the player's own address with plyr_[_pID].addr.transfer(_eth) (line 363). The other ETH sends pay community_addr (lines 550 and 553) or prize_addr (lines 586 and 595), not a player's vault. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,664,000: withdraw called from WETH reverts with "sorry humans only================="; from player 7 (0x180a14af38384dc15ce96cbcabcfc8f47794ac3e), which has no code and has sent 514 transactions, it succeeds; with a state override that gives the account one byte of code it reverts with the same reason. getPlayerInfoByAddress gives player 7 an affiliate vault of 1.704192 ETH; the contract holds 1.704192 ETH.
- Whose: every player id was read (5 to 19). Only player 7 is owed anything: 1.704192 ETH, the whole balance. It is 0x180a14af, the community and prize address the source fixes, so the money is the operator's.

### History

- 2026-12-19: read from the scan of caller-code gates on #3692; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-19: confirmed by a second reader (#3772); added the exit with a Safe proxy's code and with an EIP-7702 designator at the holder.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 1 players owed 1.70419192 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
- 2026-12-23: #4849: every player read; the only one owed is the operator's own address; `whose` users to operator.
