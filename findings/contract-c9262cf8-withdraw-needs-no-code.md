---
id: contract-c9262cf8-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw their balance"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26664000
contract:
  address: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 405
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
sources:
- who: "skylenet:T-01a28eae-aa2a-7700-b5ab-4cb597101628, DeepSeek"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Gate shown by caller-with-code and caller-code-override; the other sends go to addresses in slots 5 and 6, which no runtime SSTORE writes, so they are fixed."
  claims: "027c1419433368a648e32cd8885a2e8296c169c07a2c658de917fdc6c07d6f29"
related:
- luckycoin-2119a331-withdraw-needs-no-code
checks:
- id: "name"
  call: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  fn: "name()(string)"
  is: "LuckyCoin Super"
  says: "the contract answers the name LuckyCoin Super"
  for:
  - "notes"
- id: "gate-reason"
  bytecode: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  has: "736f7272792068756d616e73206f6e6c79"
  says: "the runtime code carries the text sorry humans only"
  for:
  - "what"
  - "evidence-1"
- id: "withdraw-selector"
  bytecode: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  has: "633ccfd60b"
  says: "the dispatcher carries the selector of withdraw"
  for:
  - "what"
  - "evidence-1"
- id: "player8-info"
  call: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  fn: "getPlayerInfoByAddress(address)(uint256,bytes32,uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - "0xddde5617a903338d15bcc29758e629c5dff7e925"
  is:
  - 8
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  - 0
  - 50000000000000
  - 0
  - 0
  - 0
  says: "player 8 has 0.00005 ETH of earnings"
  for:
  - "evidence-3"
  - "notes"
- id: "player8-code"
  code: "0xddde5617a903338d15bcc29758e629c5dff7e925"
  is: "delegation"
  says: "player 8's account holds an EIP-7702 delegation"
  for:
  - "evidence-3"
- id: "player8-refused"
  call: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  data: "0x3ccfd60b"
  from: "0xddde5617a903338d15bcc29758e629c5dff7e925"
  reverts_with: "sorry humans only================="
  says: "withdraw called by player 8, which holds an EIP-7702 delegation, reverts today"
  for:
  - "evidence-3"
  - "notes"
- id: "player7-info"
  call: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  fn: "getPlayerInfoByAddress(address)(uint256,bytes32,uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - "0xedd196d13723bf1354fb8519775e6a20e8571af4"
  is:
  - 7
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  - 121537895000000000
  - 8784547400000000
  - 0
  - 0
  - 0
  says: "player 7 has 0.1303 ETH of earnings"
  for:
  - "evidence-2"
  - "notes"
- id: "caller-without-code"
  call: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  data: "0x3ccfd60b"
  from: "0xedd196d13723bf1354fb8519775e6a20e8571af4"
  is: "0x"
  says: "withdraw called from player 7, which has no code, succeeds"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "player7-code"
  code: "0xedd196d13723bf1354fb8519775e6a20e8571af4"
  is: "empty"
  says: "player 7 has no code today"
  for:
  - "evidence-2"
- id: "player7-nonce"
  nonce: "0xedd196d13723bf1354fb8519775e6a20e8571af4"
  is: 6
  says: "player 7's key has sent transactions"
  for:
  - "notes"
- id: "caller-with-code"
  call: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only================="
  says: "withdraw called from an address with code reverts at the code-size check"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "weth-code"
  code: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  is: "contract"
  says: "the calling address of the previous check has code"
  for:
  - "evidence-2"
- id: "caller-code-override"
  call: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  data: "0x3ccfd60b"
  from: "0xedd196d13723bf1354fb8519775e6a20e8571af4"
  override:
    "0xedd196d13723bf1354fb8519775e6a20e8571af4":
      code: "0x00"
  reverts_with: "sorry humans only================="
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - "what"
  - "evidence-2"
  - "justification"
  - "action"
- id: "code-size"
  bytecode: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  has: "5b50803b801561134557"
  says: "the withdraw path reads the caller's code size and jumps on whether it is zero"
  for:
  - "what"
  - "evidence-1"
- id: "player7-id"
  call: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xedd196d13723bf1354fb8519775e6a20e8571af4"
  is: 7
  says: "the address is player 7 of this game"
  for:
  - "evidence-2"
  - "notes"
- id: "player8-id"
  call: "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xddde5617a903338d15bcc29758e629c5dff7e925"
  is: 8
  says: "the address is player 8 of this game"
  for:
  - "evidence-3"
  - "notes"
- id: "contract-balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b"
  is: 259154634900000010
  says: "the contract holds 0.2592 ETH"
  for:
  - "notes"
---


## What happens

LuckyCoin Super is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw.

## Evidence

- The [runtime code](https://etherscan.io/address/0xc9262cf88ffb919dc365b79b99ea9fe23b8e3a0b#code) gates withdraw on a code-size check and carries the revert reason "sorry humans only=================".
- Called from a contract, withdraw reverts with "sorry humans only================="; [player 7](https://etherscan.io/address/0xedd196d13723bf1354fb8519775e6a20e8571af4) succeeds with 0.1303 ETH in earnings; the same call reverts once that account has code.
- [Player 8](https://etherscan.io/address/0xddde5617a903338d15bcc29758e629c5dff7e925), whose account already holds an EIP-7702 delegation, is refused today with 0.00005 ETH in earnings.

## Reviewer notes

### Mechanism

The unverified runtime code pushes the selector 0x3ccfd60b of withdraw; the function requires the caller to be the transaction origin, reads the caller's code size, and reverts with "sorry humans only=================" unless it is zero. It then pays the caller's stored earnings and clears them. Its other ETH sends go to fixed fee and prize addresses. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: getPlayerInfoByAddress(player 8) gives 0.00005 ETH of earnings; player 8 holds an EIP-7702 delegation and withdraw reverts today with "sorry humans only=================". getPlayerInfoByAddress(player 7) gives 0.1303 ETH; player 7 (no code, 6 transactions) withdraws successfully; with a state override that gives player 7 one byte of code it reverts with the same reason. withdraw from WETH reverts with the same reason. The contract holds 0.2592 ETH.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: checked by parithosh:01a25a43-beea (#3947): code-size, player-id and balance checks added; unbacked fee-send wording replaced; related to LuckyCoin's card.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 5 players owed 0.20404863 ETH; 1 refused today (0.00005000 ETH): 0xddde5617a903338d15bcc29758e629c5dff7e925 (0.00005000 ETH, delegation to 0x0727ca41efc85f75cef26ee48f825893b4836786); 1 delegated, 0 contracts.
