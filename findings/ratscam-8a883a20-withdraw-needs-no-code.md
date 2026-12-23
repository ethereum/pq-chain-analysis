---
id: ratscam-8a883a20-withdraw-needs-no-code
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
  address: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  name: "RatScam"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8a883a20940870dc055f2070ac8ec847ed2d9918#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 52802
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
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 175
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 176
  has: "non smart contract address only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  lines:
  - 442
  - 444
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 471
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 499
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-data
  bytecode: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  has: "89348bf4fb32c4cea21e4158b2d92ed9ee03cf79697473206e6f7420726561647920796574"
  says: "the code's data block holds the RatBook address and revert text, including the 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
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
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  data: "0x3ccfd60b"
  from: "0x880a626997420e430f22afe2a98a2b942fc40e1e"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x880a626997420e430f22afe2a98a2b942fc40e1e"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x880a626997420e430f22afe2a98a2b942fc40e1e"
  is: 17
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x880a626997420e430f22afe2a98a2b942fc40e1e"
  is: 107
  says: "the address is player 107 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 107
  is:
  - 0
  - 3157721823026456102
  - 0
  says: "player 107 has 3.157722 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  data: "0x3ccfd60b"
  from: "0x843f2c19bc6df9e32b482e2f9ad6c078001088b1"
  reverts_with: "non smart contract address only"
  says: "withdraw called by player 567, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0x843f2c19bc6df9e32b482e2f9ad6c078001088b1"
  is: "delegation"
  says: "player 567's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x843f2c19bc6df9e32b482e2f9ad6c078001088b1"
  is: 567
  says: "the delegated address is player 567"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 567
  is:
  - 0
  - 45667693064320484
  - 0
  says: "player 567 has 0.045668 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 1059
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 1068
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 1023
  has: "msg.sender == address(RatBook)"
  says: "only the RatBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 114
  has: "0x89348bf4fb32c4cea21e4158b2d92ed9ee03cf79"
  says: "the RatBook is a constant of the code"
  for:
  - notes
- id: send-1133
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 1133
  has: "if (!address(RatKingCorp).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "endRound sends ETH to RatKingCorp"
  for:
  - notes
- id: send-1242
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 1242
  has: "if (!address(RatKingCorp).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "distributeExternal sends ETH to RatKingCorp"
  for:
  - notes
- id: decl-ratkingcorp
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 113
  has: "0x5edbe4c6275be3b42a02fd77674d0a6e490e9aa0"
  says: "RatKingCorp is a constant of the code"
  for:
  - notes
- id: com-pot
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 1117
  has: "uint256 _com = (_pot / 10);"
  says: "when a round ends, a share of the pot is the operator's"
  for:
  - notes
- id: book-create
  bytecode: "0x89348bf4fb32c4cea21e4158b2d92ed9ee03cf79"
  has: "600080600660008473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020016000205414156139df57600560008154809291906001019190505550600554600660008473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff168152602001908152602001600020819055508160086000600554815260200190815260200160002060000160006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055"
  says: "in the RatBook, an address without an id gets the next id, and that id gets the address"
  for:
  - notes
- id: book-count
  call: "0x89348bf4fb32c4cea21e4158b2d92ed9ee03cf79"
  fn: "pID_()(uint256)"
  is: 1385
  says: "the RatBook has given out 1,385 ids"
  for:
  - notes
- id: book-next
  call: "0x89348bf4fb32c4cea21e4158b2d92ed9ee03cf79"
  fn: "getPlayerID(address)(uint256)"
  args:
  - "0x1212121212121212121212121212121212121212"
  from: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  is: 1386
  says: "an address new to the RatBook would get the next id, 1,386"
  for:
  - notes
- id: book-own
  call: "0x89348bf4fb32c4cea21e4158b2d92ed9ee03cf79"
  fn: "getPlayerID(address)(uint256)"
  args:
  - "0x880a626997420e430f22afe2a98a2b942fc40e1e"
  from: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  is: 107
  says: "player 107's address keeps id 107"
  for:
  - notes
- id: book-addr
  call: "0x89348bf4fb32c4cea21e4158b2d92ed9ee03cf79"
  fn: "getPlayerAddr(uint256)(address)"
  args:
  - 107
  is: "0x880a626997420e430f22afe2a98a2b942fc40e1e"
  says: "the RatBook lists that address under id 107"
  for:
  - notes
- id: book-all
  call: "0x9999999999999999999999999999999999999999"
  data: "0x00000000"
  override:
    "0x9999999999999999999999999999999999999999":
      code: "0x6001610140525b6105696101405111610145577f4d0d35ff000000000000000000000000000000000000000000000000000000005f52610140516004526020604060245f7389348bf4fb32c4cea21e4158b2d92ed9ee03cf795afa506040516101605261016051156100cc577f10f01eba000000000000000000000000000000000000000000000000000000005f52610160516004526020604060245f7389348bf4fb32c4cea21e4158b2d92ed9ee03cf795afa5060405161014051146100cc5760016101005101610100525b7fde7874f3000000000000000000000000000000000000000000000000000000005f52610140516004526020604060245f738a883a20940870dc055f2070ac8ec847ed2d99185afa50604051156101355760405161016051146101355760016101205101610120525b6001610140510161014052610006565b6040610100f3"
  is: "0x00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "a loop over all ids: each address has its own id, and the game has the same address for it"
  for:
  - notes
- id: round-over
  call: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  fn: "round_()(uint256,uint256,bool,uint256,uint256,uint256,uint256,uint256)"
  is:
  - 1260
  - 1533189448
  - true
  - 1532260660
  - 5583819246449603278602702
  - 2854648302327608444868
  - 570929660481974321782
  - 796632721911510
  says: "the game's one round has ended and its pot has been shared out"
  for:
  - whose
  - notes
- id: activate-once
  source: "0x8a883a20940870dc055f2070ac8ec847ed2d9918"
  file: "RatScam.sol"
  line: 1385
  has: "require(activated_ == false"
  says: "activate, which starts the round, works only once"
  for:
  - whose
  - notes
- id: claims-total
  call: "0x9999999999999999999999999999999999999999"
  data: "0x00000000"
  override:
    "0x9999999999999999999999999999999999999999":
      code: "0x6001610140525b610569610140511161007f577f63066434000000000000000000000000000000000000000000000000000000005f52610140516004526060604060245f738a883a20940870dc055f2070ac8ec847ed2d99185afa5061010051604051016060510160805101610100526001610140510161014052610006565b738a883a20940870dc055f2070ac8ec847ed2d991831610120526040610100f3"
  is: "0x000000000000000000000000000000000000000000000001d3c604d5d5b87717000000000000000000000000000000000000000000000001d3c604d5d5b87f88"
  says: "a loop over all players: their vaults add up to 33.7066 ETH, the game's whole balance"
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
  note: "tools/verify_card.py, another model, from --prepare: The node confirms the code-size gate on withdraw, its full payout, and the round-end operator share; the RatBook has no verified source, so it stays a candidate on its question."
  claims: "0de66378e8c25255819926cd094761d3c85afca76235e304f236bac2bef2e2e7"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The verified source shows withdraw as the only function that pays a player ETH, it goes to the caller's own id, and isHuman refuses any caller with code. The plain player call succeeds and the coded one reverts at the block. The book's writes, the other sends and the setters are each backed by a check."
  claims: "ba28614a452668c9be7309a7c13516a7a707fb9f0f25faacf59a6805e71f889f"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x8a883a20940870dc055f2070ac8ec847ed2d9918#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "non smart contract address only"; [player 107](https://etherscan.io/address/0x880a626997420e430f22afe2a98a2b942fc40e1e), holding 3.157722 ETH, succeeds.
- [Player 567](https://etherscan.io/address/0x843f2c19bc6df9e32b482e2f9ad6c078001088b1), whose account already holds an EIP-7702 delegation, is refused today with 0.045668 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (RatScam.sol lines 442-444) carries isHuman, which reads the code size of the caller and reverts with "non smart contract address only" unless it is zero (lines 175-176). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 471 and 499). A player's address comes from the RatBook at 0x89348bf4fb32c4cea21e4158b2d92ed9ee03cf79, a constant of the code (line 114). The game writes it itself only for a caller new to the game (lines 1059 and 1068); otherwise only the RatBook may set it (line 1023), and it does so only with an id and the address that id was created for. The RatBook is unverified; its bytecode gives an address without an id the next number and stores the address under that new number, and no other write there touches a player's address. The other sends of ETH, in endRound and distributeExternal (lines 1133 and 1242), pay RatKingCorp only (RatKingCorp is a constant of the code, line 113). The game has a single round. It has ended, its pot was shared out then, the operator's part included, and nothing starts another (activate works once), so what the game still holds is the players': their vaults add up to the whole balance. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "non smart contract address only"; from player 107 (0x880a626997420e430f22afe2a98a2b942fc40e1e), which has no code and has sent 17 transactions, it succeeds. Its vaults: 3.157722 ETH. Player 567 (0x843f2c19bc6df9e32b482e2f9ad6c078001088b1) already holds an EIP-7702 delegation and is refused today with 0.045668 ETH in its vaults; 11 delegated players with a balance in all.
- RatBook: its bytecode was walked with symbolic values and every storage write listed. The same walk of NTech3D's verified PlayerBook gives its source's writes. One write stores a player's address, in the function that creates ids.
- Every id was read at the block: each address has its own id, and the game stores the same address. All players' vaults add up to 33.7066 ETH, the balance to within 0.00000001 ETH.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the data block holding the RatBook address and revert text, not in code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: left a candidate; its RatBook has no verified source, so whether it writes an address only to the id it creates for it is not established here.
- 2026-12-22: #3778: confirmed; the RatBook question is answered from its bytecode, and what the game holds is the players', not partly the operator's.
