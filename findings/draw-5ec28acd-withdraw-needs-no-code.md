---
id: draw-5ec28acd-withdraw-needs-no-code
format: 2
title: "Players who move their account to code can never withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withDraw refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  name: "Draw"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 272
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw what the game keeps for them before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 191
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 192
  has: "require(_codeLength == 0, \"sorry humans only\");"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  lines:
  - 468
  - 470
  has: "isHuman"
  says: "withDraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: withdraw-pays-487
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 487
  has: "msg.sender.transfer(vault);"
  says: "withDraw pays the caller"
  for:
  - evidence-1
  - notes
- id: caller-with-code
  call: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  data: "0x0fdb1c10"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "sorry humans only"
  says: "withDraw called from an address with code reverts at the code-size check"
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
- id: own-id
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 531
  has: "uint256 _pID = pIDxAddr_[msg.sender];"
  says: "withDraw finds the caller's id from its own address"
  for:
  - what
  - notes
- id: pid-new
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 533
  has: "if (_pID == 0) {"
  says: "determinePID gives an address an id only when it has none"
  for:
  - notes
- id: pid-addr
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 537
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: vault-read
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 485
  has: "uint256 vault = plyr_[_pID].vault;"
  says: "withDraw pays the vault of the caller's id"
  for:
  - what
  - notes
- id: charge-fund
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 301
  has: "fund_ = fund_.add(_eth);"
  says: "ETH paid in goes to the prize fund"
  for:
  - notes
- id: draw-admin
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 363
  has: "msg.sender == 0xf8636155ab3bda8035b02fc92b334f3758b5e1f3"
  says: "only the admins may run the draw"
  for:
  - notes
- id: draw-credits
  source: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  file: "Draw.sol"
  line: 402
  has: "plyr_[winners_[0]].vault = plyr_[winners_[0]].vault.add(_winnerValue);"
  says: "the draw moves the fund into winners' vaults"
  for:
  - whose
  - notes
- id: fund-empty
  call: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  fn: "fund_()(uint256)"
  is: 0
  says: "the prize fund is empty"
  for:
  - notes
- id: player-1-vault
  call: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  fn: "plyr_(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256,uint256,uint256,uint256)"
  args:
  - 14
  is:
  - "0x5f2b5a5454e04ad2394b2add2f176f7ccc22cce9"
  - 70000000000000000
  - 70000000000000000
  - 0
  - 1535987239
  - 1
  - 0
  - 0
  - true
  - 14
  - 0
  - 0
  - 0
  says: "player 14 has 0.07 ETH in its vault"
  for:
  - evidence-2
  - notes
- id: player-1-id
  call: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x5f2b5a5454e04ad2394b2add2f176f7ccc22cce9"
  is: 14
  says: "the address is player 14"
  for:
  - evidence-2
- id: player-1-code
  code: "0x5f2b5a5454e04ad2394b2add2f176f7ccc22cce9"
  is: "empty"
  says: "player 14's account has no code today"
  for:
  - evidence-2
- id: player-1-nonce
  nonce: "0x5f2b5a5454e04ad2394b2add2f176f7ccc22cce9"
  is: 1949
  says: "player 14's key has sent transactions"
  for:
  - notes
- id: caller-without-code
  call: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  data: "0x0fdb1c10"
  from: "0x5f2b5a5454e04ad2394b2add2f176f7ccc22cce9"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "withDraw called from player 14's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-2-vault
  call: "0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22"
  fn: "plyr_(uint256)(address,uint256,uint256,uint256,uint256,uint256,uint256,uint256,bool,uint256,uint256,uint256,uint256)"
  args:
  - 71
  is:
  - "0xf0eaf4d2d90f833d75be22a5f446f3598daa1f34"
  - 70000000000000000
  - 70000000000000000
  - 0
  - 1536294769
  - 1
  - 0
  - 0
  - true
  - 71
  - 0
  - 0
  - 0
  says: "player 71 has 0.07 ETH in its vault"
  for:
  - notes
- id: player-2-code
  code: "0xf0eaf4d2d90f833d75be22a5f446f3598daa1f34"
  is: "empty"
  says: "player 71's account has no code today"
  for:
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (Draw.sol 191-192) gates withDraw (468-470), the only send of ETH in the code (487), which pays the vault of the caller's own id (531, 485); ids keep their address (533, 537); node calls agree"
  claims: "baed91bf9a2dd5b29919ec98bd091d882365d782ef5c2671938c706f9f4c5d5b"
related: []
---

## What happens

Draw keeps each player's winnings from its daily draw in a vault and pays them only in withDraw, which refuses a caller that has code. A player whose account moves to code can no longer take out what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x5ec28acd52fcdb9be4370d13d8fe3879cc9f5c22#code) puts withDraw behind isHuman, which reverts with "sorry humans only" unless the caller has no code.
- Called from a contract, withDraw reverts with "sorry humans only"; [player 14](https://etherscan.io/address/0x5f2b5a5454e04ad2394b2add2f176f7ccc22cce9), holding 0.07 ETH, succeeds.

## Reviewer notes

### Mechanism

isHuman (Draw.sol lines 191-192) reads the code size of the caller and reverts with "sorry humans only" unless it is zero. withDraw (lines 468-470) carries it, finds the caller's id from its own address (line 531) and pays that id's vault to msg.sender (lines 485 and 487), the only send of ETH in the code. An id is created only for an address that has none, with that address (lines 533 and 537). ETH paid in goes to the prize fund (line 301); only the admins may run the draw (line 363), which moves the fund into winners' vaults (line 402). The fund is empty, so nothing the game holds goes to the operator. An account that adopts code under EIP-8298 keeps it for good, so its vault stays here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withDraw called from WETH reverts with "sorry humans only"; from player 14 (0x5f2b5a5454e04ad2394b2add2f176f7ccc22cce9), which has no code and has sent 1,949 transactions, it succeeds. Its vault: 0.07 ETH. Player 71 (0xf0eaf4d2d90f833d75be22a5f446f3598daa1f34), with no code, holds another 0.07 ETH; no other of the 102 players holds anything.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514); verified on Sourcify but not among #3427's entries or leads.
- 2026-12-19: #3557: the question on other payouts answered from the source (withDraw is the only send of ETH); confirmed.
