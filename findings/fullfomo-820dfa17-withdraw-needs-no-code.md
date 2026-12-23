---
id: fullfomo-820dfa17-withdraw-needs-no-code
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
  address: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  name: "FullFOMO"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x820dfa17d30f938dc2c172b716630a06ec759d99#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 10422
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell players to withdraw their vaults before they move their accounts to code."
evidence_level: onchain
checks:
- id: gate
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 207
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 208
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  lines:
  - 494
  - 496
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 526
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 555
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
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
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  data: "0x3ccfd60b"
  from: "0xf54910b52f6bd1c872232811b0437dab4da3f708"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xf54910b52f6bd1c872232811b0437dab4da3f708"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xf54910b52f6bd1c872232811b0437dab4da3f708"
  is: 39
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xf54910b52f6bd1c872232811b0437dab4da3f708"
  is: 181
  says: "the address is player 181 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 181
  is:
  - 0
  - 629080584758277584
  - 0
  says: "player 181 has 0.6291 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  data: "0x3ccfd60b"
  from: "0xe2122273ba002ce54550f766c26ea0ab1c382909"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 96, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xe2122273ba002ce54550f766c26ea0ab1c382909"
  is: "delegation"
  says: "player 96's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xe2122273ba002ce54550f766c26ea0ab1c382909"
  is: 96
  says: "the delegated address is player 96"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 96
  is:
  - 0
  - 14097852300748058
  - 0
  says: "player 96 has 0.0141 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 1157
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 1166
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 1121
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 124
  has: "0xA25cc587173EBc4444e5fcd33b8469B451A610F6"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0xa25cc587173ebc4444e5fcd33b8469b451a610f6"
  file: "PlayerBook.sol"
  line: 415
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xa25cc587173ebc4444e5fcd33b8469b451a610f6"
  file: "PlayerBook.sol"
  line: 419
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1260
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 1260
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1262
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 1262
  has: "admin.transfer(_p3d.sub(_p3d / 2));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1367
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 1367
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1399
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 1399
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 126
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0x820dfa17d30f938dc2c172b716630a06ec759d99"
  file: "FullFOMO.sol"
  line: 1241
  has: "uint256 _com = (_pot / 50)"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - whose
  - notes
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b610159606051116100b1577f630664340000000000000000000000000000000000000000000000000000000061010052606051610104526000610200526000610220526000610240526060610200602461010073820dfa17d30f938dc2c172b716630a06ec759d995afa156100ab5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x00000000000000000000000000000000000000000000000000000000000000f0000000000000000000000000000000000000000000000000630bd3870667b25d'
  says: 'a loop over all 345 players: 240 are owed 7.1370 ETH together'
  for:
  - whose
  - notes
- id: open-pot
  call: '0x820dfa17d30f938dc2c172b716630a06ec759d99'
  data: '0x747dff42'
  is: '0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000015000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000698e84bb00000000000000000000000000000000000000000000000000000000698e766f00000000000000000000000000000000000000000000000000000f3476e0337a0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003a368c515572c78b0'
  says: the sixth value, the open pot, is 0.000017 ETH
  for:
  - whose
  - notes
sources:
- who: "x"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28ba2-dd29-723f-a447-b3b4918ae819, Anthropic Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FullFOMO.sol 207-208) gates withdraw (494), the only payout to a player (526, 555); other sends go to operator addresses; ids keep their address (1157, 1121); node calls agree"
  claims: "75e55e4dc4c9298ea45cfaa280820eff0aebc5c0840e757554d3f89cad1386ff"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose mixed to users."
  claims: "734d9808815d55ff1ab89c37a3c077ce869d23337b6a7d7bea4de6adb8f57553"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x820dfa17d30f938dc2c172b716630a06ec759d99#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 181](https://etherscan.io/address/0xf54910b52f6bd1c872232811b0437dab4da3f708), holding 0.6291 ETH, succeeds.
- [Player 96](https://etherscan.io/address/0xe2122273ba002ce54550f766c26ea0ab1c382909), whose account already holds an EIP-7702 delegation, is refused today with 0.0141 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (FullFOMO.sol lines 494-496) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 207-208). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 526 and 555). A player's address comes from the PlayerBook at 0xa25cc587173ebc4444e5fcd33b8469b451a610f6, a constant of the code (line 124). The game writes it itself only for a caller new to the game (lines 1157 and 1166); otherwise only the PlayerBook may set it (line 1121). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 415 and 419), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1260, 1262, 1367 and 1399), pay admin only (admin is set at line 126). When a round ends, a share of the pot goes to the operator (lines 1241 and 1260); the open pot is under 0.0001 ETH, so the money is the players'. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 181 (0xf54910b52f6bd1c872232811b0437dab4da3f708), which has no code and has sent 39 transactions, it succeeds. Its vaults: 0.6291 ETH. Player 96 (0xe2122273ba002ce54550f766c26ea0ab1c382909) holds an EIP-7702 delegation and is refused today with 0.0141 ETH in its vaults.
- Whose: the operator's part is 2% of the open pot (0.00002 ETH) plus its own accounts' vaults (0.0022 ETH): 0.03% of the 7.2042 ETH held, so users. Of 345 players, 240 are owed 7.1370 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
- 2026-12-23: #4849: every player read; `whose` mixed to users.
