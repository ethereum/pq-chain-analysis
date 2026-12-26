---
id: cryptobets-5226a0c0-stipend-locked-payout
format: 2
title: 'CryptoBets pays a room''s pot only by a 2,300-gas transfer from the oracle'
status: confirmed
severity: INFORMATIONAL
justification: 'Only the oracle''s callback pays a room''s winner, by transfer; a winner whose code can''t take it leaves the bets.'
category: migration-notice
pattern: PQ-40
study:
as_of: 2026-12-18
block: 26660000
contract:
  address: "0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07"
  name: "CryptoBets"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x915c517cb57fab7c532262cb9f109c875bed7d18"
value:
  usd: 5193
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: 'Keep an account that accepts a 2,300-gas transfer while a bet is open: only the oracle''s callback pays it out.'
evidence_level: onchain
checks:
- id: register-sender
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  data: '0x627fd3bb00000000000000000000000000004242ca3469e30ae4a62775fee6584ed3fdca0100000000000000000000000000000000000000000000000000000000000000'
  from: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: '0x'
  says: 'the connector''s admin can register the sender again with addCbAddress'
  for: [evidence-3, notes]
- id: register-other
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  data: '0x627fd3bb00000000000000000000000000004242ca3469e30ae4a62775fee6584ed3fdca0100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 'nobody else can'
  for: [evidence-3, notes]
- id: only-cb
  source: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  file: CryptoBets.sol
  line: 1339
  has: 'require(msg.sender == oraclize_cbAddress(), "Permission denied");'
  says: '__callback accepts only the address the Oraclize connector names as its callback sender'
  for: [what, evidence-1, justification]
- id: cb-lookup
  source: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  file: CryptoBets.sol
  line: 756
  has: 'return oraclize.cbAddress();'
  says: 'the callback sender is read from the connector on every call'
  for: [notes]
- id: player-stored
  source: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  file: CryptoBets.sol
  line: 1420
  has: 'rooms[room_id].players.push(msg.sender);'
  says: 'joining a room stores the bettor as a player'
  for: [what, evidence-1, whose]
- id: winner-push
  source: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  file: CryptoBets.sol
  line: 1368
  has: 'room.players[result].transfer(win - (win * 15 / 100));'
  says: '__callback pays the winning player by a 2,300-gas transfer'
  for: [what, evidence-1, justification, action]
- id: jackpot-push
  source: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  file: CryptoBets.sol
  line: 1384
  has: 'jackpot_players[jp_winner].transfer(jackpot_bank);'
  says: '__callback pays the jackpot to a stored jackpot player by transfer'
  for: [notes]
- id: withdraw-manager
  source: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  file: CryptoBets.sol
  line: 1456
  has: 'function withdraw() onlyManager external {'
  says: 'withdraw is for managers only'
  for: [evidence-1, notes]
- id: withdraw-commission
  source: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  file: CryptoBets.sol
  line: 1457
  has: 'uint s = commision / 10;'
  says: 'a manager withdraws at most a tenth of the booked commission'
  for: [evidence-1, whose, notes]
- id: oar
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: 'the Oraclize address resolver names connector 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  for: [notes]
- id: cb-origin
  bytecode: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  has: '32600160a060020a031660009081526001602052604081205460f860020a02600160f860020a0319161561219c5750325b'
  says: 'the connector''s cbAddress returns tx.origin when the mapping at slot 1 registers it, else zero'
  for: [notes]
- id: only-admin
  bytecode: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  has: '60035433600160a060020a03908116911614'
  says: 'the connector''s admin guard compares the caller with slot 3'
  for: [notes]
- id: add-cb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: 'the connector has addCbAddress'
  for: [notes]
- id: conn-admin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: 3
  is: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: 'the connector''s admin is 0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  for: [evidence-3, notes]
- id: conn-admin-eoa
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: 'the connector''s admin has no code'
  for: [notes]
- id: conn-admin-nonce
  nonce: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: 640
  says: 'the connector''s admin has sent 640 transactions'
  for: [notes]
- id: conn-admin-nonce-2022
  nonce: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: 639
  at: 16046190
  says: 'its last transaction is in block 16,046,191 (November 2022)'
  for: [notes]
- id: last-callback
  tx: '0x08e83fe33084cde9e2d33548317e093da78407add33a6fc59a4655ca343aad47'
  to: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  ok: true
  says: 'a callback transaction succeeded in block 7,484,114'
  for: [notes]
- id: finish-78
  logs: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  topic: '0xc3824b2530c1d8e25041133fc39a3d10131e32963f9dfb54249a7ab57eecee5c'
  topics: ['0x000000000000000000000000000000000000000000000000000000000000004e']
  from: 7484114
  to: 7484114
  count: 1
  says: 'it finished room 78 (FinishRoom) in block 7,484,114 (April 2019)'
  for: [notes]
- id: sender-eoa
  code: '0x00004242ca3469e30ae4a62775fee6584ed3fdca'
  is: empty
  says: 'callback sender 0x00004242ca3469e30ae4a62775fee6584ed3fdca has no code'
  for: [notes]
- id: sender-nonce
  nonce: '0x00004242ca3469e30ae4a62775fee6584ed3fdca'
  is: 62697
  says: 'it has sent 62,697 transactions'
  for: [notes]
- id: sender-nonce-2021
  nonce: '0x00004242ca3469e30ae4a62775fee6584ed3fdca'
  is: 62696
  at: 12729822
  says: 'its last transaction is in block 12,729,823 (June 2021)'
  for: [notes]
- id: sender-registered-2021
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddresses(address)(bytes1)
  args: ['0x00004242ca3469e30ae4a62775fee6584ed3fdca']
  is: '0x01'
  at: 13135802
  says: 'the connector registered it until block 13,135,802'
  for: [notes]
- id: sender-unregistered-2021
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddresses(address)(bytes1)
  args: ['0x00004242ca3469e30ae4a62775fee6584ed3fdca']
  is: '0x00'
  at: 13135803
  says: 'and unregistered it in block 13,135,803 (August 2021)'
  for: [notes]
- id: sender-removed
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddresses(address)(bytes1)
  args: ['0x00004242ca3469e30ae4a62775fee6584ed3fdca']
  is: '0x00'
  says: 'at the block it is not registered'
  for: [evidence-3, notes]
- id: room-3-player0
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x327079957d11cc9da591600f7a3a59f511b36bad0a5b0af67040f92185f076c7'
  is: '0xdb3df3500b779ae003d1b9e86c78959d134b67df'
  says: 'room 3''s player is 0xdb3df3500b779ae003d1b9e86c78959d134b67df'
  for: [evidence-2, notes]
- id: query-unset
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x8c6065603763fec3f5742441d3833f3f43b982453612d76adb39a885e3006b5f'
  is: 0
  says: 'query id 0x…01 is not recorded in games (slot 16); the calls below set it to room 3 by a state override'
  for: [notes]
- id: room-3
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [3]
  is: ['0xdb3df3500b779ae003d1b9e86c78959d134b67df', 100000000000000000, 3, '', false, false]
  says: 'room 3 takes 0.1 ETH bets for 3 players; run false, closed false'
  for: [notes]
- id: room-3-players
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac819'
  is: 1
  says: 'room 3 has 1 player(s)'
  for: [notes]
- id: room-4
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [4]
  is: ['0xdeee0c369ff64aadf5a23b1828852038c003a996', 100000000000000000, 4, '', false, false]
  says: 'room 4 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-4-players
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac81f'
  is: 1
  says: 'room 4 has 1 player(s)'
  for: [notes]
- id: room-5
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [5]
  is: ['0xdeee0c369ff64aadf5a23b1828852038c003a996', 100000000000000000, 4, '', false, false]
  says: 'room 5 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-5-players
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac825'
  is: 1
  says: 'room 5 has 1 player(s)'
  for: [notes]
- id: room-7
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [7]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 200000000000000000, 4, '', false, false]
  says: 'room 7 takes 0.2 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-7-players
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac831'
  is: 1
  says: 'room 7 has 1 player(s)'
  for: [notes]
- id: room-10
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [10]
  is: ['0xdeee0c369ff64aadf5a23b1828852038c003a996', 100000000000000000, 4, '', false, false]
  says: 'room 10 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-10-players
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac843'
  is: 1
  says: 'room 10 has 1 player(s)'
  for: [notes]
- id: room-11
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [11]
  is: ['0xe4ea0b3198854de72673b2fb59046760767dc5b5', 100000000000000000, 4, '', false, false]
  says: 'room 11 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-11-players
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac849'
  is: 1
  says: 'room 11 has 1 player(s)'
  for: [notes]
- id: room-13
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [13]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 100000000000000000, 4, '', false, false]
  says: 'room 13 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-13-players
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac855'
  is: 1
  says: 'room 13 has 1 player(s)'
  for: [notes]
- id: room-14
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [14]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 100000000000000000, 4, '', false, false]
  says: 'room 14 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-14-players
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac85b'
  is: 1
  says: 'room 14 has 1 player(s)'
  for: [notes]
- id: room-15
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [15]
  is: ['0x30e4445795f1745dc125c388543834f33d78296b', 100000000000000000, 4, '', false, false]
  says: 'room 15 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-15-players
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac861'
  is: 1
  says: 'room 15 has 1 player(s)'
  for: [notes]
- id: jackpot-bank
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: jackpot_bank()(uint256)
  is: 6000000000000000
  says: 'the jackpot bank holds 0.006 ETH'
  for: [whose, notes]
- id: jackpot-players
  storage: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  slot: 18
  is: 2
  says: '2 jackpot players are stored'
  for: [notes]
- id: jackpot-max
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: jackpot_max_players()(uint256)
  is: 10
  says: 'the jackpot pays once 10 jackpot players are stored'
  for: [notes]
- id: commission
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: commision()(uint256)
  is: 2537803652290104700
  says: 'the booked commission is 2.5378036522901047 ETH'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07']
  is: 3463410956870314100
  says: 'the contract holds 3.4634109568703141 ETH'
  for: [whose, notes]
- id: callback-now
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  data: '0x27dc297e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00004242ca3469e30ae4a62775fee6584ed3fdca'
  override:
    '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07':
      stateDiff:
        '0x8c6065603763fec3f5742441d3833f3f43b982453612d76adb39a885e3006b5f': '0x0000000000000000000000000000000000000000000000000000000000000003'
  reverts_with: 'Permission denied'
  says: 'at the block that callback sender, no longer registered, cannot answer a query for room 3'
  for: [notes]
- id: callback-ok
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  data: '0x27dc297e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00004242ca3469e30ae4a62775fee6584ed3fdca'
  override:
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0x103c741bdd930a1d5ae0266141a25bd83b0ac073222d39a39dbc0406d1a58244': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07':
      stateDiff:
        '0x8c6065603763fec3f5742441d3833f3f43b982453612d76adb39a885e3006b5f': '0x0000000000000000000000000000000000000000000000000000000000000003'
  is: '0x'
  says: 'with that sender registered again and a query recorded for room 3 (both by override), its callback with result 0 succeeds'
  for: [what, evidence-2, justification]
- id: callback-reverts-code
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  data: '0x27dc297e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00004242ca3469e30ae4a62775fee6584ed3fdca'
  override:
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0x103c741bdd930a1d5ae0266141a25bd83b0ac073222d39a39dbc0406d1a58244': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07':
      stateDiff:
        '0x8c6065603763fec3f5742441d3833f3f43b982453612d76adb39a885e3006b5f': '0x0000000000000000000000000000000000000000000000000000000000000003'
    '0xdb3df3500b779ae003d1b9e86c78959d134b67df':
      code: '0x600080fd'
  reverts: true
  says: 'the same callback reverts with revert-only code at the player'
  for: [what, evidence-2, justification, action]
- id: callback-other
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  data: '0x27dc297e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0x103c741bdd930a1d5ae0266141a25bd83b0ac073222d39a39dbc0406d1a58244': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07':
      stateDiff:
        '0x8c6065603763fec3f5742441d3833f3f43b982453612d76adb39a885e3006b5f': '0x0000000000000000000000000000000000000000000000000000000000000003'
  reverts_with: 'Permission denied'
  says: 'nobody else can send it'
  for: [what, evidence-1, justification]
- id: owner
  call: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  fn: owner()(address)
  is: '0x915c517cb57fab7c532262cb9f109c875bed7d18'
  says: 'the owner is 0x915c517cb57fab7c532262cb9f109c875bed7d18'
  for: [notes]
- id: owner-setters
  source: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  file: CryptoBets.sol
  lines: [1469, 1479]
  has: 'function setJackpotMaxPlayers(uint value) onlyOwner external { jackpot_max_players = value; } function setOraclizeGasLimit(uint value) onlyOwner external { oraclize_gas_limit = value; } function setOraclizeGasPrice(uint value) onlyOwner external { oraclize_setCustomGasPrice(value); }'
  says: 'the owner sets only the jackpot player count and the oracle gas'
  for: [notes]
- id: transfer-owner
  source: '0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07'
  file: CryptoBets.sol
  line: 1269
  has: 'function transferOwnership(address newOwner) public onlyOwner {'
  says: 'the owner can transfer ownership with transferOwnership'
  for: [notes]
- id: conn-change-admin
  source: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  file: Oraclize.sol
  lines: [34, 39]
  has: 'function changeAdmin(address _newAdmin) external { onlyadmin(); owner = _newAdmin; }'
  says: 'the connector admin can change the admin with changeAdmin'
  for: [notes]
- id: conn-addcb
  source: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  file: Oraclize.sol
  lines: [48, 55]
  has: 'function addCbAddress(address newCbAddress, byte addressType) external { onlyadmin();'
  says: 'the connector admin registers a callback sender with addCbAddress'
  for: [evidence-3, notes]
- id: conn-onlyadmin
  source: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  file: Oraclize.sol
  lines: [169, 172]
  has: 'function onlyadmin() private { if (msg.sender != owner) throw; }'
  says: 'the connector''s admin guard compares the caller with the admin'
  for: [notes]

sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-21
  by: ai-assisted
  verdict: reported
reviews:
- who: "reader-179, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: __callback accepts only the oracle's sender and pays the winner by transfer; the connector admin can re-register a sender; with revert-only code at the player it reverts; 3.46 ETH held."
  claims: "7c9359f256411106b9a4d7c1986ac5e731f4af1e5264624fa4fa99bded934c4b"
related: []
---

## What happens

CryptoBets runs betting rooms. A full room asks the Oraclize oracle for a winner, and only the oracle's callback pays the pot, by transfer to the winning player. If that player's account has code that can't take the 2,300-gas stipend, the callback reverts and the bets stay.

## Evidence

- [__callback](https://etherscan.io/address/0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07#code) accepts only the oracle's sender and pays the winner by transfer; players have no refund, and managers withdraw only commission.
- Room 3 holds a 0.1 ETH bet. Simulated with the oracle's sender registered again and a query recorded, a [__callback](https://etherscan.io/address/0x5226a0c0f7d41afaee5238ec53bdd89ac27d4c07#code) succeeds, but reverts with revert-only code at the player.
- Closed today, but it can reopen: Oraclize's [connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6#code) has the callback sender unregistered, and its admin 0xa35fe1bc can register it again.

## Reviewer notes

### Mechanism

createRoom and joinRoom store each bettor in the room's players (line 1420). The last join calls _play, which sends a query recorded in games. __callback (lines 1338-1390) requires msg.sender == oraclize_cbAddress() (line 1339), asking the resolver's connector (line 756). It pays referrers, the winner by transfer (line 1368), then the jackpot by transfer (line 1384) once 10 jackpot players are stored. A failed transfer reverts the callback, so the room and its bets stay. No player can leave or claim a refund. Managers' withdraw (lines 1456-1467) pays a tenth of the booked commission at most; the owner 0x915c517cb57fab7c532262cb9f109c875bed7d18 sets only the jackpot player count and the oracle's gas limit and price (lines 1469-1479) and can transfer ownership with transferOwnership(address) (line 1269).

The connector returns tx.origin from cbAddress() when its mapping registers it, else zero. Its admin can register a sender with addCbAddress.

At block 26,660,000 the contract holds 3.4634109568703141 ETH. Rooms 3, 4, 5, 10, 11 and 13 to 15 (0.1 ETH each) and 7 (0.2 ETH) hold one bet each and never filled: 1 ETH waits for players and the callback. The jackpot bank holds 0.006 ETH; 2 jackpot players are stored. Booked commission is 2.538 ETH. The balance is mixed.

Room 78 was paid by a callback in block 7,484,114 (April 2019). The callback sender 0x00004242ca3469e30ae4a62775fee6584ed3fdca (no code) sent its last transaction in block 12,729,823 and was unregistered in block 13,135,803 (both 2021). It is dormant but presumed live, and the admin can register it or another.

Reopening condition: the connector must register a callback sender again. Setter: addCbAddress(address,bytes1) (0x627fd3bb), only its admin 0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb, who can replace itself with changeAdmin(address); Oraclize.sol lines 48-55, 34-39 and 169-172. Until then every callback reverts.

### Checks

- Header facts: this address alone, at block 26,660,000.
- No room is run and open, so the callback is executed for room 3 with a query id recorded by a state override: from 0x00004242ca34 it reverts with "Permission denied" today; with that sender registered again it succeeds, and reverts with revert-only code at the player; from another caller it reverts.
- Ruled out: another exit for a bet (no leave or refund, the managers' withdrawal is capped by the commission, no upgrade path).
- Ruled out: PQ-16/17/19/26: no signature and no code-size check on the path.

### History
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant callback sender does not take it out.
- 2026-12-21: #4209: the setting that must be put back, and its setter, stated as a reopening condition (the lead, 21:51 UTC).
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
