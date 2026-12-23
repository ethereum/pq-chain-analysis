---
id: fomodd-1b10beac-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a player moves its account to code; then withdraw, the only payout, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-19
block: 26663900
contract:
  address: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  name: "FomoDD"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 106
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
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 180
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 181
  has: "non smart contract address only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  lines:
  - 447
  - 449
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 478
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 505
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  data: "0x3ccfd60b"
  from: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  reverts_with: "non smart contract address only"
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
  call: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  data: "0x3ccfd60b"
  from: "0x23804ce3d408b71af30557a29c3cc217bb2bd269"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x23804ce3d408b71af30557a29c3cc217bb2bd269"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x23804ce3d408b71af30557a29c3cc217bb2bd269"
  is: 69
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x23804ce3d408b71af30557a29c3cc217bb2bd269"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 147966752880090
  - 7362552400761903
  - 0
  says: "player 1 has 0.007511 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: pid-new
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 1080
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 1089
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 1044
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 114
  has: "0xcB530be74c05a120F1fe6e490E45f1EE14c49157"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: send-1280
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 1280
  has: "if (!address(Bank).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "distributeExternal sends ETH to Bank"
  for:
  - notes
- id: decl-bank
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 113
  has: "0xfa1678C00299fB685794865eA5e20dB155a8C913"
  says: "Bank is a constant of the code"
  for:
  - notes
- id: com-pot
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 1144
  has: "uint256 _com = (_pot / 10);"
  says: "when a round ends, the pot's community share is computed"
  for:
  - whose
  - notes
- id: bank-commented
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 1160
  has: "// if (!address(Bank).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "the round-end Bank payout is commented out"
  for:
  - whose
  - notes
- id: pot-kept
  source: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  file: "FomoDD.sol"
  line: 1183
  has: "round[_rID].pot = _com;"
  says: "the round-end community share is carried into the next pot"
  for:
  - whose
  - notes
- id: book-create
  bytecode: "0xcb530be74c05a120f1fe6e490e45f1ee14c49157"
  has: "600160a060020a038116600090815260076020526040812054151561291e575060068054600190810191829055600160a060020a03831660008181526007602090815260408083208690559482526009905292909220805473ffffffffffffffffffffffffffffffffffffffff1916909217909155"
  says: "in the PlayerBook, an address without an id gets the next id, and that id gets the address"
  for:
  - notes
- id: book-count
  call: "0xcb530be74c05a120f1fe6e490e45f1ee14c49157"
  fn: "pID_()(uint256)"
  is: 3
  says: "the PlayerBook has given out 3 ids"
  for:
  - notes
- id: book-next
  call: "0xcb530be74c05a120f1fe6e490e45f1ee14c49157"
  fn: "getPlayerID(address)(uint256)"
  args:
  - "0x1212121212121212121212121212121212121212"
  from: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  is: 4
  says: "an address new to the PlayerBook would get the next id, 4"
  for:
  - notes
- id: book-own
  call: "0xcb530be74c05a120f1fe6e490e45f1ee14c49157"
  fn: "getPlayerID(address)(uint256)"
  args:
  - "0x23804ce3d408b71af30557a29c3cc217bb2bd269"
  from: "0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90"
  is: 1
  says: "player 1's address keeps id 1"
  for:
  - notes
- id: book-addr
  call: "0xcb530be74c05a120f1fe6e490e45f1ee14c49157"
  fn: "getPlayerAddr(uint256)(address)"
  args:
  - 1
  is: "0x23804ce3d408b71af30557a29c3cc217bb2bd269"
  says: "the PlayerBook lists that address under id 1"
  for:
  - notes
- id: book-all
  call: "0x9999999999999999999999999999999999999999"
  data: "0x00000000"
  override:
    "0x9999999999999999999999999999999999999999":
      code: "0x6001610140525b6100036101405111610145577f4d0d35ff000000000000000000000000000000000000000000000000000000005f52610140516004526020604060245f73cb530be74c05a120f1fe6e490e45f1ee14c491575afa506040516101605261016051156100cc577f10f01eba000000000000000000000000000000000000000000000000000000005f52610160516004526020604060245f73cb530be74c05a120f1fe6e490e45f1ee14c491575afa5060405161014051146100cc5760016101005101610100525b7fde7874f3000000000000000000000000000000000000000000000000000000005f52610140516004526020604060245f731b10beacc1fdc6c7bac5a2c8cc7198b046ed4c905afa50604051156101355760405161016051146101355760016101205101610120525b6001610140510161014052610006565b6040610100f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "a loop over all ids: each address has its own id, and the game has the same address for it"
  for:
  - notes
- id: claims-total
  call: '0x9999999999999999999999999999999999999999'
  data: '0x00000000'
  override:
    '0x9999999999999999999999999999999999999999':
      code: '0x60016060526000608052600060a0525b6003606051116100b0577f6306643400000000000000000000000000000000000000000000000000000000610100526060516101045260006102005260006102205260006102405260606102006024610100731b10beacc1fdc6c7bac5a2c8cc7198b046ed4c905afa156100aa5761020051610220510161024051018060a0510160a05215156080510160805260605160010160605261000f565b60006000fd5b60406080f3'
  is: '0x0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000001b13888276b05e'
  says: 'a loop over all 3 player ids: 2 have vaults, 0.0076 ETH in all'
  for:
  - whose
  - notes
- id: operator-1
  call: '0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90'
  data: '0x630664340000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000869331be75da000000000000000000000000000000000000000000000000001a2833d07cd42f0000000000000000000000000000000000000000000000000000000000000000'
  says: player 1 is 0x23804ce3, whose vaults add up to 0.0075 ETH
  for:
  - whose
  - notes
- id: operator-1-book
  call: '0xcb530be74c05a120f1fe6e490e45f1ee14c49157'
  data: '0x10f01eba00000000000000000000000023804ce3d408b71af30557a29c3cc217bb2bd269'
  at: 6233293
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x23804ce3 is player 1 from the block that created the player book
  for:
  - whose
  - notes
sources:
- who: "CPerezz:01a28342, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28e53-0a04-7530-bbcd-e65a70b5c309, DeepSeek"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The node confirms the code-size gate on withdraw, its full payout, and the round-end share staying in the pot; the PlayerBook has no verified source, so it stays a candidate on its question."
  claims: "37f68d21022fd848b52cddbee2ff35e6dd968fe0c0cca200f0eff38595c5eaa8"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source shows withdraw as the only function that pays a player ETH, it goes to the caller's own id, and isHuman refuses any caller with code. The plain player call succeeds and the coded one reverts at the block. The book's writes, the other sends and the setters are each backed by a check."
  claims: "fdf560fac112b5cd58171d356b492bbdb377e6fad391af36cd4a37d1246ce6d1"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran and the changed claims follow from them: every player read; whose users to mixed, by the operator's own accounts."
  claims: "4f589ef54c2d36d1de4546377a7f11f87047670e5e8b1a794743b0e55064e603"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x1b10beacc1fdc6c7bac5a2c8cc7198b046ed4c90#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "non smart contract address only"; [player 1](https://etherscan.io/address/0x23804ce3d408b71af30557a29c3cc217bb2bd269), holding 0.007511 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FomoDD.sol lines 447-449) carries isHuman, which reads the code size of the caller and reverts with "non smart contract address only" unless it is zero (lines 180-181). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 478 and 505). A player's address comes from the PlayerBook at 0xcB530be74c05a120F1fe6e490E45f1EE14c49157, a constant of the code (line 114). The game writes it itself only for a caller new to the game (lines 1080 and 1089); otherwise only the PlayerBook may set it (line 1044), and it does so only with an id and the address that id was created for. The PlayerBook is unverified; its bytecode gives an address without an id the next number and stores the address under that new number, and no other write there touches a player's address. The other send of ETH, in distributeExternal (line 1280), pays Bank only (Bank is a constant of the code, line 113). When a round ends, its community share is carried into the next pot instead of going to the operator (lines 1144, 1160 and 1183), so what the game holds is the players'. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "non smart contract address only"; from player 1 (0x23804ce3d408b71af30557a29c3cc217bb2bd269), which has no code and has sent 69 transactions, it succeeds. Its vaults: 0.007511 ETH. No player with a balance holds an EIP-7702 delegation today.
- PlayerBook: its bytecode was walked with symbolic values and every storage write listed. The same walk of NTech3D's verified PlayerBook gives its source's writes. One write stores a player's address, in the function that creates ids.
- Every id was read at the block: each address has its own id, and the game stores the same address.
- Whose: the operator's own accounts, registered as the player book was created: player 1 (0x23804ce3, 0.0075 ETH). Together 0.0075 ETH, 11.1% of the 0.0674 ETH held, so mixed. All 3 player ids were read.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: left a candidate; its PlayerBook has no verified source, so whether it writes an address only to the id it creates for it is not established here.
- 2026-12-22: #3778: confirmed; the PlayerBook question is answered from its bytecode.
- 2026-12-23: #4849: every player read; `whose` users to mixed, by the operator's own accounts.
