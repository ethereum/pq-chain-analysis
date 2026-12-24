---
id: evacurrency-6d60df5e-signed-shortcut-lost
format: 2
title: EvaUSD holders who are not moderators lose signed calls if they migrate
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; a moderator sends, and on the fee-free withdrawal path it earns nothing."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  name: EvaCurrency
  code: verified
  code_url: https://etherscan.io/address/0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760#code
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
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  lines:
  - 499
  - 502
  has: require(moderList.onList(msg.sender));
  says: onlyModer refuses a sender that is not on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: t-gate
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  line: 505
  has: onlyModer public returns (bool success)
  says: transferOnBehalf can be sent only by an account on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: w-gate
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  line: 528
  has: onlyModer public returns (bool success)
  says: withdrawOnBehalf can be sent only by an account on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: t-rec
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  lines:
  - 508
  - 517
  has: address sender = ecrecover(hash, _v, _r, _s);
  says: transferOnBehalf recovers the holder with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: t-debit
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  line: 517
  has: balances[sender] = balances[sender].sub(_amount);
  says: the signed transfer debits the recovered address
  for:
  - evidence-1
  - whose
- id: w-rec
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  lines:
  - 531
  - 542
  has: address sender = ecrecover(hash, _v, _r, _s);
  says: withdrawOnBehalf recovers the holder with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w-debit
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  line: 540
  has: balances[sender] = balances[sender].sub(_amount);
  says: the signed withdrawal debits the recovered address
  for:
  - evidence-1
  - whose
- id: need-bal
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  line: 512
  has: require(_amount <= balances[sender]);
  says: a signed transfer above the recovered address's balance is refused
  for:
  - what
- id: need-bal-w
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  line: 535
  has: require(_amount <= balances[sender]);
  says: a signed withdrawal above the recovered address's balance is refused
  for:
  - what
- id: zero
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address, which an empty recovery reads as, holds no EvaUSD
  for:
  - what
- id: direct
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  lines:
  - 329
  - 331
  has: return super.transfer(_to, _value);
  says: transfer is a direct call with no signature, open while the token is not paused
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-debit
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  lines:
  - 194
  - 202
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer debits the caller itself
  for:
  - evidence-3
  - justification
  - what
- id: direct-now
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  - 99
  is: true
  says: the last signer found can transfer its whole balance by its own call at the block
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: unpaused
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: paused()(bool)
  is: false
  says: direct transfers are not paused
  for:
  - what
- id: burn
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  lines:
  - 223
  - 225
  has: _burn(msg.sender, _value);
  says: burn destroys the caller's own tokens and takes only an amount, no payment system
  for:
  - evidence-3
- id: burn-now
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  data: '0x42966c680000000000000000000000000000000000000000000000000000000000000063'
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 0x
  says: a holder's own burn succeeds at the block
  for:
  - evidence-3
- id: name
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: name()(string)
  is: EvaUSD
  says: the token is named EvaUSD at the block
  for:
  - what
- id: list
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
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
  says: the account that sent the last signed transfer found is still a moderator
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
- id: fees
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: comissionList()(address)
  is: '0x672f0c90f688e1309ad9e88ccd82a33154a39613'
  says: the commission list the signed paths ask
  for:
  - what
- id: fee-live
  call: '0x672f0c90f688e1309ad9e88ccd82a33154a39613'
  fn: calcTransfer(uint256)(uint256)
  args:
  - 401
  is: 100
  says: calcTransfer charges 1.00 EvaUSD on a 4.01 transfer, paid to staker
  for:
  - what
  - justification

- id: open-now
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  data: '0xdb78f5ef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b8902bae145e8b2682fcdfc7bd26e5b6e6ccc2ec2865c287a069be3181448ebcd7564758c18ed85aded1cda8ce7492526b8124b94b359e47a725f5952ad11c9d00000000000000000000000000000000000000000000000000000000000000000'
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a zero-amount signed withdrawal gets past the moderator check at the block when the moderator sends it
  for:
  - what
- id: open-other
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  data: '0xdb78f5ef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001b8902bae145e8b2682fcdfc7bd26e5b6e6ccc2ec2865c287a069be3181448ebcd7564758c18ed85aded1cda8ce7492526b8124b94b359e47a725f5952ad11c9d00000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: the same signed withdrawal reverts at the block when an account off the list sends it
  for:
  - what
- id: u-bal
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: balanceOf(address)(uint256)
  args:
  - '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  is: 99
  says: the holder that signed still holds 0.99 EvaUSD
  for:
  - whose
- id: r-bal
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7c225cbeddea1a4e03145fa776b11a6a6a0210d8'
  is: 1595
  says: the holder that received that transfer holds 15.95 EvaUSD
  for:
  - whose
- id: supply
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: totalSupply()(uint256)
  is: 3753
  says: 37.53 EvaUSD exist at the block (two decimals)
  for:
  - whose
- id: staker-bal
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 1164
  says: the owner, which also receives the commissions, holds 11.64 of them
  for:
  - whose
- id: staker
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: staker()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the commissions go to the owner
  for:
  - notes
  - what
  - justification

- id: tx
  tx: '0x19b81d506b2d6476e4b41f1ad3ca71640abbf3dcc221d4112bae2524ac07d483'
  to: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  ok: true
  says: a moderator's transaction that carried out a holder's signed transfer
  for:
  - evidence-2
- id: replay-op
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  data: '0x3165b26e0000000000000000000000007c225cbeddea1a4e03145fa776b11a6a6a0210d80000000000000000000000000000000000000000000000000000000000000191000000000000000000000000000000000000000000000000000000005b557560000000000000000000000000000000000000000000000000000000000000001b47979969e73dfef8e99e0e5e8a4f2d7b748877f7f8ae403ca40c3eabd3b9302e3c28bbfb8f26bad9d23709cf85eff372583a1c81c224788024633975c9bf9b72'
  from: '0xfa4b1109bf1d4aa9c4ea7d9bafd99fcee257ec4f'
  at: 6014391
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that signed transfer passes one block earlier when the moderator sends it
  for:
  - evidence-2
  - what
- id: replay-holder
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  data: '0x3165b26e0000000000000000000000007c225cbeddea1a4e03145fa776b11a6a6a0210d80000000000000000000000000000000000000000000000000000000000000191000000000000000000000000000000000000000000000000000000005b557560000000000000000000000000000000000000000000000000000000000000001b47979969e73dfef8e99e0e5e8a4f2d7b748877f7f8ae403ca40c3eabd3b9302e3c28bbfb8f26bad9d23709cf85eff372583a1c81c224788024633975c9bf9b72'
  from: '0x84a95a6acb6dffc38d21848e786b706a9d6d6ec5'
  at: 6014391
  reverts: true
  says: the same call reverts when the holder that signed it sends it
  for:
  - evidence-2
  - what
- id: replay-other
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  data: '0x3165b26e0000000000000000000000007c225cbeddea1a4e03145fa776b11a6a6a0210d80000000000000000000000000000000000000000000000000000000000000191000000000000000000000000000000000000000000000000000000005b557560000000000000000000000000000000000000000000000000000000000000001b47979969e73dfef8e99e0e5e8a4f2d7b748877f7f8ae403ca40c3eabd3b9302e3c28bbfb8f26bad9d23709cf85eff372583a1c81c224788024633975c9bf9b72'
  from: '0x000000000000000000000000000000000000beef'
  at: 6014391
  reverts: true
  says: the same call reverts when an unrelated account sends it
  for:
  - notes
- id: no-1271
  bytecode: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: setlists
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  lines:
  - 494
  - 497
  has: moderList = _moderList;
  says: the owner can replace the moderator list and the commission list
  for:
  - notes
- id: owner
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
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
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  data: '0x5393d71a000000000000000000000000672f0c90f688e1309ad9e88ccd82a33154a39613000000000000000000000000cfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  from: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 0x
  says: the owner's call to setLists succeeds at the block
  for:
  - notes
- id: later
  code: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  is: empty
  at: 6014392
  says: the other EvaUSD deployment named in the notes did not exist yet when the last signed transfer found here
    was sent
  for:
  - notes
- id: supply-then
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: totalSupply()(uint256)
  is: 3753
  says: the supply was the same in block 6,016,252
  at: 6016252
  for:
  - notes
- id: new-before
  code: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  is: empty
  at: 6016251
  says: the other EvaUSD contract did not exist in block 6,016,251
  for:
  - notes
- id: new-after
  code: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  is: contract
  at: 6016252
  says: it exists from block 6,016,252, 1,860 blocks after the last signed transfer here
  for:
  - notes
- id: new-owner
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: owner()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the newer contract has the same owner
  for:
  - notes
- id: new-list
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the newer contract uses the same moderator list
  for:
  - notes
- id: new-supply
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: totalSupply()(uint256)
  is: 15875
  says: the newer contract holds the larger supply, 158.75 EvaUSD
  for:
  - notes
- id: now-owner
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: balanceOf(address)(uint256)
  is: 1164
  says: balance of the owner at the block
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  for:
  - notes
- id: then-owner
  call: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  fn: balanceOf(address)(uint256)
  is: 1164
  says: the same balance in block 6,016,252, when the newer EvaUSD contract was created
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  at: 6016252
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
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  line: 519
  has: balances[staker] = balances[staker].add(fee);
  says: transferOnBehalf credits its fee to staker
  for:
  - what
  - justification

- id: fee-line-w
  source: '0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760'
  file: EvaCurrency.sol
  line: 541
  has: balances[staker] = balances[staker].add(fee);
  says: withdrawOnBehalf credits its fee to staker
  for:
  - what
  - justification

- id: fee-w-usd
  call: '0x672f0c90f688e1309ad9e88ccd82a33154a39613'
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
  call: '0x672f0c90f688e1309ad9e88ccd82a33154a39613'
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
  call: '0x672f0c90f688e1309ad9e88ccd82a33154a39613'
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
- who: r-6d60df5e, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: open but dormant, not in current use. Last signed transfer: block 6,014,392; no signed
    withdrawal in the logs from creation to block 6,016,400; no balance differs since the same owner''s newer EvaUSD
    (0x4643f2a2) appeared in block 6,016,252. Say: ''Listed moderators can send transfers and withdrawals that EvaUSD
    holders sign. This path is open but dormant. A holder whose account takes real code no longer recovers and cannot
    vouch in that call, so it is refused. Its own direct transfer stil (the card was edited after this answer)'
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: An EvaUSD copy, 37.53 EvaUSD: holders sign, only a listed moderator sends, and the direct transfer
    works: PQ-19, INFORMATIONAL, liveness, no-vouch for holders off the list. The owner holds tokens and is itself
    a moderator, so it could send its own signed call. The copy looks idle, but every call still runs, so it is
    not a retired copy. Mine after the refuter''s objections: ''can send'', since a newer deployment exists from
    block 6,016,252; the notes name it; the zero-amount check claims only the open moderator gate; the title names
    holders who are not moderators. The row''s note forgot the token''s two decimals and counted five signed transfers
    where the refuter''s logs show two.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. An EvaUSD copy, 37.53 EvaUSD: holders sign, only a listed moderator sends, and the direct transfer works: PQ-19, INFORMATIONAL, liveness, no-vouch for"
  claims: "5e7e420725064dedbb7d7051ee5e257528a0fdda8a37c7c433532abe39486d83"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "46f107b39efde14598ab3b3f0550083387015b356fac023e48dd65703d623cd7"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends, and on the fee-free withdrawal path it earns nothing.; checks re-ran on the node at the block"
  claims: "c8bb4f3c2e580be3d5205405289700308c07bd6a79157c223e02d4803a78ee06"
related: []
---

## What happens

Listed moderators can send transfers and withdrawals that EvaUSD holders sign; this path is open. transferOnBehalf pays a 1.00 EvaUSD fee to staker; withdrawOnBehalf pays 0 on the payment systems checked, so the sender earns nothing on that path and no-vouch stays. Its direct transfer still works.

## Evidence

- [transferOnBehalf and withdrawOnBehalf](https://etherscan.io/address/0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760#code) debit the address ecrecover returns, and accept calls from listed moderators only.
- [A signed transfer](https://etherscan.io/tx/0x19b81d506b2d6476e4b41f1ad3ca71640abbf3dcc221d4112bae2524ac07d483) was sent by a moderator; the same call reverts when its signer sends it.
- [transfer](https://etherscan.io/address/0x6d60df5e12fcffb5c675f7dcf810e329d7d5a760#code) moves the caller's own tokens with no signature; burn destroys them but names no payment system.

## Reviewer notes

### Mechanism

transferOnBehalf (lines 505-525) and withdrawOnBehalf (528-547) hash the call's values with this address, recover the holder with ecrecover and debit that address. Neither compares it with a named user. Both carry onlyModer (499-502), which asks moderList.onList(msg.sender). With real code at the holder the recovery is empty and reads as the zero address, which holds nothing at the block, so a positive amount fails the balance check (512, 535). transferOnBehalf takes fee = comissionList.calcTransfer(_amount), a flat 1.00 EvaUSD at the block (check fee-live; fee-line-t), which goes to staker, the owner's side (check staker). withdrawOnBehalf takes fee = comissionList.calcWidthraw(_paySystem, _amount), which returns 0 on Payeer_USD_USD, Payeer_EUR_EUR and PerfectMoney_USD_USD at the block (checks fee-w-usd, fee-w-eur, fee-w-pm): on that path the moderator earns nothing, so no-vouch stays under the owner's sender ruling. Direct path: transfer (329-331, 194-202) debits msg.sender; the owner can pause it, and it is not paused at the block. The withdrawal has no exact direct twin: burn (223-225) destroys the caller's tokens but takes no payment system. A holder can transfer to another account of its own that still signs, and withdraw from there. State: the sender of the signed transfer of block 6,014,392 (23 July 2018) is still a moderator, and a zero-amount signed withdrawal gets past the moderator check at the block when that moderator sends it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a retired copy: the same owner made another EvaUSD (0x4643f2a2) 1,860 blocks later, on the same moderator list, and the supply here has not changed; but the moderator is still listed, the token is not paused and transfer and burn succeed. Whether the team still serves it is not known.
- Ruled out: an ERC-1271 or code-size branch: neither signed function has one, and the ERC-1271 selector is absent from the code.
- Stays no-vouch: transferOnBehalf pays a 1.00 EvaUSD fee to staker; withdrawOnBehalf pays 0 on the payment systems checked (fee-w-usd, fee-w-eur, fee-w-pm).
- Ruled out: a third party losing: the signature is checked in the call that uses it, and a refused call moves nothing.
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards the remaining gas.
- Ruled out: a closed path: both lists answer, and the owner can replace them (setLists, 494-497; its call succeeds at the block).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
- 2026-12-24: lead ruling on #4967: transferOnBehalf pays a 1.00 EvaUSD fee to staker; withdrawOnBehalf pays 0 on the payment systems checked; stays no-vouch on that path.
