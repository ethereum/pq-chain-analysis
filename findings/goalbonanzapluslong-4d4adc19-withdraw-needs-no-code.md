---
id: goalbonanzapluslong-4d4adc19-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  name: "GoalbonanzaPlusLong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4d4adc193e8b8c82e26c36cde939aa10991326b9#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1603
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 187
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 188
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  lines:
  - 454
  - 456
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 486
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 514
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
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
  call: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  data: "0x3ccfd60b"
  from: "0xf31468991aad0e736e749e70d8b9e73438356c15"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xf31468991aad0e736e749e70d8b9e73438356c15"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xf31468991aad0e736e749e70d8b9e73438356c15"
  is: 10
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xf31468991aad0e736e749e70d8b9e73438356c15"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 0
  - 13939412252554337
  - 0
  says: "player 3 has 0.0139 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: gate-origin
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 183
  has: "require (_addr == tx.origin);"
  says: "isHuman also requires the caller to be the transaction's sender"
  for:
  - notes
- id: pid-new
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 1098
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 1107
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 1062
  has: "msg.sender == address(GoalbonanzaBook)"
  says: "only GoalbonanzaBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 119
  has: "0x0376a6E256DD4B2419973964fCd5d3CB49B53Aef"
  says: "GoalbonanzaBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x0376a6e256dd4b2419973964fcd5d3cb49b53aef"
  file: "PlayerBook.sol"
  line: 403
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x0376a6e256dd4b2419973964fcd5d3cb49b53aef"
  file: "PlayerBook.sol"
  line: 407
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1184
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 1184
  has: "address(TeamGoalbonanza).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "endRound sends ETH to TeamGoalbonanza"
  for:
  - whose
  - notes
- id: send-1300
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 1300
  has: "address(TeamGoalbonanza).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "distributeExternal sends ETH to TeamGoalbonanza"
  for:
  - notes
- id: decl-teamgoalbonanza
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 118
  has: "GoalbonanzaInterfaceForForwarder constant private TeamGoalbonanza = GoalbonanzaI"
  says: "TeamGoalbonanza is set here"
  for:
  - notes
- id: com-pot
  source: "0x4d4adc193e8b8c82e26c36cde939aa10991326b9"
  file: "GoalbonanzaPlusLong.sol"
  line: 1167
  has: "uint256 _com = (_pot / 10)"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (187-188, plus a tx.origin check at 183) gates withdraw, the only payout to a player (486, 514); other sends go to operator addresses; ids keep their address (1098, 1062); node calls agree"
  claims: "a83775488aa7538ca970df23fe9177e1e7113ba7c16ec318700e1ddb75873e57"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x4d4adc193e8b8c82e26c36cde939aa10991326b9#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0xf31468991aad0e736e749e70d8b9e73438356c15), holding 0.0139 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (GoalbonanzaPlusLong.sol lines 454-456) carries isHuman, which requires the caller to be the transaction's sender (line 183) and reads the code size of the caller, reverting with "sorry humans only" unless it is zero (lines 187-188). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 486 and 514). A player's address comes from GoalbonanzaBook at 0x0376a6e256dd4b2419973964fcd5d3cb49b53aef, a constant of the code (line 119). The game writes it itself only for a caller new to the game (lines 1098 and 1107); otherwise only GoalbonanzaBook may set it (line 1062). GoalbonanzaBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 403 and 407), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1184 and 1300), pay TeamGoalbonanza only (TeamGoalbonanza is set at line 118). When a round ends, a share of the pot goes to the operator (lines 1167 and 1184), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 3 (0xf31468991aad0e736e749e70d8b9e73438356c15), which has no code and has sent 10 transactions, it succeeds. Its vaults: 0.0139 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
