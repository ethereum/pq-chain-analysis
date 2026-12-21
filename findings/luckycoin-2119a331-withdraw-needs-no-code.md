---
id: luckycoin-2119a331-withdraw-needs-no-code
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
  address: "0x2119a3314c1d40704d816392a9e44da463688992"
  name: "LuckyCoin"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x2119a3314c1d40704d816392a9e44da463688992#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 308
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
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (LuckyCoin.sol:144-151) gates withdraw (341), the only payout (withdrawEarnings private, other sends pay community/prize); player 14's call succeeds, reverts once given code"
  claims: "db86de342d000bd84cb163042a57abf446627b6a5725e4304151cda04dc23d4b"
related: []
checks:
- id: "name"
  source: "0x2119a3314c1d40704d816392a9e44da463688992"
  file: "LuckyCoin.sol"
  line: 49
  has: "contract LuckyCoin is Coinevents"
  says: "the verified source names the contract LuckyCoin"
  for:
  - "name"
  - "notes"
- id: "gate-code-size"
  source: "0x2119a3314c1d40704d816392a9e44da463688992"
  file: "LuckyCoin.sol"
  line: 148
  has: "assembly {_codeLength := extcodesize(_addr)}"
  says: "isHuman reads the code size of the caller"
  for:
  - "what"
  - "evidence-1"
- id: "gate-require"
  source: "0x2119a3314c1d40704d816392a9e44da463688992"
  file: "LuckyCoin.sol"
  line: 149
  has: "require(_codeLength == 0, \"sorry humans only=================\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - "what"
  - "evidence-1"
  - "justification"
- id: "withdraw-gated"
  source: "0x2119a3314c1d40704d816392a9e44da463688992"
  file: "LuckyCoin.sol"
  line: 341
  has: "isHuman()"
  says: "withdraw carries the isHuman check"
  for:
  - "what"
  - "evidence-1"
  - "justification"
  - "action"
- id: "payout-line"
  source: "0x2119a3314c1d40704d816392a9e44da463688992"
  file: "LuckyCoin.sol"
  line: 356
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - "evidence-1"
  - "notes"
- id: "player-info"
  call: "0x2119a3314c1d40704d816392a9e44da463688992"
  fn: "getPlayerInfoByAddress(address)(uint256,bytes32,uint256,uint256,uint256,uint256,uint256,uint256)"
  args:
  - "0x75dca954c22191bedf2c293608aeb54c54b93551"
  is:
  - 14
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - 0
  - 0
  - 47221680146523260
  - 0
  - 0
  - 0
  says: "player 14 has 0.0472 ETH of earnings"
  for:
  - "evidence-2"
  - "notes"
- id: "caller-without-code"
  call: "0x2119a3314c1d40704d816392a9e44da463688992"
  data: "0x3ccfd60b"
  from: "0x75dca954c22191bedf2c293608aeb54c54b93551"
  is: "0x"
  says: "withdraw called from player 14, which has no code, succeeds"
  for:
  - "what"
  - "evidence-2"
  - "justification"
- id: "player-code"
  code: "0x75dca954c22191bedf2c293608aeb54c54b93551"
  is: "empty"
  says: "player 14 has no code today"
  for:
  - "evidence-2"
- id: "player-nonce"
  nonce: "0x75dca954c22191bedf2c293608aeb54c54b93551"
  is: 200
  says: "player 14's key has sent transactions"
  for:
  - "notes"
- id: "caller-with-code"
  call: "0x2119a3314c1d40704d816392a9e44da463688992"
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
  call: "0x2119a3314c1d40704d816392a9e44da463688992"
  data: "0x3ccfd60b"
  from: "0x75dca954c22191bedf2c293608aeb54c54b93551"
  override:
    "0x75dca954c22191bedf2c293608aeb54c54b93551":
      code: "0x00"
  reverts_with: "sorry humans only================="
  says: "the same call reverts at the code-size check once the player's account has code"
  for:
  - "what"
  - "evidence-2"
  - "justification"
  - "action"
- id: "gate-origin"
  source: "0x2119a3314c1d40704d816392a9e44da463688992"
  file: "LuckyCoin.sol"
  line: 147
  has: "require(tx.origin == msg.sender, \"sorry humans only origin\");"
  says: "isHuman also requires the caller to be the transaction origin"
  for:
  - "notes"
- id: "withdraw-earnings-private"
  source: "0x2119a3314c1d40704d816392a9e44da463688992"
  file: "LuckyCoin.sol"
  lines: [391, 392]
  has: "private"
  says: "withdrawEarnings is private, so only withdraw reaches a player's vaults"
  for:
  - "what"
  - "evidence-1"
  - "justification"
- id: "other-send-community"
  source: "0x2119a3314c1d40704d816392a9e44da463688992"
  file: "LuckyCoin.sol"
  lines: [538, 541]
  has: "community_addr.transfer(_com);"
  says: "the fee sends pay community_addr"
  for:
  - "notes"
- id: "other-send-prize"
  source: "0x2119a3314c1d40704d816392a9e44da463688992"
  file: "LuckyCoin.sol"
  lines: [572, 581]
  has: "prize_addr.transfer(prize_callback);"
  says: "the round-end sends pay prize_addr"
  for:
  - "notes"
- id: "contract-balance"
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args:
  - "0x2119a3314c1d40704d816392a9e44da463688992"
  is: 196816897228372017
  says: "the contract holds 0.1968 ETH"
  for:
  - "notes"
---


## What happens

LuckyCoin is a FOMO3D-style game that keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw.

## Evidence

- The [verified source](https://etherscan.io/address/0x2119a3314c1d40704d816392a9e44da463688992#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only================="; [player 14](https://etherscan.io/address/0x75dca954c22191bedf2c293608aeb54c54b93551) succeeds with 0.0472 ETH of earnings; the same call reverts once that account has code.

## Reviewer notes

### Mechanism

isHuman (LuckyCoin.sol lines 144-151) requires tx.origin == msg.sender and reads extcodesize of the caller, reverting with "sorry humans only=================" unless it is zero. withdraw (lines 340-349) carries isHuman and pays the player's own address (line 356). The other ETH sends pay community_addr or prize_addr, not a player's vault. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

At block 26,664,000: withdraw called from WETH reverts with "sorry humans only================="; from player 14 (no code, 200 transactions) it succeeds; with a state override that gives player 14 one byte of code it reverts with the same reason. getPlayerInfoByAddress(player 14) gives 0.0472 ETH of earnings. The contract holds 0.1968 ETH.

### History

- 2026-12-20: read from the scan of caller-code gates on #3692 for #3914; scaffolded by tools/new_finding.py at block 26664000.
- 2026-12-20: checked by parithosh:01a25a43-beea (#3947): source checks of the origin test, private withdrawEarnings and fee sends added; unchecked scan count dropped.
- 2026-12-20: #3960 read at block 26,670,000 (player ids 1-1500): 10 players owed 0.16086608 ETH; 0 refused today (0.00000000 ETH); 0 delegated, 0 contracts.
