---
id: evacurrency-69045c7b-signed-shortcut-lost
format: 2
title: EvaUSD holders who are not moderators lose signed calls if they migrate
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; a moderator sends and earns nothing: both paths pay 0 commission."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  name: EvaCurrency
  code: verified
  code_url: https://etherscan.io/address/0x69045c7b87ee35aee4f21deccba945d8822e7be4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders to finish signed withdrawals before their accounts take real code; afterwards they can still
  call transfer.
evidence_level: source
checks:
- id: gate
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  lines:
  - 500
  - 503
  has: require(moderList.onList(msg.sender));
  says: onlyModer refuses a sender that is not on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: t-gate
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  line: 506
  has: onlyModer public returns (bool success)
  says: transferOnBehalf can be sent only by an account on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: w-gate
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  line: 529
  has: onlyModer public returns (bool success)
  says: withdrawOnBehalf can be sent only by an account on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: t-rec
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  lines:
  - 509
  - 518
  has: address sender = ecrecover(hash, _v, _r, _s);
  says: transferOnBehalf recovers the holder with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: t-debit
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  line: 518
  has: balances[sender] = balances[sender].sub(_amount);
  says: the signed transfer debits the recovered address
  for:
  - evidence-1
  - whose
- id: w-rec
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  lines:
  - 532
  - 543
  has: address sender = ecrecover(hash, _v, _r, _s);
  says: withdrawOnBehalf recovers the holder with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w-debit
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  line: 541
  has: balances[sender] = balances[sender].sub(_amount);
  says: the signed withdrawal debits the recovered address
  for:
  - evidence-1
  - whose
- id: need-bal
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  line: 513
  has: require(_amount <= balances[sender]);
  says: a signed transfer above the recovered address's balance is refused
  for:
  - what
- id: need-bal-w
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  line: 536
  has: require(_amount <= balances[sender]);
  says: a signed withdrawal above the recovered address's balance is refused
  for:
  - what
- id: zero
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address, which an empty recovery reads as, holds no EvaUSD
  for:
  - what
- id: direct
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  lines:
  - 330
  - 332
  has: return super.transfer(_to, _value);
  says: transfer is a direct call with no signature, open while the token is not paused
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-debit
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  lines:
  - 195
  - 203
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer debits the caller itself
  for:
  - evidence-3
  - justification
  - what
- id: direct-now
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  - 900
  is: true
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  says: the holder that signed the cited transfer can move its whole balance by its own call at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: unpaused
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: paused()(bool)
  is: false
  says: direct transfers are not paused
  for:
  - what
- id: burn
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  lines:
  - 224
  - 226
  has: _burn(msg.sender, _value);
  says: burn destroys the caller's own tokens and takes only an amount, no payment system
  for:
  - evidence-3
- id: burn-now
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  data: '0x42966c680000000000000000000000000000000000000000000000000000000000000384'
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 0x
  says: a holder's own burn succeeds at the block
  for:
  - evidence-3
- id: name
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: name()(string)
  is: EvaUSD
  says: the token is named EvaUSD at the block
  for:
  - what
- id: list
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the moderator list the contract asks
  for:
  - what
- id: op-on
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: true
  says: the account that sent the cited signed transfer is still a moderator
  for:
  - what
- id: holder-off
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: false
  says: the holder that signed that transfer is not a moderator
  for:
  - evidence-2
  - what
- id: rec-off
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x406f4533b2f6209812d7ef9c7d69b8c54217c208'
  is: false
  says: the holder that received that transfer is not a moderator
  for:
  - what
- id: owner-on
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: true
  says: the owner, itself a holder, is on the moderator list
  for:
  - what
- id: fees
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: comissionList()(address)
  is: '0xcd654dabbe64af46a45e96cc69413d8b504def5f'
  says: the commission list the signed paths ask
  for:
  - what
- id: fee-live
  call: '0xcd654dabbe64af46a45e96cc69413d8b504def5f'
  fn: calcTransfer(uint256)(uint256)
  args:
  - 100
  is: 0
  says: calcTransfer charges 0 on a 1.00 transfer at the block
  for:
  - what
  - justification

- id: open-now
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  data: '0xdb78f5ef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001cf9c9d26ee094c6b457a92057299d2ea78275bd68b368509cbbbd9bdc3993d7484ad3f6824baa2b714236c85c0dd288301c70eb5780b3216175f4718d77c3c1970000000000000000000000000000000000000000000000000000000000000000'
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a zero-amount withdrawal call gets past the moderator check at the block when the moderator sends it
  for:
  - what
- id: open-other
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  data: '0xdb78f5ef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001cf9c9d26ee094c6b457a92057299d2ea78275bd68b368509cbbbd9bdc3993d7484ad3f6824baa2b714236c85c0dd288301c70eb5780b3216175f4718d77c3c1970000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x000000000000000000000000000000000000beef'
  says: the same withdrawal call reverts at the block when an account off the list sends it
  for:
  - what
- id: open-holder
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  data: '0xdb78f5ef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001cf9c9d26ee094c6b457a92057299d2ea78275bd68b368509cbbbd9bdc3993d7484ad3f6824baa2b714236c85c0dd288301c70eb5780b3216175f4718d77c3c1970000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  says: the same withdrawal call reverts at the block when the holder that signed the cited transfer sends it
  for:
  - what
- id: s-bal
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 900
  says: the holder that signed still holds 9.00 EvaUSD
  for:
  - whose
- id: r-bal
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x406f4533b2f6209812d7ef9c7d69b8c54217c208'
  is: 100
  says: the holder that received that transfer holds 1.00 EvaUSD
  for:
  - whose
- id: o-bal
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 639
  says: the owner holds 6.39 EvaUSD
  for:
  - whose
- id: supply
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: totalSupply()(uint256)
  is: 1939
  says: 19.39 EvaUSD exist at the block (two decimals)
  for:
  - whose
- id: decimals
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: decimals()(uint8)
  is: 2
  says: the token has two decimals
  for:
  - whose
- id: tx
  tx: '0xe607e6393a28b154fa62a3fa37121e3fa14f911dabeef536ef97f75f39438455'
  to: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  ok: true
  says: a moderator's transaction that carried out a holder's signed transfer
  for:
  - evidence-2
- id: replay-op
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  data: '0x3165b26e000000000000000000000000406f4533b2f6209812d7ef9c7d69b8c54217c2080000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000005b4edefa000000000000000000000000000000000000000000000000000000000000001cf9c9d26ee094c6b457a92057299d2ea78275bd68b368509cbbbd9bdc3993d7484ad3f6824baa2b714236c85c0dd288301c70eb5780b3216175f4718d77c3c197'
  at: 5984936
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that signed transfer passes one block earlier when the moderator sends it
  for:
  - evidence-2
  - what
- id: replay-holder
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  data: '0x3165b26e000000000000000000000000406f4533b2f6209812d7ef9c7d69b8c54217c2080000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000005b4edefa000000000000000000000000000000000000000000000000000000000000001cf9c9d26ee094c6b457a92057299d2ea78275bd68b368509cbbbd9bdc3993d7484ad3f6824baa2b714236c85c0dd288301c70eb5780b3216175f4718d77c3c197'
  at: 5984936
  reverts: true
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  says: the same call reverts when the holder that signed it sends it
  for:
  - evidence-2
  - what
- id: replay-other
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  data: '0x3165b26e000000000000000000000000406f4533b2f6209812d7ef9c7d69b8c54217c2080000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000005b4edefa000000000000000000000000000000000000000000000000000000000000001cf9c9d26ee094c6b457a92057299d2ea78275bd68b368509cbbbd9bdc3993d7484ad3f6824baa2b714236c85c0dd288301c70eb5780b3216175f4718d77c3c197'
  at: 5984936
  reverts: true
  from: '0x000000000000000000000000000000000000beef'
  says: the same call reverts when an unrelated account sends it
  for:
  - notes
- id: s-before
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 1000
  at: 5984936
  says: the signer held 10.00 EvaUSD one block before the transfer
  for:
  - evidence-2
- id: s-after
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 900
  at: 5984937
  says: 'and 9.00 in the transfer''s block: the 1.00 came from the signer'
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: setlists
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  lines:
  - 495
  - 498
  has: moderList = _moderList;
  says: the owner can replace the moderator list and the commission list
  for:
  - notes
- id: setlists-now
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  data: '0x5393d71a000000000000000000000000cd654dabbe64af46a45e96cc69413d8b504def5f000000000000000000000000cfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  from: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 0x
  says: the owner's call to setLists succeeds at the block
  for:
  - notes
- id: owner
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: owner()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the owner at the block
  for:
  - notes
- id: owner-sent
  nonce: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  min: 102
  says: the owner account has sent transactions, so its key exists
  for:
  - notes
- id: n1-before
  code: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  at: 5990128
  is: empty
  says: this EvaUSD contract did not exist in block 5,990,128
  for:
  - notes
- id: n1-after
  code: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  at: 5990129
  is: contract
  says: it exists from block 5,990,129, after the signed transfer cited here
  for:
  - notes
- id: n1-owner
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: owner()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the later contract has the same owner
  for:
  - notes
- id: n1-list
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the later contract uses the same moderator list
  for:
  - notes
- id: n1-fees
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: comissionList()(address)
  is: '0x672f0c90f688e1309ad9e88ccd82a33154a39613'
  says: the later contract uses another commission list than this one
  for:
  - notes
- id: n1-supply
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: totalSupply()(uint256)
  is: 3753
  says: 37.53 EvaUSD exist on the later contract
  for:
  - notes
- id: n2-before
  code: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  at: 6016251
  is: empty
  says: this EvaUSD contract did not exist in block 6,016,251
  for:
  - notes
- id: n2-after
  code: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  at: 6016252
  is: contract
  says: it exists from block 6,016,252, after the signed transfer cited here
  for:
  - notes
- id: n2-owner
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: owner()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the later contract has the same owner
  for:
  - notes
- id: n2-list
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the later contract uses the same moderator list
  for:
  - notes
- id: n2-fees
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: comissionList()(address)
  is: '0x672f0c90f688e1309ad9e88ccd82a33154a39613'
  says: the later contract uses another commission list than this one
  for:
  - notes
- id: n2-supply
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: totalSupply()(uint256)
  is: 15875
  says: 158.75 EvaUSD exist on the later contract
  for:
  - notes
- id: supply-then
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: totalSupply()(uint256)
  is: 1939
  at: 5990129
  says: the supply was the same in block 5,990,129
  for:
  - notes
- id: s-then
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 900
  at: 5990129
  says: the signer's balance was the same in block 5,990,129
  for:
  - notes
- id: r-then
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x406f4533b2f6209812d7ef9c7d69b8c54217c208'
  is: 100
  at: 5990129
  says: the recipient's balance was the same in block 5,990,129
  for:
  - notes
- id: o-then
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 639
  at: 5990129
  says: the owner's balance was the same in block 5,990,129
  for:
  - notes
- id: fee-line-t
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  line: 520
  has: balances[staker] = balances[staker].add(fee);
  says: transferOnBehalf credits its fee to staker
  for:
  - what
  - justification

- id: fee-line-w
  source: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  file: EvaCurrency.sol
  line: 542
  has: balances[staker] = balances[staker].add(fee);
  says: withdrawOnBehalf credits its fee to staker
  for:
  - what
  - justification

- id: fee-w-usd
  call: '0xcd654dabbe64af46a45e96cc69413d8b504def5f'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - 'Payeer_USD_USD'
  - '100'
  is: 0
  says: withdrawOnBehalf charges 0 on Payeer_USD_USD at the block
  for:
  - what
  - justification

- id: fee-w-eur
  call: '0xcd654dabbe64af46a45e96cc69413d8b504def5f'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - 'Payeer_EUR_EUR'
  - '100'
  is: 0
  says: withdrawOnBehalf charges 0 on Payeer_EUR_EUR at the block
  for:
  - what
  - justification

- id: fee-w-pm
  call: '0xcd654dabbe64af46a45e96cc69413d8b504def5f'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - 'PerfectMoney_USD_USD'
  - '100'
  is: 0
  says: withdrawOnBehalf charges 0 on PerfectMoney_USD_USD at the block
  for:
  - what
  - justification

- id: staker
  call: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  fn: staker()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the staker who receives commissions is the owner 0x48d7...
  for:
  - what
  - justification
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-69045c7b, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: it covers every holder, but the owner is a holder on the moderator list, can send the
    signed call itself and does not lose it. Say: ''Unlisted EvaUSD holders whose accounts take real code lose the
    signed calls'' (75 characters). (the card was edited after this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An EvaUSD copy, 19.39 EvaUSD: holders sign, only a listed moderator sends, and the direct transfer
    works: PQ-19, INFORMATIONAL, liveness, no-vouch for holders off the list. The owner holds tokens and is itself
    a moderator, so it could send its own signed call. The copy looks idle, but every call still runs, so it is
    not a retired copy. It cites a real signed transfer, which reverts when its signer sends it. Mine after the
    refuter''s objection: the title names holders who are not moderators.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. An EvaUSD copy, 19.39 EvaUSD: holders sign, only a listed moderator sends, and the direct transfer works: PQ-19, INFORMATIONAL, liveness, no-vouch for"
  claims: "04daf59b4136ec19e5a086e5f0e7c581343a6d8e17e5e18b836b7ea2129a1be7"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "bcbea92425888e062fc7e6c71838c43801c295ec7d6612a3279884406ae1b40b"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends and earns nothing: both paths pay 0 commission.; checks re-ran on the node at the block"
  claims: "8f0883bfe350f2424c587c6d50e72043782640f9697415edf116c7256d4082f8"
related: []
---

## What happens

Listed moderators can send transfers and withdrawals that EvaUSD holders sign; this path is open. transferOnBehalf and withdrawOnBehalf pay 0 commission at the block on the systems checked, so the sender earns nothing and no-vouch stays. Its own direct transfer still works.

## Evidence

- [transferOnBehalf and withdrawOnBehalf](https://etherscan.io/address/0x69045c7b87ee35aee4f21deccba945d8822e7be4#code) debit the address ecrecover returns, and accept calls from listed moderators only.
- [A signed transfer](https://etherscan.io/tx/0xe607e6393a28b154fa62a3fa37121e3fa14f911dabeef536ef97f75f39438455) was sent by a moderator; the same call reverts when its signer sends it.
- [transfer](https://etherscan.io/address/0x69045c7b87ee35aee4f21deccba945d8822e7be4#code) moves the caller's own tokens with no signature; burn destroys them but names no payment system.

## Reviewer notes

### Mechanism

transferOnBehalf (lines 506-526) and withdrawOnBehalf (529-548) hash the call's values with this address, recover the holder with ecrecover and debit that address. Neither compares it with a named user. Both carry onlyModer (500-503), which asks moderList.onList(msg.sender). With real code at the holder the recovery is empty and reads as the zero address, which holds nothing, so a positive amount fails the balance check (513, 536). transferOnBehalf takes fee = comissionList.calcTransfer(_amount), which returns 0 at the block (transfer stat and perc are 0; check fee-t) and withdrawOnBehalf takes fee = comissionList.calcWidthraw(_paySystem, _amount), which returns 0 on Payeer_USD_USD, Payeer_EUR_EUR and PerfectMoney_USD_USD (checks fee-w-usd, fee-w-eur, fee-w-pm). A moderator sends and earns nothing on either path; under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. Direct path: transfer (330-332, 195-203) debits msg.sender; the owner can pause it, and it is not paused. The withdrawal has no exact direct twin: burn (224-226) takes no payment system. A holder can transfer to another account of its own that still signs, and withdraw from there. State: the sender of the signed transfer of block 5,984,937 (18 July 2018) is still a moderator, and a zero-amount withdrawal call gets past the moderator check when it sends it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a retired copy: the same owner made later EvaUSD contracts on the same moderator list with larger supplies, and the supply and balances here are unchanged since block 5,990,129; but the moderator is still listed, the token is not paused and transfer, burn and a moderator's call succeed. Whether the team still serves it is not known.
- Ruled out: the signer sending the call itself: the signer and the recipient of that transfer are not listed, and the signer's own call reverts. The owner holds 6.39 EvaUSD and is listed, so it can send its own signed call; the card is about the unlisted holders.
- Ruled out: an ERC-1271 or code-size branch: neither signed function has one, and the ERC-1271 selector is absent.
- Ruled out: a third party losing: the signature is checked in the call that uses it, and a refused call moves nothing.
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards the remaining gas.
- Ruled out: a closed path: both lists answer, and the owner can replace them (setLists, 495-498; its call succeeds).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
- 2026-12-24: lead ruling on #4967: transferOnBehalf and withdrawOnBehalf pay 0 commission at the block; stays no-vouch.
