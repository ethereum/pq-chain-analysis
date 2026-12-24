---
id: evacurrency-38b40c78-signed-shortcut-lost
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
  address: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  name: EvaCurrency
  code: verified
  code_url: https://etherscan.io/address/0x38b40c780e241ce57d627225d59d4b428c39120f#code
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
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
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
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  file: EvaCurrency.sol
  line: 506
  has: onlyModer public returns (bool success)
  says: transferOnBehalf can be sent only by an account on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: w-gate
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  file: EvaCurrency.sol
  line: 529
  has: onlyModer public returns (bool success)
  says: withdrawOnBehalf can be sent only by an account on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: t-rec
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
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
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  file: EvaCurrency.sol
  line: 518
  has: balances[sender] = balances[sender].sub(_amount);
  says: the signed transfer debits the recovered address
  for:
  - evidence-1
  - whose
- id: w-rec
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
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
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  file: EvaCurrency.sol
  line: 541
  has: balances[sender] = balances[sender].sub(_amount);
  says: the signed withdrawal debits the recovered address
  for:
  - evidence-1
  - whose
- id: need-bal
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  file: EvaCurrency.sol
  line: 513
  has: require(_amount <= balances[sender]);
  says: a signed transfer above the recovered address's balance is refused
  for:
  - what
- id: need-bal-w
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  file: EvaCurrency.sol
  line: 536
  has: require(_amount <= balances[sender]);
  says: a signed withdrawal above the recovered address's balance is refused
  for:
  - what
- id: zero
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address, which an empty recovery reads as, holds no EvaUSD
  for:
  - what
- id: empty
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  data: '0x3165b26e00000000000000000000000084a95a6acb6dffc38d21848e786b706a9d6d6ec500000000000000000000000000000000000000000000000000000000000001910000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x66423b565b118fa235ad81645e88cb98c7dab166'
  says: a transfer of 4.01 EvaUSD whose signature recovers nothing reverts at the block when the moderator sends
    it
  reverts: true
  for:
  - what
- id: direct
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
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
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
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
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  - 994
  is: true
  says: a holder can transfer its whole balance by its own call at the block
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-now2
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  - 1988
  is: true
  says: the other holder can too
  from: '0xa2f0997dfc76d84184f9057e44d5cca14ea5d7b5'
  for:
  - what
- id: unpaused
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: paused()(bool)
  is: false
  says: direct transfers are not paused
  for:
  - what
- id: burn
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  file: EvaCurrency.sol
  lines:
  - 224
  - 226
  has: _burn(msg.sender, _value);
  says: burn destroys the caller's own tokens and takes only an amount, no payment system
  for:
  - evidence-3
- id: burn-now
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  data: '0x42966c6800000000000000000000000000000000000000000000000000000000000003e2'
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  says: a holder's own burn succeeds at the block
  is: 0x
  for:
  - evidence-3
- id: name
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: name()(string)
  is: EvaUSD
  says: the token is named EvaUSD at the block
  for:
  - what
- id: list
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the moderator list the contract asks
  for:
  - evidence-2
  - what
- id: op-on
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x66423b565b118fa235ad81645e88cb98c7dab166'
  is: true
  says: 0x66423b56 is on the moderator list at the block
  for:
  - evidence-2
  - what
- id: holder-off
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: false
  says: the holder 0x84a95a6a is not a moderator
  for:
  - what
- id: holder2-off
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0xa2f0997dfc76d84184f9057e44d5cca14ea5d7b5'
  is: false
  says: the holder 0xa2f0997d is not a moderator
  for:
  - what
- id: fees
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: comissionList()(address)
  is: '0x432aa788df5f131fc4da26340ca3cd654fe606db'
  says: the commission list the signed paths ask
  for:
  - what
- id: fee-live
  call: '0x432aa788df5f131fc4da26340ca3cd654fe606db'
  fn: calcTransfer(uint256)(uint256)
  args:
  - 401
  is: 0
  says: calcTransfer charges 0 on a 4.01 transfer at the block
  for:
  - what
  - justification

- id: t-open
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  data: '0x3165b26e00000000000000000000000084a95a6acb6dffc38d21848e786b706a9d6d6ec500000000000000000000000000000000000000000000000000000000000001910000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c50d95cbda153e594b9fecfaed892981f235739550c7c0874414fc747285090463b89fbddbfeb087f8904278910108d01c0837d785e4108872f5af576f5dedf4c'
  from: '0x66423b565b118fa235ad81645e88cb98c7dab166'
  says: with a test balance of 10.00 EvaUSD at a test key, a transfer of 4.01 which that key signed passes at the
    block when the moderator sends it
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x38b40c780e241ce57d627225d59d4b428c39120f':
      stateDiff:
        '0xcbbd465ee1f115962acbc8809af8276338a3f6f3df20e556d273262c06688b26': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  for:
  - evidence-2
  - what
- id: w-open
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  data: '0xdb78f5ef000000000000000000000000000000000000000000000000000000000000019100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001cadf804552ae201398eaa02508bd8190c75bc036d2370b82f7e3903da62be8edd353e343c907ad0ccc2c3a3bef432db6c02d977f026d2284405a7948ce7a9144b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0x66423b565b118fa235ad81645e88cb98c7dab166'
  says: with the same test balance, a withdrawal of 4.01 which the test key signed passes at the block when the
    moderator sends it
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0x38b40c780e241ce57d627225d59d4b428c39120f':
      stateDiff:
        '0xcbbd465ee1f115962acbc8809af8276338a3f6f3df20e556d273262c06688b26': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  for:
  - action
  - what
- id: t-self
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  data: '0x3165b26e00000000000000000000000084a95a6acb6dffc38d21848e786b706a9d6d6ec500000000000000000000000000000000000000000000000000000000000001910000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c50d95cbda153e594b9fecfaed892981f235739550c7c0874414fc747285090463b89fbddbfeb087f8904278910108d01c0837d785e4108872f5af576f5dedf4c'
  from: '0xa1b15d8ad37c15ac716a9197efc076dbf5014284'
  says: the same signed transfer reverts, with the same test balance, when its signer sends it
  reverts: true
  override:
    '0x38b40c780e241ce57d627225d59d4b428c39120f':
      stateDiff:
        '0xcbbd465ee1f115962acbc8809af8276338a3f6f3df20e556d273262c06688b26': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  for:
  - evidence-2
  - what
- id: w-self
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  data: '0xdb78f5ef000000000000000000000000000000000000000000000000000000000000019100000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001cadf804552ae201398eaa02508bd8190c75bc036d2370b82f7e3903da62be8edd353e343c907ad0ccc2c3a3bef432db6c02d977f026d2284405a7948ce7a9144b0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa1b15d8ad37c15ac716a9197efc076dbf5014284'
  says: the same signed withdrawal reverts, with the same test balance, when its signer sends it
  reverts: true
  override:
    '0x38b40c780e241ce57d627225d59d4b428c39120f':
      stateDiff:
        '0xcbbd465ee1f115962acbc8809af8276338a3f6f3df20e556d273262c06688b26': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  for:
  - what
- id: t-other
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  data: '0x3165b26e00000000000000000000000084a95a6acb6dffc38d21848e786b706a9d6d6ec500000000000000000000000000000000000000000000000000000000000001910000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c50d95cbda153e594b9fecfaed892981f235739550c7c0874414fc747285090463b89fbddbfeb087f8904278910108d01c0837d785e4108872f5af576f5dedf4c'
  from: '0x000000000000000000000000000000000000beef'
  says: the same signed transfer reverts, with the same test balance, when an unrelated account sends it
  reverts: true
  override:
    '0x38b40c780e241ce57d627225d59d4b428c39120f':
      stateDiff:
        '0xcbbd465ee1f115962acbc8809af8276338a3f6f3df20e556d273262c06688b26': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  for:
  - what
- id: h-bal
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 994
  says: one holder has 9.94 EvaUSD
  for:
  - whose
- id: h2-bal
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa2f0997dfc76d84184f9057e44d5cca14ea5d7b5'
  is: 1988
  says: another holder has 19.88 EvaUSD
  for:
  - whose
- id: ow-bal
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 708
  says: the owner, which also receives the commissions, has 7.08; the three balances add up to the supply
  for:
  - whose
- id: supply
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: totalSupply()(uint256)
  is: 3690
  says: 36.90 EvaUSD exist at the block (two decimals)
  for:
  - whose
- id: h-then
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 994
  says: the same balance in block 5,980,803
  at: 5980803
  for:
  - notes
- id: h2-then
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa2f0997dfc76d84184f9057e44d5cca14ea5d7b5'
  is: 1988
  says: the same balance in block 5,980,803
  at: 5980803
  for:
  - notes
- id: ow-then
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 708
  says: the same balance in block 5,980,803
  at: 5980803
  for:
  - notes
- id: supply-then
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: totalSupply()(uint256)
  is: 3690
  says: the same supply in block 5,980,803
  at: 5980803
  for:
  - notes
- id: supply-before
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: totalSupply()(uint256)
  is: 2460
  says: 'the supply was 24.60 one block earlier: the last issue found is in block 5,980,803'
  at: 5980802
  for:
  - notes
- id: staker
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: staker()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the commissions go to the owner
  for:
  - notes
  - what
  - justification

- id: tx
  tx: '0xd07f192319e256d4773bbb04b357c71ea452fd6a1683d0450373c6184f5c3986'
  to: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  ok: true
  says: the transaction to this contract in block 5,980,320 that set its lists
  for:
  - evidence-2
- id: list-before
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: moderList()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no moderator list was set one block before that transaction
  at: 5980319
  for:
  - evidence-2
- id: list-after
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the moderator list is set in its block
  at: 5980320
  for:
  - evidence-2
- id: issue
  tx: '0x763bca6ca8aaaa5b2eee2005cf167ef16743cd1b59600e35f22c314535e0ae1f'
  to: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  ok: true
  says: the last token issue found, in block 5,980,803
  for:
  - notes
- id: no-1271
  bytecode: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: setlists
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  file: EvaCurrency.sol
  lines:
  - 495
  - 498
  has: moderList = _moderList;
  says: the owner can replace the moderator list and the commission list
  for:
  - notes
- id: owner
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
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
- id: setlists-now
  call: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  data: '0x5393d71a000000000000000000000000432aa788df5f131fc4da26340ca3cd654fe606db000000000000000000000000cfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  from: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the owner's call to setLists succeeds at the block
  is: 0x
  for:
  - notes
- id: new-before
  code: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  is: empty
  at: 6016251
  says: the latest EvaUSD deployment named in the notes did not exist in block 6,016,251
  for:
  - notes
- id: new-after
  code: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  is: contract
  at: 6016252
  says: it exists from block 6,016,252
  for:
  - notes
- id: new-owner
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: owner()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the later deployment has the same owner
  for:
  - notes
- id: new-list
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the later deployment asks the same moderator list
  for:
  - notes
- id: new-supply
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: totalSupply()(uint256)
  is: 15875
  says: 158.75 EvaUSD exist at the later deployment
  for:
  - notes
- id: new-fees
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: comissionList()(address)
  is: '0x672f0c90f688e1309ad9e88ccd82a33154a39613'
  says: the later deployment asks another commission list
  for:
  - notes
- id: owner-mod
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: true
  says: the owner, which holds tokens, is itself on the moderator list
  for:
  - what
- id: fee-line-t
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  file: EvaCurrency.sol
  line: 520
  has: balances[staker] = balances[staker].add(fee);
  says: transferOnBehalf credits its fee to staker
  for:
  - what
  - justification

- id: fee-line-w
  source: '0x38b40c780e241ce57d627225d59d4b428c39120f'
  file: EvaCurrency.sol
  line: 542
  has: balances[staker] = balances[staker].add(fee);
  says: withdrawOnBehalf credits its fee to staker
  for:
  - what
  - justification

- id: fee-w-usd
  call: '0x432aa788df5f131fc4da26340ca3cd654fe606db'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - 'Payeer_USD_USD'
  - '401'
  is: 0
  says: withdrawOnBehalf charges 0 on Payeer_USD_USD at the block
  for:
  - what
  - justification

- id: fee-w-eur
  call: '0x432aa788df5f131fc4da26340ca3cd654fe606db'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - 'Payeer_EUR_EUR'
  - '401'
  is: 0
  says: withdrawOnBehalf charges 0 on Payeer_EUR_EUR at the block
  for:
  - what
  - justification

- id: fee-w-pm
  call: '0x432aa788df5f131fc4da26340ca3cd654fe606db'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - 'PerfectMoney_USD_USD'
  - '401'
  is: 0
  says: withdrawOnBehalf charges 0 on PerfectMoney_USD_USD at the block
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
- who: r-38b40c78, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: false for a holder that is itself a moderator. The owner is one (listed, 7.08 EvaUSD):
    it can send its own signed call, so its account can vouch there. Limit the sentence to a holder that is not
    a moderator, and back it with a check that the owner is on the list. (the card was edited after this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The first EvaUSD copy, 36.90 EvaUSD: holders sign, only a listed moderator sends, and the direct
    transfer works: PQ-19, INFORMATIONAL, liveness, no-vouch for holders off the list. The owner holds tokens and
    is itself a moderator, so it could send its own signed call. The copy looks idle, but every call still runs,
    so it is not a retired copy. Shown with simulated signed calls; no real one was found. Mine after the refuter''s
    objection: the card is about holders who are not moderators.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. The first EvaUSD copy, 36.90 EvaUSD: holders sign, only a listed moderator sends, and the direct transfer works: PQ-19, INFORMATIONAL, liveness, no-vou"
  claims: "109578174fc87b108eab7ce9753b5d9a045052bbafb9e86018e0f70d72ac7690"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "242be614221b2563ea7a6d8bebd35cfe57632cd31800dbb37075c92a84b9682c"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends and earns nothing: both paths pay 0 commission.; checks re-ran on the node at the block"
  claims: "54d5808e753c885414772294c500311ad80f8f8ff443c541eec042de3f8eb2b2"
related: []
---

## What happens

Listed moderators can send transfers and withdrawals that EvaUSD holders sign; this path is open. transferOnBehalf and withdrawOnBehalf pay 0 commission at the block on the systems checked, so the sender earns nothing and no-vouch stays. Its own direct transfer still works.

## Evidence

- [transferOnBehalf and withdrawOnBehalf](https://etherscan.io/address/0x38b40c780e241ce57d627225d59d4b428c39120f#code) debit the address ecrecover returns, and accept calls from listed moderators only.
- [The moderator list was set](https://etherscan.io/tx/0xd07f192319e256d4773bbb04b357c71ea452fd6a1683d0450373c6184f5c3986) in July 2018. In a test, a signed transfer passes when a listed moderator sends it and reverts from its unlisted signer.
- [transfer](https://etherscan.io/address/0x38b40c780e241ce57d627225d59d4b428c39120f#code) moves the caller's own tokens with no signature; burn destroys them but names no payment system.

## Reviewer notes

### Mechanism

transferOnBehalf (lines 506-526) and withdrawOnBehalf (529-548) hash the call's values with this address, recover the holder with ecrecover and debit that address. Neither compares it with a named user. Both carry onlyModer (500-503), which asks moderList.onList(msg.sender). With real code at the holder the recovery is empty and reads as the zero address, which holds nothing at the block, so a positive amount fails the balance check (513, 536). transferOnBehalf takes fee = comissionList.calcTransfer(_amount), which returns 0 at the block (transfer stat and perc are 0; check fee-t) and withdrawOnBehalf takes fee = comissionList.calcWidthraw(_paySystem, _amount), which returns 0 on Payeer_USD_USD, Payeer_EUR_EUR and PerfectMoney_USD_USD (checks fee-w-usd, fee-w-eur, fee-w-pm). A moderator sends and earns nothing on either path; under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. Direct path: transfer (330-332, 195-203) debits msg.sender; the owner can pause it, and it is not paused at the block. The withdrawal has no exact direct twin: burn (224-226) takes no payment system. A holder can transfer to another account of its own that still signs, and withdraw from there. State: open. With a test balance written for a test key, that key's signed transfer and withdrawal pass at the block from a listed moderator. No signed call by a real holder was found here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a retired copy: it looks idle (supply and the three balances are those of block 5,980,803, 17 July 2018), and the same owner made later EvaUSD contracts, the latest found 0x4643f2a2e868d4110b8122b50b505fc4975ce68c in block 6,016,252, on the same moderator list. But nothing here reverts or is switched off: moderators are still accepted, holders have balances, transfer and burn succeed. Whether the team still serves this copy is not known.
- Ruled out: an ERC-1271 or code-size branch: neither signed function has one.
- Stays no-vouch: both paths pay 0 commission at the block (checks fee-t, fee-w, fee-w-usd, fee-w-eur).
- Ruled out: a third party losing: the signature is checked in the call that uses it, and a refused call moves nothing.
- Ruled out: a fixed gas amount: ecrecover is called directly, with the remaining gas.
- Ruled out: a closed path: both lists answer, and the owner can replace them (setLists, 495-498; its call succeeds at the block).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
- 2026-12-24: lead ruling on #4967: transferOnBehalf and withdrawOnBehalf pay 0 commission at the block; stays no-vouch.
