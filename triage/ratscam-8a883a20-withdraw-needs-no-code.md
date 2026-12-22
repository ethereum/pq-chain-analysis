---
id: ratscam-8a883a20-withdraw-needs-no-code
format: 2
title: "Players who move their account to code cannot withdraw from this game"
status: candidate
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
  - whose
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

withdraw (RatScam.sol lines 442-444) carries isHuman, which reads the code size of the caller and reverts with "non smart contract address only" unless it is zero (lines 175-176). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 471 and 499). A player's address comes from the RatBook at 0x89348bf4fb32c4cea21e4158b2d92ed9ee03cf79, a constant of the code (line 114). The game writes it itself only for a caller new to the game (lines 1059 and 1068); otherwise only the RatBook may set it (line 1023). The other sends of ETH, in endRound and distributeExternal (lines 1133 and 1242), pay RatKingCorp only (RatKingCorp is a constant of the code, line 113). When a round ends, a share of the pot goes to the operator (lines 1117 and 1133), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,663,900: withdraw called from WETH reverts with "non smart contract address only"; from player 107 (0x880a626997420e430f22afe2a98a2b942fc40e1e), which has no code and has sent 17 transactions, it succeeds. Its vaults: 3.157722 ETH. Player 567 (0x843f2c19bc6df9e32b482e2f9ad6c078001088b1) already holds an EIP-7702 delegation and is refused today with 0.045668 ETH in its vaults; 11 delegated players with a balance in all.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the data block holding the RatBook address and revert text, not in code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.

### Questions

- The RatBook at 0x89348bf4fb32c4cea21e4158b2d92ed9ee03cf79, a constant of the code, has no verified source on Sourcify or Etherscan: whether it writes an address only to the id it creates for it is not established here.

### History

- 2026-12-19: found as a selector cousin of carded PQ-26 games and read on #3658; scaffolded by tools/new_finding.py at block 26663900.
- 2026-12-19: #3682: left a candidate; its RatBook has no verified source, so whether it writes an address only to the id it creates for it is not established here.
