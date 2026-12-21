---
id: fomo3dshort-410f0596-withdraw-needs-no-code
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
  address: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  name: "FoMo3Dshort"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 11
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
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 215
  has: "extcodesize("
  says: "isHuman reads the code size of the caller"
  for:
  - what
  - evidence-1
- id: gate-require
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 216
  has: "sorry humans only"
  says: "isHuman reverts unless the caller has no code"
  for:
  - what
  - evidence-1
  - justification
- id: withdraw-gated
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  lines:
  - 502
  - 504
  has: "isHuman"
  says: "withdraw carries the isHuman check"
  for:
  - what
  - evidence-1
  - justification
  - action
- id: payout-1
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 534
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: payout-2
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 563
  has: "plyr_[_pID].addr.transfer(_eth);"
  says: "withdraw pays the player's own address"
  for:
  - evidence-1
  - notes
- id: no-upgradeto
  selector: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  fn: "upgradeTo(address)"
  absent: true
  says: "the code has no upgradeTo function"
  for:
  - upgradeable
- id: no-upgradetoandcall
  selector: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgradeToAndCall function"
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  fn: "upgrade(address,address)"
  absent: true
  says: "the code has no upgrade function"
  for:
  - upgradeable
- id: no-impl-slot
  storage: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x0"
  says: "the EIP-1967 implementation slot is empty"
  for:
  - upgradeable
- id: f4-in-metadata
  bytecode: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  has: "a165627a7a72305820d04539ef95c35447b521e08c36ae0fa99ece4140bd54805e5920f4bb38358f2b0029"
  says: "the code ends in the compiler's metadata, which holds the one 0xf4 byte the scaffold read as a DELEGATECALL"
  for:
  - upgradeable
  - notes
- id: activated
  call: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  fn: "activated_()(bool)"
  is: true
  says: "the game is active, so withdraw passes its first check"
  for:
  - what
  - notes
- id: caller-with-code
  call: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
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
  call: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  data: "0x3ccfd60b"
  from: "0x1291d41f3fd32d2c221db5a828c8cbb91ee7aad9"
  is: "0x"
  says: "withdraw called from the player's address, which has no code, succeeds"
  for:
  - evidence-2
  - justification
- id: player-code
  code: "0x1291d41f3fd32d2c221db5a828c8cbb91ee7aad9"
  is: "empty"
  says: "the player's account has no code today"
  for:
  - evidence-2
- id: player-nonce
  nonce: "0x1291d41f3fd32d2c221db5a828c8cbb91ee7aad9"
  is: 75
  says: "the player's key has sent transactions"
  for:
  - notes
- id: player-id
  call: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x1291d41f3fd32d2c221db5a828c8cbb91ee7aad9"
  is: 3
  says: "the address is player 3 of this game"
  for:
  - evidence-2
- id: player-vaults
  call: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 3
  is:
  - 2890846861406365
  - 4128630816064579
  - 0
  says: "player 3 has 0.0070 ETH of winnings, dividends and referral rewards to withdraw"
  for:
  - evidence-2
  - notes
- id: book-const
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 128
  has: "0xf628099229Fae56F0fFBe7140A41d3820a1248F1"
  says: "PlayerBook is a constant of the code"
  for:
  - notes
- id: book-only
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 1129
  has: "msg.sender == address(PlayerBook)"
  says: "only PlayerBook may set a player's address otherwise"
  for:
  - notes
- id: book-new
  source: "0xf628099229fae56f0ffbe7140a41d3820a1248f1"
  file: "PlayerBook.sol"
  line: 390
  has: "if (pIDxAddr_[_addr] == 0)"
  says: "the PlayerBook creates an id only for an address that has none"
  for:
  - notes
- id: book-write
  source: "0xf628099229fae56f0ffbe7140a41d3820a1248f1"
  file: "PlayerBook.sol"
  line: 394
  has: "plyr_[pID_].addr = _addr;"
  says: "the PlayerBook writes an address only to the id it creates for it"
  for:
  - notes
- id: pid-new
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 1165
  has: "if (_pID == 0)"
  says: "determinePID gives an address an id only when it has none here"
  for:
  - notes
- id: pid-addr
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 1174
  has: "plyr_[_pID].addr = msg.sender"
  says: "that new id gets the caller's address"
  for:
  - notes
- id: send-1268
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 1268
  has: "admin.transfer(_com);"
  says: "endRound sends ETH to admin"
  for:
  - whose
  - notes
- id: send-1270
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 1270
  has: "admin.transfer(_p3d.sub(_p3d / 2));"
  says: "endRound sends ETH to admin"
  for:
  - notes
- id: send-1375
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 1375
  has: "address(admin).call.value(_com)())"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: send-1407
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 1407
  has: "admin.transfer(_p3d.sub(_potAmount));"
  says: "distributeExternal sends ETH to admin"
  for:
  - notes
- id: decl-admin
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 134
  has: "address private admin = msg.sender"
  says: "admin is set here"
  for:
  - notes
- id: com-pot
  source: "0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3"
  file: "FoMo3Dshort.sol"
  line: 1249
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
- who: "skylenet:T-01a28c10-396e-70e6-ad1b-3bb34f4aa12d, Z.ai GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds at the block: isHuman (FoMo3Dshort.sol lines 215-216) gates withdraw (502-504), the only player payout (lines 534 and 563); every other send pays the operator's addresses only. The node calls agree: a coded caller reverts with \"sorry humans only\", the player succeeds."
  claims: "9821ad8d2483fac5ccc2e74715556bdbdc34d80f12ecb514efff9eb6e6469a4e"
related: []
---

## What happens

This FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them only in withdraw, which refuses a caller that has code. A player whose account moves to code can no longer withdraw what the game keeps for it.

## Evidence

- The [verified source](https://etherscan.io/address/0x410f0596fd3b9cc63a3e9ff87f6cdb48b8d3ddc3#code) pays players only in withdraw, whose isHuman check reverts unless the caller has no code.
- Called from a contract, withdraw reverts with "sorry humans only"; [player 3](https://etherscan.io/address/0x1291d41f3fd32d2c221db5a828c8cbb91ee7aad9), holding 0.0070 ETH, succeeds.

## Reviewer notes

### Mechanism

withdraw (FoMo3Dshort.sol lines 502 and 504) carries isHuman, which reads the code size of the caller and reverts with "sorry humans only" unless it is zero (lines 215-216). withdraw pays the caller's own player id with plyr_[_pID].addr.transfer (lines 534 and 563). A player's address comes from PlayerBook at 0xf628099229fae56f0ffbe7140a41d3820a1248f1, a constant of the code (line 128). The game writes it itself only for a caller new to the game (lines 1165 and 1174); otherwise only PlayerBook may set it (line 1129). PlayerBook writes an address to an id only when it creates that id for a new address (PlayerBook.sol lines 390 and 394), so an id keeps the address it was created for. The other sends of ETH, in distributeExternal and endRound (lines 1268, 1270, 1375 and 1407), pay admin only (admin is set at line 134). When a round ends, a share of the pot goes to the operator (lines 1249 and 1268), so part of what the game holds is the operator's. An account that adopts code under EIP-8298 keeps it for good, so its vaults stay here. An EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: activated_ is true; withdraw called from WETH reverts with "sorry humans only"; from player 3 (0x1291d41f3fd32d2c221db5a828c8cbb91ee7aad9), which has no code and has sent 75 transactions, it succeeds. Its vaults: 0.0070 ETH.
- Upgradeability: the scaffold left it open because a 0xf4 byte appears outside push data; that byte sits in the compiler metadata at the end of the code. The source has no delegatecall, the code no upgrade selector, and the EIP-1967 implementation slot is empty.

### History

- 2026-12-18: listed as a lead by the scan of verified sources on #3427; filed per code with its copies (#3514).
- 2026-12-19: #3558: confirmed.
