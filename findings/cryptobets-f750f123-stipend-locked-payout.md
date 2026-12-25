---
id: cryptobets-f750f123-stipend-locked-payout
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
  address: "0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305"
  name: "CryptoBets"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x915c517cb57fab7c532262cb9f109c875bed7d18"
value:
  usd: 4060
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
  data: '0x627fd3bb00000000000000000000000000004242f4449d49ec9c64ad6f9385a56b2a62970100000000000000000000000000000000000000000000000000000000000000'
  from: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: '0x'
  says: 'the connector''s admin can register the sender again with addCbAddress'
  for: [evidence-3, notes]
- id: register-other
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  data: '0x627fd3bb00000000000000000000000000004242f4449d49ec9c64ad6f9385a56b2a62970100000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: 'nobody else can'
  for: [evidence-3, notes]
- id: only-cb
  source: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  file: CryptoBets.sol
  line: 1338
  has: 'require(msg.sender == oraclize_cbAddress(), "Permission denied");'
  says: '__callback accepts only the address the Oraclize connector names as its callback sender'
  for: [what, evidence-1, justification]
- id: cb-lookup
  source: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  file: CryptoBets.sol
  line: 756
  has: 'return oraclize.cbAddress();'
  says: 'the callback sender is read from the connector on every call'
  for: [notes]
- id: player-stored
  source: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  file: CryptoBets.sol
  line: 1421
  has: 'rooms[room_id].players.push(msg.sender);'
  says: 'joining a room stores the bettor as a player'
  for: [what, evidence-1, whose]
- id: winner-push
  source: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  file: CryptoBets.sol
  line: 1367
  has: 'room.players[result].transfer(win - (win * 15 / 100));'
  says: '__callback pays the winning player by a 2,300-gas transfer'
  for: [what, evidence-1, justification, action]
- id: jackpot-push
  source: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  file: CryptoBets.sol
  line: 1382
  has: 'jackpot_players[jp_winner].transfer(jackpot_bank);'
  says: '__callback pays the jackpot to a stored jackpot player by transfer'
  for: [notes]
- id: withdraw-manager
  source: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  file: CryptoBets.sol
  line: 1458
  has: 'function withdraw() onlyManager external {'
  says: 'withdraw is for managers only'
  for: [evidence-1, notes]
- id: withdraw-commission
  source: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  file: CryptoBets.sol
  line: 1459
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
  tx: '0xb0a068304c95caac7f1a834908b24011cf4582d15ae44e0a6d5864f323eb59f7'
  to: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  ok: true
  says: 'a callback transaction succeeded in block 7,208,392'
  for: [notes]
- id: finish-48
  logs: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  topic: '0xc3824b2530c1d8e25041133fc39a3d10131e32963f9dfb54249a7ab57eecee5c'
  topics: ['0x0000000000000000000000000000000000000000000000000000000000000030']
  from: 7208392
  to: 7208392
  count: 1
  says: 'it finished room 48 (FinishRoom) in block 7,208,392 (February 2019)'
  for: [notes]
- id: sender-eoa
  code: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: empty
  says: 'that callback sender has no code'
  for: [notes]
- id: sender-nonce
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 62191
  says: 'it has sent 62,191 transactions'
  for: [notes]
- id: sender-nonce-2021
  nonce: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  is: 62190
  at: 12729822
  says: 'its last transaction is in block 12,729,823 (June 2021)'
  for: [notes]
- id: sender-registered-2021
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddresses(address)(bytes1)
  args: ['0x00004242f4449d49ec9c64ad6f9385a56b2a6297']
  is: '0x01'
  at: 13136120
  says: 'the connector registered it until block 13,136,120'
  for: [notes]
- id: sender-unregistered-2021
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddresses(address)(bytes1)
  args: ['0x00004242f4449d49ec9c64ad6f9385a56b2a6297']
  is: '0x00'
  at: 13136121
  says: 'and unregistered it in block 13,136,121 (August 2021)'
  for: [notes]
- id: sender-removed
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddresses(address)(bytes1)
  args: ['0x00004242f4449d49ec9c64ad6f9385a56b2a6297']
  is: '0x00'
  says: 'at the block it is not registered'
  for: [evidence-3, notes]
- id: run-49
  logs: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  topic: '0xe5cd383f3b946a6c45be63919ccb125dfe09ad405a7fbeb50b1dafb1aa3dba19'
  topics: ['0x0000000000000000000000000000000000000000000000000000000000000031']
  from: 7208403
  to: 7208403
  count: 1
  has: '12368cd8f31912ffea3d2cef490d469130064d7f1d29f566914c22d51242a01f'
  says: 'room 49 was run in block 7,208,403 (February 2019) with query 0x12368cd8f31912ffea3d2cef490d469130064d7f1d29f566914c22d51242a01f'
  for: [evidence-2, notes]
- id: room-49-winner0
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xf790b5a8df2b71c095d7772cb5f81a7611861b47f24172b1bd411a410ddefcdb'
  is: '0xdeee0c369ff64aadf5a23b1828852038c003a996'
  says: 'room 49''s first player is 0xdeee0c369ff64aadf5a23b1828852038c003a996'
  for: [evidence-2, notes]
- id: room-49
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [49]
  is: ['0xdeee0c369ff64aadf5a23b1828852038c003a996', 100000000000000000, 2, '', true, false]
  says: 'room 49 takes 0.1 ETH bets for 2 players; run true, closed false'
  for: [notes]
- id: room-49-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c528'
  is: 2
  says: 'room 49 has 2 player(s)'
  for: [notes]
- id: room-51
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [51]
  is: ['0xdeee0c369ff64aadf5a23b1828852038c003a996', 200000000000000000, 2, '', true, false]
  says: 'room 51 takes 0.2 ETH bets for 2 players; run true, closed false'
  for: [notes]
- id: room-51-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c534'
  is: 2
  says: 'room 51 has 2 player(s)'
  for: [notes]
- id: room-52
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [52]
  is: ['0x939c3021db6a4116ea0882bc071df91eb81591f5', 100000000000000000, 2, '', true, false]
  says: 'room 52 takes 0.1 ETH bets for 2 players; run true, closed false'
  for: [notes]
- id: room-52-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c53a'
  is: 2
  says: 'room 52 has 2 player(s)'
  for: [notes]
- id: room-53
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [53]
  is: ['0x8f146a1b9199ee198397ef41909a694f5d117bda', 100000000000000000, 2, '', true, false]
  says: 'room 53 takes 0.1 ETH bets for 2 players; run true, closed false'
  for: [notes]
- id: room-53-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c540'
  is: 2
  says: 'room 53 has 2 player(s)'
  for: [notes]
- id: room-5
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [5]
  is: ['0xdb3df3500b779ae003d1b9e86c78959d134b67df', 100000000000000000, 4, '', false, false]
  says: 'room 5 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-5-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c420'
  is: 1
  says: 'room 5 has 1 player(s)'
  for: [notes]
- id: room-6
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [6]
  is: ['0xdb3df3500b779ae003d1b9e86c78959d134b67df', 100000000000000000, 5, '', false, false]
  says: 'room 6 takes 0.1 ETH bets for 5 players; run false, closed false'
  for: [notes]
- id: room-6-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c426'
  is: 1
  says: 'room 6 has 1 player(s)'
  for: [notes]
- id: room-7
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [7]
  is: ['0xdb3df3500b779ae003d1b9e86c78959d134b67df', 100000000000000000, 6, '', false, false]
  says: 'room 7 takes 0.1 ETH bets for 6 players; run false, closed false'
  for: [notes]
- id: room-7-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c42c'
  is: 1
  says: 'room 7 has 1 player(s)'
  for: [notes]
- id: room-8
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [8]
  is: ['0xdb3df3500b779ae003d1b9e86c78959d134b67df', 100000000000000000, 7, '', false, false]
  says: 'room 8 takes 0.1 ETH bets for 7 players; run false, closed false'
  for: [notes]
- id: room-8-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c432'
  is: 1
  says: 'room 8 has 1 player(s)'
  for: [notes]
- id: room-9
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [9]
  is: ['0xdb3df3500b779ae003d1b9e86c78959d134b67df', 100000000000000000, 8, '', false, false]
  says: 'room 9 takes 0.1 ETH bets for 8 players; run false, closed false'
  for: [notes]
- id: room-9-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c438'
  is: 1
  says: 'room 9 has 1 player(s)'
  for: [notes]
- id: room-10
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [10]
  is: ['0xfec31119e2e9423ff60349662a1b190cd9411ff7', 100000000000000000, 4, '', false, false]
  says: 'room 10 takes 0.1 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-10-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c43e'
  is: 1
  says: 'room 10 has 1 player(s)'
  for: [notes]
- id: room-50
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: rooms(uint256)(address,uint256,uint256,string,bool,bool)
  args: [50]
  is: ['0xdeee0c369ff64aadf5a23b1828852038c003a996', 300000000000000000, 4, '', false, false]
  says: 'room 50 takes 0.3 ETH bets for 4 players; run false, closed false'
  for: [notes]
- id: room-50-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: '0xbb7b4a454dc3493923482f07822329ed19e8244eff582cc204f8554c3620c52e'
  is: 1
  says: 'room 50 has 1 player(s)'
  for: [notes]
- id: jackpot-bank
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: jackpot_bank()(uint256)
  is: 117000000000000000
  says: 'the jackpot bank holds 0.117 ETH'
  for: [whose, notes]
- id: jackpot-players
  storage: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  slot: 17
  is: 108
  says: '108 jackpot players are stored'
  for: [notes]
- id: jackpot-max
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: jackpot_max_players()(uint256)
  is: 100
  says: 'the jackpot pays once 100 jackpot players are stored'
  for: [notes]
- id: commission
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: commision()(uint256)
  is: 1431098018645159350
  says: 'the booked commission is 1.43109801864515935 ETH'
  for: [whose, notes]
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305']
  is: 2707617279505668725
  says: 'the contract holds 2.707617279505668725 ETH'
  for: [whose, notes]
- id: callback-now
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  data: '0x27dc297e12368cd8f31912ffea3d2cef490d469130064d7f1d29f566914c22d51242a01f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  reverts_with: 'Permission denied'
  says: 'at the block that callback sender, no longer registered, cannot answer room 49''s query'
  for: [notes]
- id: callback-ok
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  data: '0x27dc297e12368cd8f31912ffea3d2cef490d469130064d7f1d29f566914c22d51242a01f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  override:
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0xff8597b77310d7cd58c8ac339803ac86aadfa829ef4f072847fb3cec55fb2aa2': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x'
  says: 'with that sender registered again (its connector entry set to 1), its callback for room 49 with result 0 succeeds and pays player 0'
  for: [what, evidence-2, justification]
- id: callback-reverts-code
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  data: '0x27dc297e12368cd8f31912ffea3d2cef490d469130064d7f1d29f566914c22d51242a01f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00004242f4449d49ec9c64ad6f9385a56b2a6297'
  override:
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0xff8597b77310d7cd58c8ac339803ac86aadfa829ef4f072847fb3cec55fb2aa2': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0xdeee0c369ff64aadf5a23b1828852038c003a996':
      code: '0x600080fd'
  reverts: true
  says: 'the same callback reverts with revert-only code at the winning player'
  for: [what, evidence-2, justification, action]
- id: callback-other
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  data: '0x27dc297e12368cd8f31912ffea3d2cef490d469130064d7f1d29f566914c22d51242a01f000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000013000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6':
      stateDiff:
        '0xff8597b77310d7cd58c8ac339803ac86aadfa829ef4f072847fb3cec55fb2aa2': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'Permission denied'
  says: 'nobody else can send it'
  for: [what, evidence-1, justification]
- id: owner
  call: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  fn: owner()(address)
  is: '0x915c517cb57fab7c532262cb9f109c875bed7d18'
  says: 'the owner is 0x915c517cb57fab7c532262cb9f109c875bed7d18'
  for: [notes]
- id: owner-setters
  source: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
  file: CryptoBets.sol
  lines: [1471, 1473]
  has: 'function setJackpotMaxPlayers(uint value) onlyOwner external { jackpot_max_players = value; }'
  says: 'the owner sets only the jackpot player count'
  for: [notes]
- id: transfer-owner
  source: '0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305'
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
  note: "tools/verify_card.py, another model, from --prepare: __callback accepts only the oracle's sender and pays the winner by transfer; the connector admin can re-register a sender; with revert-only code at the player it reverts; 2.71 ETH held."
  claims: "58979d1b7ba167e1ec4b0b084bec5d78b9ac314f761b7f7b376fee0219753e11"
related: []
---

## What happens

CryptoBets runs betting rooms. A full room asks the Oraclize oracle for a winner, and only the oracle's callback pays the pot, by transfer to the winning player. If that player's account has code that can't take the 2,300-gas stipend, the callback reverts and the bets stay.

## Evidence

- [__callback](https://etherscan.io/address/0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305#code) accepts only the oracle's sender and pays the winner by transfer; players have no refund, and managers withdraw only commission.
- Room 49 holds two 0.1 ETH bets since February 2019. Simulated with the oracle's sender registered again, its [__callback](https://etherscan.io/address/0xf750f12364a63e462cf5ac6f0f5b60bb9f8b4305#code) succeeds, but reverts with revert-only code at the winner.
- Closed today, but it can reopen: Oraclize's [connector](https://etherscan.io/address/0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6#code) has the callback sender unregistered, and its admin 0xa35fe1bc can register it again.

## Reviewer notes

### Mechanism

createRoom and joinRoom store each bettor in the room's players (line 1421). The last join calls _play, which sends a query recorded in games. __callback (lines 1337-1389) requires msg.sender == oraclize_cbAddress() (line 1338), asking the resolver's connector (line 756). It pays referrers, the winner by transfer (line 1367), then the jackpot by transfer (line 1382) once 100 jackpot players are stored. A failed transfer reverts the callback, so the room and its bets stay. No player can leave or claim a refund. Managers' withdraw (lines 1458-1469) pays a tenth of the booked commission at most; the owner 0x915c517cb57fab7c532262cb9f109c875bed7d18 sets only the jackpot player count (lines 1471-1473) and can transfer ownership with transferOwnership(address) (line 1269).

The connector returns tx.origin from cbAddress() when its mapping registers it, else zero. Its admin can register a sender with addCbAddress.

At block 26,660,000 the contract holds 2.707617279505668725 ETH. Rooms 49, 52 and 53 (two 0.1 ETH bets each) and 51 (two 0.2 ETH bets) were run and are not closed: 1 ETH waits for the callback. Rooms 5 to 10 (0.1 ETH each) and 50 (0.3 ETH) hold one bet each and never filled: 0.9 ETH. The jackpot bank holds 0.117 ETH for one of 108 jackpot players. Booked commission is 1.431 ETH. The balance is mixed.

Room 48 was paid by a callback in block 7,208,392 (February 2019). The callback sender 0x00004242f4449d49ec9c64ad6f9385a56b2a6297 (no code) sent its last transaction in block 12,729,823 and was unregistered in block 13,136,121 (both 2021). It is dormant but presumed live, and the admin can register it or another.

Reopening condition: the connector must register a callback sender again. Setter: addCbAddress(address,bytes1) (0x627fd3bb), only its admin 0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb, who can replace itself with changeAdmin(address); Oraclize.sol lines 48-55, 34-39 and 169-172. Until then every callback reverts.

### Checks

- Header facts: this address alone, at block 26,660,000.
- Room 49's callback from 0x00004242f444 reverts with "Permission denied" today; with that sender registered again by a state override it succeeds, and reverts with revert-only code at player 0; from another caller it reverts.
- Ruled out: another exit for a bet (no leave or refund, the managers' withdrawal is capped by the commission, no upgrade path).
- Ruled out: PQ-16/17/19/26: no signature and no code-size check on the path.

### History
- 2026-12-21: #4209: filed as a candidate under PQ-40 from a scan of contracts that made 2,300-gas pushes and hold ETH; the lead ruled that a sender that went quiet is presumed live, so the dormant callback sender does not take it out.
- 2026-12-21: #4209: the setting that must be put back, and its setter, stated as a reopening condition (the lead, 21:51 UTC).
- 2026-12-24: #5097: at 26,690,000, 1 account is owed or holds value; no refused account is established at 26,699,774.
