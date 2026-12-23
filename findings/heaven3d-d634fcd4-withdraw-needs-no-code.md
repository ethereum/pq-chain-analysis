---
id: heaven3d-d634fcd4-withdraw-needs-no-code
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
  address: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  name: "Heaven3D"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd634fcd4e073ec169d74fc9b0898d527865ee698#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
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
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 243
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 244
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  lines:
  - 560
  - 562
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 589
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 626
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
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
  call: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  data: "0x3ccfd60b"
  from: "0xa9d9895245e08e3728053c798ddac0a32c3ab98c"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xa9d9895245e08e3728053c798ddac0a32c3ab98c"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xa9d9895245e08e3728053c798ddac0a32c3ab98c"
  is: 133
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa9d9895245e08e3728053c798ddac0a32c3ab98c"
  is: 1
  says: "the address is player 1 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 1
  is:
  - 0
  - 0
  - 0
  says: "player 1 has 0 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 219
  has: "PlayerBook = PlayerBookInterface(_PlayerBookSCaddress)"
  says: "the constructor sets the PlayerBook"
  for:
  - notes
- id: book-read
  call: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  fn: "PlayerBook()(address)"
  is: "0x4ee1ba168551379fd8a59e2e918ff9ee109a6abf"
  says: "the PlayerBook the game uses at the block"
  for:
  - notes
- id: book-only
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 1172
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0x4ee1ba168551379fd8a59e2e918ff9ee109a6abf"
  file: "PlayerBook.sol"
  line: 421
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x4ee1ba168551379fd8a59e2e918ff9ee109a6abf"
  file: "PlayerBook.sol"
  line: 425
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 1208
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 1217
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1297
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 1297
  has: "TeamDreamHub_.deposit.value(_com)();"
  says: "endRound sends ETH to TeamDreamHub_"
  for:
  - whose
  - notes
- id: send-1308
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 1308
  has: "owner.transfer(_res);"
  says: "endRound sends ETH to owner"
  for:
  - notes
- id: send-1472
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 1472
  has: "TeamDreamHub_.deposit.value(_com)();"
  says: "distributeExternal sends ETH to TeamDreamHub_"
  for:
  - notes
- id: decl-teamdreamhub
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 218
  has: "TeamDreamHub_ = TeamDreamHubInterface(_TeamDreamHubSCaddress)"
  says: "TeamDreamHub_ is set here (in constructor)"
  for:
  - notes
- id: decl-owner
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 216
  has: "owner = msg.sender"
  says: "owner is set here (in constructor)"
  for:
  - notes
- id: com-pot
  source: "0xd634fcd4e073ec169d74fc9b0898d527865ee698"
  file: "Heaven3D.sol"
  line: 1292
  has: "uint256 _com = (_pot.mul(10)) / 100; // for community"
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
- who: "skylenet:T-01a28c10-396e-70e6-ad1b-3bb34f4aa12d, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (Heaven3D.sol lines 243-244) gates withdraw (560-562), the only player payout (lines 589 and 626); every other send pays the operator's addresses only. The PlayerBook is read from the game at the block (PlayerBook()(address)). The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "ac81c9c10280cbefbdf19d92d92a3ad2f23214a5b68a4ee0f863bf02bba616e0"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xd634fcd4e073ec169d74fc9b0898d527865ee698#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 1](https://etherscan.io/address/0xa9d9895245e08e3728053c798ddac0a32c3ab98c), holding 0 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (Heaven3D.sol lines 560 and 562) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 243-244). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 589 and 626). A player's address comes from PlayerBook at 0x4ee1ba168551379fd8a59e2e918ff9ee109a6abf, read from the game at the block. The game writes it itself only for a caller new to the game (lines 1208 and 1217); otherwise only PlayerBook may set it (line 1172). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 421 and 425), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1297, 1308 and 1472), pay TeamDreamHub_ and owner only (TeamDreamHub_ is set at line 218, in constructor; owner is set at line 216, in constructor). When a round ends, a share of the pot goes to the operator (lines 1292 and 1297), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 1 (0xa9d9895245e08e3728053c798ddac0a32c3ab98c), which has no code and has sent 133 transactions, it succeeds. Its vaults: 0 ETH.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
