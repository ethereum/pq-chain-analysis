---
id: evacurrency-ee1abb02-signed-shortcut-lost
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
  address: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  name: EvaCurrency
  code: verified
  code_url: https://etherscan.io/address/0xee1abb02129bcf77b165e0d8679239aa4225ebd2#code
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
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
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
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  line: 506
  has: onlyModer public returns (bool success)
  says: transferOnBehalf can be sent only by an account on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: w-gate
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  line: 529
  has: onlyModer public returns (bool success)
  says: withdrawOnBehalf can be sent only by an account on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: t-rec
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  line: 510
  has: address sender = ecrecover(hash, _v, _r, _s);
  says: transferOnBehalf recovers the holder with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: t-debit
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  line: 518
  has: balances[sender] = balances[sender].sub(_amount);
  says: the signed transfer debits the recovered address
  for:
  - evidence-1
  - whose
- id: w-rec
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  line: 533
  has: address sender = ecrecover(hash, _v, _r, _s);
  says: withdrawOnBehalf recovers the holder with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w-debit
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  line: 541
  has: balances[sender] = balances[sender].sub(_amount);
  says: the signed withdrawal debits the recovered address
  for:
  - evidence-1
  - whose
- id: need-bal
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  line: 513
  has: require(_amount <= balances[sender]);
  says: a signed transfer above the recovered address's balance is refused
  for:
  - what
- id: need-bal-w
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  line: 536
  has: require(_amount <= balances[sender]);
  says: a signed withdrawal above the recovered address's balance is refused
  for:
  - what
- id: zero
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address, which an empty recovery reads as, holds no EvaUSD
  for:
  - what
- id: direct
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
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
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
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
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  - 994
  is: true
  says: the holder can transfer its whole balance by its own call at the block
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: unpaused
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: paused()(bool)
  is: false
  says: direct transfers are not paused
  for:
  - what
- id: burn
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  lines:
  - 224
  - 226
  has: _burn(msg.sender, _value);
  says: burn destroys the caller's own tokens and takes only an amount, no payment system
  for:
  - evidence-3
- id: burn-now
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  data: '0x42966c6800000000000000000000000000000000000000000000000000000000000003e2'
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 0x
  says: the holder's own burn of its whole balance succeeds at the block
  for:
  - evidence-3
- id: name
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: name()(string)
  is: EvaUSD
  says: the token is named EvaUSD at the block
  for:
  - what
- id: list
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the moderator list the contract asks
  for:
  - what
- id: op-on
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x07cdb222f9514cc8b9d174563d9e0c54e517bcfb'
  is: true
  says: the account that sent the token issue of block 5,981,012 is still a moderator
  for:
  - evidence-2
  - what
- id: owner-on
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: true
  says: the owner is a moderator too
  for:
  - notes
- id: holder-off
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: false
  says: the holder other than the owner is not a moderator
  for:
  - what
- id: fees
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: comissionList()(address)
  is: '0xce19273440ded5afc313373621e5b331c1ffc8d8'
  says: the commission list the signed paths ask
  for:
  - what
- id: fee-t
  call: '0xce19273440ded5afc313373621e5b331c1ffc8d8'
  fn: calcTransfer(uint256)(uint256)
  args:
  - 994
  is: 0
  says: calcTransfer charges 0 on a 9.94 transfer at the block
  for:
  - what
  - justification

- id: fee-w
  call: '0xce19273440ded5afc313373621e5b331c1ffc8d8'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - PerfectMoney_USD_USD
  - 994
  is: 0
  says: calcWidthraw charges 0 on PerfectMoney_USD_USD at the block
  for:
  - what
  - justification

- id: t-open
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  data: '0x3165b26e00000000000000000000000048d7d2fbcc8d0d4e994e5c57e4afaa6d74961add00000000000000000000000000000000000000000000000000000000000001f40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b6efebabfe0188dbbb8ba7b480472a1ce36adab962d3ec651225de191855868ff47d9189a369623777fbc9e5bccdcf37c5ec368615cadb099c10cd857104b38e3'
  from: '0x07cdb222f9514cc8b9d174563d9e0c54e517bcfb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xee1abb02129bcf77b165e0d8679239aa4225ebd2':
      stateDiff:
        '0x29494a5dd10a8386c80b6d2522659d90ca39a852d33ee2e904b764857a20a7f5': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: a transfer of 5.00 EvaUSD signed by a test account, given a balance of 10.00 for this run, passes at the
    block when the moderator sends it
  for:
  - evidence-2
  - what
- id: w-open
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  data: '0xdb78f5ef00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c3f106aa120afa8634824783d70308bed07fdd01dd1da233cdc6218411f1cc0a85b1a2de44ddff364dc32aa7a1a9a390183eb2957fe5cf9bcc12ae033964f952c0000000000000000000000000000000000000000000000000000000000000014506572666563744d6f6e65795f5553445f555344000000000000000000000000'
  from: '0x07cdb222f9514cc8b9d174563d9e0c54e517bcfb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  override:
    '0xee1abb02129bcf77b165e0d8679239aa4225ebd2':
      stateDiff:
        '0x29494a5dd10a8386c80b6d2522659d90ca39a852d33ee2e904b764857a20a7f5': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: a withdrawal of 5.00 EvaUSD signed by the same test account, with the same assumed balance, passes at the
    block when the moderator sends it
  for:
  - action
  - evidence-2
  - what
- id: t-empty
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  data: '0x3165b26e00000000000000000000000048d7d2fbcc8d0d4e994e5c57e4afaa6d74961add00000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000006efebabfe0188dbbb8ba7b480472a1ce36adab962d3ec651225de191855868ff47d9189a369623777fbc9e5bccdcf37c5ec368615cadb099c10cd857104b38e3'
  from: '0x07cdb222f9514cc8b9d174563d9e0c54e517bcfb'
  reverts: true
  override:
    '0xee1abb02129bcf77b165e0d8679239aa4225ebd2':
      stateDiff:
        '0x29494a5dd10a8386c80b6d2522659d90ca39a852d33ee2e904b764857a20a7f5': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: the same transfer reverts when the recovery returns nothing (an invalid v), as for a signer with real code
  for:
  - justification
  - what
- id: w-empty
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  data: '0xdb78f5ef00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000003f106aa120afa8634824783d70308bed07fdd01dd1da233cdc6218411f1cc0a85b1a2de44ddff364dc32aa7a1a9a390183eb2957fe5cf9bcc12ae033964f952c0000000000000000000000000000000000000000000000000000000000000014506572666563744d6f6e65795f5553445f555344000000000000000000000000'
  from: '0x07cdb222f9514cc8b9d174563d9e0c54e517bcfb'
  reverts: true
  override:
    '0xee1abb02129bcf77b165e0d8679239aa4225ebd2':
      stateDiff:
        '0x29494a5dd10a8386c80b6d2522659d90ca39a852d33ee2e904b764857a20a7f5': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: the same withdrawal reverts when the recovery returns nothing
  for:
  - action
  - justification
  - what
- id: t-self
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  data: '0x3165b26e00000000000000000000000048d7d2fbcc8d0d4e994e5c57e4afaa6d74961add00000000000000000000000000000000000000000000000000000000000001f40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b6efebabfe0188dbbb8ba7b480472a1ce36adab962d3ec651225de191855868ff47d9189a369623777fbc9e5bccdcf37c5ec368615cadb099c10cd857104b38e3'
  from: '0x33eae8aaee76328771c193662bb025c6e93cbdca'
  reverts: true
  override:
    '0xee1abb02129bcf77b165e0d8679239aa4225ebd2':
      stateDiff:
        '0x29494a5dd10a8386c80b6d2522659d90ca39a852d33ee2e904b764857a20a7f5': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: the same transfer reverts when the account that signed it sends it, because it is not on the list
  for:
  - what
- id: w-self
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  data: '0xdb78f5ef00000000000000000000000000000000000000000000000000000000000001f400000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c3f106aa120afa8634824783d70308bed07fdd01dd1da233cdc6218411f1cc0a85b1a2de44ddff364dc32aa7a1a9a390183eb2957fe5cf9bcc12ae033964f952c0000000000000000000000000000000000000000000000000000000000000014506572666563744d6f6e65795f5553445f555344000000000000000000000000'
  from: '0x33eae8aaee76328771c193662bb025c6e93cbdca'
  reverts: true
  override:
    '0xee1abb02129bcf77b165e0d8679239aa4225ebd2':
      stateDiff:
        '0x29494a5dd10a8386c80b6d2522659d90ca39a852d33ee2e904b764857a20a7f5': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: the same withdrawal reverts when the account that signed it sends it
  for:
  - what
- id: t-other
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  data: '0x3165b26e00000000000000000000000048d7d2fbcc8d0d4e994e5c57e4afaa6d74961add00000000000000000000000000000000000000000000000000000000000001f40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b6efebabfe0188dbbb8ba7b480472a1ce36adab962d3ec651225de191855868ff47d9189a369623777fbc9e5bccdcf37c5ec368615cadb099c10cd857104b38e3'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  override:
    '0xee1abb02129bcf77b165e0d8679239aa4225ebd2':
      stateDiff:
        '0x29494a5dd10a8386c80b6d2522659d90ca39a852d33ee2e904b764857a20a7f5': '0x00000000000000000000000000000000000000000000000000000000000003e8'
  says: the same transfer reverts when an unrelated account sends it
  for:
  - what
- id: u-bal
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 994
  says: one account other than the owner holds 9.94 EvaUSD
  for:
  - whose
- id: o-bal
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 1466
  says: the owner holds 14.66 EvaUSD
  for:
  - whose
- id: supply
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: totalSupply()(uint256)
  is: 2460
  says: 24.60 EvaUSD exist at the block (two decimals), all of it with these two accounts
  for:
  - whose
- id: h-sent
  nonce: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 0
  says: the holder other than the owner has sent no transaction at the block
  for:
  - notes
- id: tx
  tx: '0x31876731db066faf550d69daff58cbe1d43aa4d5e062c0772591a61a92edea6c'
  to: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  ok: true
  says: the token issue of block 5,981,012, sent by a moderator
  for:
  - evidence-2
- id: sup-before
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: totalSupply()(uint256)
  is: 1230
  says: the supply was 12.30 one block before that transaction
  at: 5981011
  for:
  - evidence-2
- id: sup-after
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: totalSupply()(uint256)
  is: 2460
  says: the supply was 24.60 after it, as at the block
  at: 5981012
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: staker
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: staker()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the commissions go to the owner
  for:
  - notes
  - what
  - justification

- id: setlists
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  lines:
  - 495
  - 498
  has: moderList = _moderList;
  says: the owner can replace the moderator list and the commission list
  for:
  - notes
- id: owner
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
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
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  data: '0x5393d71a000000000000000000000000ce19273440ded5afc313373621e5b331c1ffc8d8000000000000000000000000cfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  from: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 0x
  says: the owner's call to setLists succeeds at the block
  for:
  - notes
- id: fees-before
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: comissionList()(address)
  is: '0x432aa788df5f131fc4da26340ca3cd654fe606db'
  says: the commission list was another one until block 5,980,997
  at: 5980996
  for:
  - notes
- id: fees-after
  call: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  fn: comissionList()(address)
  is: '0xce19273440ded5afc313373621e5b331c1ffc8d8'
  says: the present commission list is set from block 5,980,997
  at: 5980997
  for:
  - notes
- id: n1-before
  code: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  is: empty
  at: 5981113
  says: the next EvaUSD contract named in the notes did not exist in block 5,981,113
  for:
  - notes
- id: n1-after
  code: '0x69045c7b87ee35aee4f21deccba945d8822e7be4'
  is: contract
  at: 5981114
  says: it exists from block 5,981,114, 102 blocks after the last token issue known here
  for:
  - notes
- id: n-before
  code: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  is: empty
  at: 6016251
  says: the latest EvaUSD contract named in the notes did not exist in block 6,016,251
  for:
  - notes
- id: n-after
  code: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  is: contract
  at: 6016252
  says: it exists from block 6,016,252
  for:
  - notes
- id: n-owner
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: owner()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the latest contract has the same owner
  for:
  - notes
- id: n-list
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the latest contract uses the same moderator list
  for:
  - notes
- id: n-supply
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: totalSupply()(uint256)
  is: 15875
  says: the latest contract has the larger supply, 158.75 EvaUSD
  for:
  - notes
- id: fee-line-t
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  line: 520
  has: balances[staker] = balances[staker].add(fee);
  says: transferOnBehalf credits its fee to staker
  for:
  - what
  - justification

- id: fee-line-w
  source: '0xee1abb02129bcf77b165e0d8679239aa4225ebd2'
  file: EvaCurrency.sol
  line: 542
  has: balances[staker] = balances[staker].add(fee);
  says: withdrawOnBehalf credits its fee to staker
  for:
  - what
  - justification

- id: fee-w-usd
  call: '0xce19273440ded5afc313373621e5b331c1ffc8d8'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - 'Payeer_USD_USD'
  - '994'
  is: 0
  says: withdrawOnBehalf charges 0 on Payeer_USD_USD at the block
  for:
  - what
  - justification

- id: fee-w-eur
  call: '0xce19273440ded5afc313373621e5b331c1ffc8d8'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - 'Payeer_EUR_EUR'
  - '994'
  is: 0
  says: withdrawOnBehalf charges 0 on Payeer_EUR_EUR at the block
  for:
  - what
  - justification

- id: fee-w-pm
  call: '0xce19273440ded5afc313373621e5b331c1ffc8d8'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - 'PerfectMoney_USD_USD'
  - '994'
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
- who: r-ee1abb02, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: notes (the says lines of u-nonce and o-nonce): they claim that no signed call of these accounts
    was ever accepted, and the reads do not show that. Remove both checks and every sentence about past use that
    rests on them, or say that past use of the signed calls is not established. (the card was edited after this
    answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An EvaUSD copy, 24.60 EvaUSD: holders sign, only a listed moderator sends, and the direct transfer
    works: PQ-19, INFORMATIONAL, liveness, no-vouch for holders off the list. The owner holds tokens and is itself
    a moderator, so it could send its own signed call. The copy looks idle, but every call still runs, so it is
    not a retired copy. Shown with simulated signed calls. Mine after the refuter''s objection: two checks said
    that no signed call was ever accepted here, which they do not show; they are gone, and the notes say that it
    was not established. The title names holders who are not moderators.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. An EvaUSD copy, 24.60 EvaUSD: holders sign, only a listed moderator sends, and the direct transfer works: PQ-19, INFORMATIONAL, liveness, no-vouch for"
  claims: "90b190fc462393ce95f05a24dcc03b0ee5b1e686c1c915ef265fc073101d32c2"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "9540ae8b4509a73b336f2928fa4c4ed1f4424d262ddc05a7d71c8fc57aea3122"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends and earns nothing: both paths pay 0 commission.; checks re-ran on the node at the block"
  claims: "74f84495f2ebb8ca3a4d833d4db6bbfbaae0a3aaea74c88ae901337dbde4b626"
related: []
---

## What happens

Listed moderators can send transfers and withdrawals that EvaUSD holders sign; this path is open. transferOnBehalf and withdrawOnBehalf pay 0 commission at the block on the systems checked, so the sender earns nothing and no-vouch stays. Its own direct transfer still works.

## Evidence

- [transferOnBehalf and withdrawOnBehalf](https://etherscan.io/address/0xee1abb02129bcf77b165e0d8679239aa4225ebd2#code) debit the address ecrecover returns, and accept calls from listed moderators only.
- [This token issue](https://etherscan.io/tx/0x31876731db066faf550d69daff58cbe1d43aa4d5e062c0772591a61a92edea6c) was sent by an account that is still a moderator; simulated signed calls pass when it sends them.
- [transfer](https://etherscan.io/address/0xee1abb02129bcf77b165e0d8679239aa4225ebd2#code) moves the caller's own tokens with no signature; burn destroys them but names no payment system.

## Reviewer notes

### Mechanism

transferOnBehalf (lines 506-526) and withdrawOnBehalf (529-548) hash the call's values with this address, recover the holder with ecrecover and debit that address; neither compares it with a named user. Both carry onlyModer (500-503), which asks moderList.onList(msg.sender). With real code at the holder the recovery is empty and reads as the zero address, which holds nothing at the block, so a positive amount fails the balance check (513, 536). transferOnBehalf takes fee = comissionList.calcTransfer(_amount), which returns 0 at the block (transfer stat and perc are 0; check fee-t) and withdrawOnBehalf takes fee = comissionList.calcWidthraw(_paySystem, _amount), which returns 0 on Payeer_USD_USD, Payeer_EUR_EUR and PerfectMoney_USD_USD (checks fee-w-usd, fee-w-eur, fee-w-pm). A moderator sends and earns nothing on either path; under the owner's sender ruling it is a set party that loses nothing if the check fails, so no-vouch stays. Direct path: transfer (330-332, 195-203) debits msg.sender; the owner can pause it, and it is not paused at the block. The withdrawal has no exact direct twin: burn (224-226) takes no payment system. A holder can transfer to another account of its own that still signs, and withdraw from there. State: two accounts hold the whole supply, the owner (14.66) and one other (9.94), which is off the list. Whether a signed call was ever sent here was not established. The signed test calls use a test account given 10.00 EvaUSD for the run only; nothing else was replaced.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a retired copy: the same owner made more EvaUSD contracts later on the same moderator list, and the supply here is unchanged since block 5,981,012; but signed calls, transfer and burn pass, and the list still names the moderator. Whether the team still serves it is not known.
- Ruled out: the signer sending the call itself: the holder other than the owner is not a moderator and its own call reverts; the owner is a moderator, so it could send its own call.
- Ruled out: a third party losing: the signature is checked in the call that uses it, and a refused call moves nothing.
- Ruled out: an ERC-1271 or code-size branch: neither signed function has one, and the ERC-1271 selector is absent from the code.
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards the remaining gas.
- Ruled out: a closed path: the commission list set in block 5,980,997 pays no commission, and the owner can replace both lists (setLists, 495-498).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
- 2026-12-24: lead ruling on #4967: transferOnBehalf and withdrawOnBehalf pay 0 commission at the block; stays no-vouch.
