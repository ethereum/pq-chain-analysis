---
id: fomo3dlong-fb0c78f6-withdraw-needs-no-code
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
  address: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  name: "FoMo3Dlong"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 1090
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
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 280
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 281
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  lines:
  - 567
  - 569
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 599
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 628
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: activated
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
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
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  data: "0x3ccfd60b"
  from: "0xb09acbd8127e8fa52f0d973499f5a542a67b62b2"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0xb09acbd8127e8fa52f0d973499f5a542a67b62b2"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0xb09acbd8127e8fa52f0d973499f5a542a67b62b2"
  is: 12
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xb09acbd8127e8fa52f0d973499f5a542a67b62b2"
  is: 49
  says: "the address is player 49 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 49
  is:
  - 0
  - 171818850983720256
  - 0
  says: "player 49 has 0.1718 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: delegated-refused
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  data: "0x3ccfd60b"
  from: "0xa322bafebb305bf55ead5e03fd6372c2574df6a3"
  reverts_with: "sorry humans only"
  says: "withdraw called by player 77, which holds an EIP-7702 delegation, reverts today"
  for:
  - evidence-3
  - notes
- id: delegated-code
  code: "0xa322bafebb305bf55ead5e03fd6372c2574df6a3"
  is: "delegation"
  says: "player 77's account holds an EIP-7702 delegation"
  for:
  - evidence-3
- id: delegated-id
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0xa322bafebb305bf55ead5e03fd6372c2574df6a3"
  is: 77
  says: "the delegated address is player 77"
  for:
  - evidence-3
- id: delegated-vaults
  call: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 77
  is:
  - 2722132034366987
  - 4675366398107769
  - 0
  says: "player 77 has 0.0074 ETH in its vaults"
  for:
  - evidence-3
  - notes
- id: pid-new
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 1231
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 1240
  has: "plyr_[_pID].addr = msg.sender;"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: book-only
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 1195
  has: "msg.sender == address(PlayerBook)"
  says: "only the PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-const
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 191
  has: "0x58216fec6402978f53aab6b475fd68fd44cff8c6"
  says: "the PlayerBook is a constant of the code"
  for:
  - notes
- id: book-new
  source: "0x58216fec6402978f53aab6b475fd68fd44cff8c6"
  file: "PlayerBook.sol"
  line: 441
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0x58216fec6402978f53aab6b475fd68fd44cff8c6"
  file: "PlayerBook.sol"
  line: 445
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: send-1334
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 1334
  has: "address(Jekyll_Island_Inc).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "endRound sends ETH to Jekyll_Island_Inc"
  for:
  - whose
  - notes
- id: send-1351
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 1351
  has: "Divies.deposit.value(_p3d)();"
  says: "endRound sends ETH to Divies"
  for:
  - notes
- id: send-1449
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 1449
  has: "address(Jekyll_Island_Inc).call.value(_com)(bytes4(keccak256(\"deposit()\"))))"
  says: "distributeExternal sends ETH to Jekyll_Island_Inc"
  for:
  - notes
- id: send-1465
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 1465
  has: "address(otherF3DInc).call.value(_long)(bytes4(keccak256(\"deposit()\")));"
  says: "distributeExternal sends ETH to otherF3DInc"
  for:
  - notes
- id: send-1484
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 1484
  has: "Divies.deposit.value(_p3d)();"
  says: "distributeExternal sends ETH to Divies"
  for:
  - notes
- id: decl-jekyll-island-inc
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 189
  has: "JIincForwarderInterface constant private Jekyll_Island_Inc = JIincForwarderInter"
  says: "Jekyll_Island_Inc is set here"
  for:
  - notes
- id: decl-divies
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 188
  has: "DiviesInterface constant private Divies = DiviesInterface(0xb804dc1719852c036724"
  says: "Divies is set here"
  for:
  - notes
- id: decl-otherf3dinc
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 190
  has: "JIincForwarderInterface constant private otherF3DInc=JIincForwarderInterface(0x4"
  says: "otherF3DInc is set here"
  for:
  - notes
- id: com-pot
  source: "0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21"
  file: "FoMo3Dlong.sol"
  line: 1315
  has: "uint256 _com = (_pot / 50)"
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
  note: "tools/verify_card.py, another model, from --prepare: isHuman (FoMo3Dlong.sol 280-281) gates withdraw (567), the only payout to a player (599, 628); other sends go to operator addresses; ids keep their address (1231, 1195); node calls agree"
  claims: "db4b2265a3de5b29b9434bc0c76620923d9d74967133c34913de9006e1d16bc9"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0xfb0c78f6e1f9e2536c410ca529714921ef9fdc21#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 49](https://etherscan.io/address/0xb09acbd8127e8fa52f0d973499f5a542a67b62b2), holding 0.1718 ETH, succeeds.
- [Player 77](https://etherscan.io/address/0xa322bafebb305bf55ead5e03fd6372c2574df6a3), whose account already holds an EIP-7702 delegation, is refused today with 0.0074 ETH in its vaults.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dlong.sol lines 567-569) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 280-281). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 599 and 628). A player's address comes from the PlayerBook at 0x58216fec6402978f53aab6b475fd68fd44cff8c6, a constant of the code (line 191). The game writes it itself only for a caller new to the game (lines 1231 and 1240); otherwise only the PlayerBook may set it (line 1195). The PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 441 and 445), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1334, 1351, 1449, 1465 and 1484), pay Jekyll_Island_Inc and Divies and otherF3DInc only (Jekyll_Island_Inc is set at line 189; Divies is set at line 188; otherF3DInc is set at line 190). When a round ends, a share of the pot goes to the operator (lines 1315 and 1334), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 49 (0xb09acbd8127e8fa52f0d973499f5a542a67b62b2), which has no code and has sent 12 transactions, it succeeds. Its vaults: 0.1718 ETH. Player 77 (0xa322bafebb305bf55ead5e03fd6372c2574df6a3) holds an EIP-7702 delegation and is refused today with 0.0074 ETH in its vaults.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3557: confirmed.
