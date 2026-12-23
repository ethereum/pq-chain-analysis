---
id: cryptobets-afd128d4-stipend-locked-payout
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
  address: "0xafd128d46a857da71a6b9205fc3f4c862cb9db1c"
  name: "CryptoBets"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xafd128d46a857da71a6b9205fc3f4c862cb9db1c#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x915c517cb57fab7c532262cb9f109c875bed7d18"
value:
  usd: 4289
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
  data: '0x627fd3bb000000000000000000000000000042425e06b0b1e8e20a811c91d6864608324b0100000000000000000000000000000000000000000000000000000000000000'
  from: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: '0x'
  says: 'the connector''s admin can register the sender again with addCbAddress'
  for: [evidence-3, notes]
- id: register-other
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  data: '0x627fd3bb000000000000000000000000000042425e06b0b1e8e20a811c91d6864608324b0100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 'nobody else can'
  for: [evidence-3, notes]
- id: only-cb
  source: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  file: CryptoBets.sol
  line: 1339
  has: 'require(msg.sender == oraclize_cbAddress(), "Permission denied");'
  says: '__callback accepts only the address the Oraclize connector names as its callback sender'
  for: [what, evidence-1, justification]
- id: cb-lookup
  source: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  file: CryptoBets.sol
  line: 756
  has: 'return oraclize.cbAddress();'
  says: 'the callback sender is read from the connector on every call'
  for: [notes]
- id: player-stored
  source: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  file: CryptoBets.sol
  line: 1422
  has: 'rooms[room_id].players.push(msg.sender);'
  says: 'joining a room stores the bettor as a player'
  for: [what, evidence-1, whose]
- id: winner-push
  source: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  file: CryptoBets.sol
  line: 1368
  has: 'room.players[result].transfer(win - (win * 15 / 100));'
  says: '__callback pays the winning player by a 2,300-gas transfer'
  for: [what, evidence-1, justification, action]
- id: jackpot-push
  source: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  file: CryptoBets.sol
  line: 1383
  has: 'jackpot_players[jp_winner].transfer(jackpot_bank);'
  says: '__callback pays the jackpot to a stored jackpot player by transfer'
  for: [notes]
- id: withdraw-manager
  source: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  file: CryptoBets.sol
  line: 1458
  has: 'function withdraw(uint value) onlyManager external {'
  says: 'withdraw is for managers only'
  for: [evidence-1, notes]
- id: withdraw-commission
  source: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  file: CryptoBets.sol
  line: 1459
  has: 'uint s = commision / 10;'
  says: 'a manager withdraws at most a tenth of the booked commission'
  for: [evidence-1, whose, notes]
- id: withdraw-cap
  source: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  file: CryptoBets.sol
  line: 1462
  has: 'require(b > 0 && value <= b && address(this).balance >= value, "Insufficient funds");'
  says: 'the amount a manager asks for is capped by that share'
  for: [evidence-1, notes]
- id: oar
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: 'the Oraclize address resolver names connector 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  for: [notes]
- id: stored-connector
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: 2
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: 'the contract''s stored connector is the same 0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  for: [notes]
- id: cb-origin
  bytecode: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  has: '32600160a060020a031660009081526001602052604081205460f860020a02600160f860020a0319161561219c5750325b'
  says: 'the connector''s cbAddress returns tx.origin when the mapping at slot 1 registers it, else zero'
  for: [notes]
- id: cb-zero
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: 'at the block cbAddress() returns 0x0 for that sender'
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
  tx: '0x55f958758bad9bc75b200817cb2a90bc1e1a5488f964bf67775f644463dd9af0'
  to: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  ok: true
  says: 'a callback transaction succeeded in block 7,236,196'
  for: [notes]
- id: finish-43
  logs: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  topic: '0xc3824b2530c1d8e25041133fc39a3d10131e32963f9dfb54249a7ab57eecee5c'
  topics: ['0x000000000000000000000000000000000000000000000000000000000000002b']
  from: 7236196
  to: 7236196
  count: 1
  says: 'it finished room 43 (FinishRoom) in block 7,236,196 (February 2019)'
  for: [notes]
- id: sender-eoa
  code: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: empty
  says: 'callback sender 0x000042425e06b0b1e8e20a811c91d6864608324b has no code'
  for: [notes]
- id: sender-nonce
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: 'it has sent 63,426 transactions'
  for: [notes]
- id: sender-nonce-2021
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63425
  at: 13132889
  says: 'its last transaction is in block 13,132,890 (August 2021)'
  for: [notes]
- id: sender-registered-2021
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddresses(address)(bytes1)
  args: ['0x000042425e06b0b1e8e20a811c91d6864608324b']
  is: '0x01'
  at: 13136120
  says: 'the connector registered it until block 13,136,120'
  for: [notes]
- id: sender-unregistered-2021
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddresses(address)(bytes1)
  args: ['0x000042425e06b0b1e8e20a811c91d6864608324b']
  is: '0x00'
  at: 13136121
  says: 'and unregistered it in block 13,136,121 (August 2021)'
  for: [notes]
- id: sender-removed
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddresses(address)(bytes1)
  args: ['0x000042425e06b0b1e8e20a811c91d6864608324b']
  is: '0x00'
  says: 'at the block it is not registered'
  for: [evidence-3, notes]
- id: room-36-player0
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x588ed713379a1038acf93d1020de5f59c78c53545721c0b02166d2bd46c6c911'
  is: '0x939c3021db6a4116ea0882bc071df91eb81591f5'
  says: 'room 36''s player is 0x939c3021db6a4116ea0882bc071df91eb81591f5'
  for: [evidence-2, notes]
- id: query-unset
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8c6065603763fec3f5742441d3833f3f43b982453612d76adb39a885e3006b5f'
  is: 0
  says: 'query id 0x…01 is not recorded in games (slot 16); the calls below set it to room 36 by a state override'
  for: [notes]
- id: room-36
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [36]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 100000000000000000, 3, '', false, false]
  says: 'room 36 takes 0.1 ETH bets for 3 players; run false, closed false'
  for: [notes]
- id: room-36-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac8df'
  is: 1
  says: 'room 36 has 1 player(s)'
  for: [notes]
- id: room-37
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [37]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 100000000000000000, 3, '', false, false]
  says: 'room 37 takes 0.1 ETH bets for 3 players; run false, closed false'
  for: [notes]
- id: room-37-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac8e5'
  is: 1
  says: 'room 37 has 1 player(s)'
  for: [notes]
- id: room-39
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [39]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 100000000000000000, 5, '', false, false]
  says: 'room 39 takes 0.1 ETH bets for 5 players; run false, closed false'
  for: [notes]
- id: room-39-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac8f1'
  is: 1
  says: 'room 39 has 1 player(s)'
  for: [notes]
- id: room-40
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [40]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 100000000000000000, 5, '', false, false]
  says: 'room 40 takes 0.1 ETH bets for 5 players; run false, closed false'
  for: [notes]
- id: room-40-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac8f7'
  is: 1
  says: 'room 40 has 1 player(s)'
  for: [notes]
- id: room-41
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [41]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 200000000000000000, 4, '', false, false]
  says: 'room 41 takes 0.2 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-41-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac8fd'
  is: 1
  says: 'room 41 has 1 player(s)'
  for: [notes]
- id: room-42
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [42]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 100000000000000000, 3, '', false, false]
  says: 'room 42 takes 0.1 ETH bets for 3 players; run false, closed false'
  for: [notes]
- id: room-42-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac903'
  is: 1
  says: 'room 42 has 1 player(s)'
  for: [notes]
- id: room-44
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [44]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 100000000000000000, 3, '', false, false]
  says: 'room 44 takes 0.1 ETH bets for 3 players; run false, closed false'
  for: [notes]
- id: room-44-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac90f'
  is: 1
  says: 'room 44 has 1 player(s)'
  for: [notes]
- id: room-45
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [45]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 100000000000000000, 3, '', false, false]
  says: 'room 45 takes 0.1 ETH bets for 3 players; run false, closed false'
  for: [notes]
- id: room-45-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac915'
  is: 1
  says: 'room 45 has 1 player(s)'
  for: [notes]
- id: room-46
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [46]
  is: ['0x909bf2e71fe8f8cedb8d55e1818e152b003c5612', 100000000000000000, 4, '', false, false]
  says: 'room 46 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-46-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac91b'
  is: 1
  says: 'room 46 has 1 player(s)'
  for: [notes]
- id: room-47
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [47]
  is: ['0x909bf2e71fe8f8cedb8d55e1818e152b003c5612', 100000000000000000, 4, '', false, false]
  says: 'room 47 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-47-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac921'
  is: 1
  says: 'room 47 has 1 player(s)'
  for: [notes]
- id: room-48
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [48]
  is: ['0x909bf2e71fe8f8cedb8d55e1818e152b003c5612', 100000000000000000, 4, '', false, false]
  says: 'room 48 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-48-players
  storage: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  slot: '0x8d1108e10bcb7c27dddfc02ed9d693a074039d026cf4ea4240b40f7d581ac927'
  is: 1
  says: 'room 48 has 1 player(s)'
  for: [notes]
- id: jackpot-bank
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: jackpot_bank()(uint256)
  is: 0
  says: 'the jackpot bank is empty'
  for: [whose, notes]
- id: commission
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: commision()(uint256)
  is: 1598520975054131380
  says: 'the booked commission is 1.59852097505413138 ETH'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xafd128d46a857da71a6b9205fc3f4c862cb9db1c']
  is: 2860230038576108090
  says: 'the contract holds 2.86023003857610809 ETH'
  for: [whose, notes]
- id: callback-now
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  data: '0x27dc297e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  override:
    '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c':
      stateDiff:
        '0x8c6065603763fec3f5742441d3833f3f43b982453612d76adb39a885e3006b5f': '0x0000000000000000000000000000000000000000000000000000000000000024'
  reverts_with: 'Permission denied'
  says: 'at the block that callback sender, no longer registered, cannot answer a query for room 36'
  for: [notes]
- id: callback-ok
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  data: '0x27dc297e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  override:
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0xda28fc5fdbedeb34d50fa9dd6621490069dc71e48f7348fc044c999605d6f3e8': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c':
      stateDiff:
        '0x8c6065603763fec3f5742441d3833f3f43b982453612d76adb39a885e3006b5f': '0x0000000000000000000000000000000000000000000000000000000000000024'
  is: '0x'
  says: 'with that sender registered again and a query recorded for room 36 (both by override), its callback with result 0 succeeds'
  for: [what, evidence-2, justification]
- id: callback-reverts-code
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  data: '0x27dc297e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  override:
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0xda28fc5fdbedeb34d50fa9dd6621490069dc71e48f7348fc044c999605d6f3e8': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c':
      stateDiff:
        '0x8c6065603763fec3f5742441d3833f3f43b982453612d76adb39a885e3006b5f': '0x0000000000000000000000000000000000000000000000000000000000000024'
    '0x939c3021db6a4116ea0882bc071df91eb81591f5':
      code: '0x600080fd'
  reverts: true
  says: 'the same callback reverts with revert-only code at the player'
  for: [what, evidence-2, justification, action]
- id: callback-other
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  data: '0x27dc297e0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0xda28fc5fdbedeb34d50fa9dd6621490069dc71e48f7348fc044c999605d6f3e8': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c':
      stateDiff:
        '0x8c6065603763fec3f5742441d3833f3f43b982453612d76adb39a885e3006b5f': '0x0000000000000000000000000000000000000000000000000000000000000024'
  reverts_with: 'Permission denied'
  says: 'nobody else can send it'
  for: [what, evidence-1, justification]
- id: owner
  call: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  fn: owner()(address)
  is: '0x915c517cb57fab7c532262cb9f109c875bed7d18'
  says: 'the owner is 0x915c517cb57fab7c532262cb9f109c875bed7d18'
  for: [notes]
- id: owner-setters
  source: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
  file: CryptoBets.sol
  lines: [1471, 1481]
  has: 'function setJackpotMaxPlayers(uint value) onlyOwner external { jackpot_max_players = value; } function setOraclizeGasLimit(uint value) onlyOwner external { oraclize_gas_limit = value; } function setOraclizeGasPrice(uint value) onlyOwner external { oraclize_setCustomGasPrice(value); }'
  says: 'the owner sets only the jackpot player count and the oracle gas'
  for: [notes]
- id: transfer-owner
  source: '0xafd128d46a857da71a6b9205fc3f4c862cb9db1c'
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
  note: "tools/verify_card.py, another model, from --prepare: __callback accepts only the oracle's sender and pays the winner by transfer; the connector admin can re-register a sender; with revert-only code at the player it reverts; 2.86 ETH held."
  claims: "0be2d1eae9c60e733e917a4f6568952e8156fd22ca34197b0ff761becf0b542b"
related: []
---

## What happens

CryptoBets runs betting rooms. A full room asks the Oraclize oracle for a winner, and only the oracle's callback pays the pot, by transfer to the winning player. If that player's account has code that can't take the 2,300-gas stipend, the callback reverts and the bets stay.

## Evidence

- [__callback](https://etherscan.io/address/0xafd128d46a857da71a6b9205fc3f4c862cb9db1c#code) accepts only the oracle's sender and pays the winner by transfer; players have no refund, and managers withdraw only commission.
- Room 36 holds a 0.1 ETH bet. Simulated with the oracle's sender registered again and a query recorded, a [__callback](https://etherscan.io/address/0xafd128d46a857da71a6b9205fc3f4c862cb9db1c#code) succeeds, but reverts with revert-only code at the player.
- Closed today, but it can reopen: Oraclize's [connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6#code) has the callback sender unregistered, and its admin 0xa35fe1bc can register it again.

## Reviewer notes

### Mechanism

createRoom and joinRoom store each bettor in the room's players (line 1422). The last join calls _play, which sends a query recorded in games. __callback (lines 1338-1390) requires msg.sender == oraclize_cbAddress() (line 1339), asking the resolver's connector (line 756). It pays referrers, the winner by transfer (line 1368), then the jackpot by transfer (line 1383) once enough jackpot players are stored. A failed transfer reverts the callback, so the room and its bets stay. No player can leave or claim a refund. Managers' withdraw(value) (lines 1458-1469) is capped at a tenth of the booked commission; the owner 0x915c517cb57fab7c532262cb9f109c875bed7d18 sets only the jackpot player count and the oracle's gas limit and price (lines 1471-1481) and can transfer ownership with transferOwnership(address) (line 1269).

The connector's cbAddress() returns 0x0 only while its mapping registers nothing; it returns tx.origin when registered, and its admin can register a sender with addCbAddress.

At block 26,660,000 the contract holds 2.86023003857610809 ETH. Rooms 36, 37, 39, 40, 42 and 44 to 48 (0.1 ETH each) and 41 (0.2 ETH) hold one bet each and never filled: 1.2 ETH waits for players and the callback. The jackpot bank is empty. Booked commission is 1.599 ETH. The balance is mixed.

Room 43 was paid by a callback in block 7,236,196 (February 2019). The callback sender 0x000042425e06b0b1e8e20a811c91d6864608324b (no code) sent its last transaction in block 13,132,890 and was unregistered in block 13,136,121 (both August 2021). It is dormant but presumed live, and the admin can register it or another.

Reopening condition: the connector must register a callback sender again. Setter: addCbAddress(address,bytes1) (0x627fd3bb), only its admin 0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb, who can replace itself with changeAdmin(address); Oraclize.sol lines 48-55, 34-39 and 169-172. Until then every callback reverts.

### Checks

- Header facts: this address alone, at block 26,660,000.
- No room is run and open, so the callback is executed for room 36 with a query id recorded by a state override: from 0x000042425e06 it reverts with "Permission denied" today; with that sender registered again it succeeds, and reverts with revert-only code at the player; from another caller it reverts.
- Ruled out: another exit for a bet (no leave or refund, the managers' withdrawal is capped by the commission, no upgrade path).
- Ruled out: PQ-16/17/19/26: no signature and no code-size check on the path.

### History

- 2026-12-21: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant callback sender does not take it out.
- 2026-12-21: #4209: the setting that must be put back, and its setter, stated as a reopening condition (the lead, 21:51 UTC).
