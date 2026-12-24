---
id: evacurrency-4643f2a2-signed-shortcut-lost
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
  address: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  name: EvaCurrency
  code: verified
  code_url: https://etherscan.io/address/0x4643f2a2e868d4110b8122b50b505fc4975ce68c#code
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
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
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
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  line: 505
  has: onlyModer public returns (bool success)
  says: transferOnBehalf can be sent only by an account on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: w-gate
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  line: 528
  has: onlyModer public returns (bool success)
  says: withdrawOnBehalf can be sent only by an account on the moderator list
  for:
  - evidence-1
  - what
  - justification

- id: t-rec
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  lines:
  - 508
  - 517
  has: address sender = ecrecover(hash, _v, _r, _s);
  says: transferOnBehalf recovers the holder with ecrecover and debits that address
  for:
  - evidence-1
  - justification
  - what
- id: t-debit
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  line: 517
  has: balances[sender] = balances[sender].sub(_amount);
  says: the signed transfer debits the recovered address
  for:
  - evidence-1
  - whose
- id: w-rec
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  lines:
  - 531
  - 542
  has: address sender = ecrecover(hash, _v, _r, _s);
  says: withdrawOnBehalf recovers the holder with ecrecover, debits that address and lowers the supply
  for:
  - action
  - evidence-1
  - justification
  - what
- id: need-bal
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  line: 512
  has: require(_amount <= balances[sender]);
  says: a signed transfer above the recovered address's balance is refused
  for:
  - what
- id: need-bal-w
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  line: 535
  has: require(_amount <= balances[sender]);
  says: a signed withdrawal above the recovered address's balance is refused
  for:
  - what
- id: zero
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address, which an empty recovery reads as, holds no EvaUSD
  for:
  - what
- id: direct
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  lines:
  - 329
  - 331
  has: return super.transfer(_to, _value);
  says: transfer is a direct call with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct-debit
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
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
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  - 100
  is: true
  says: a holder's own transfer succeeds at the block
  from: '0xe75993951e3da79e1c0e799c97d363741efc69fc'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: unpaused
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: paused()(bool)
  is: false
  says: direct transfers are not paused
  for:
  - what
- id: burn
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  lines:
  - 223
  - 225
  has: _burn(msg.sender, _value);
  says: burn destroys the caller's own tokens and takes only an amount, no payment system
  for:
  - evidence-3
- id: name
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: name()(string)
  is: EvaUSD
  says: the token is named EvaUSD at the block
  for:
  - what
- id: list
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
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
  says: the account that sent the last signed transfer found is still a moderator
  for:
  - what
- id: holder-off
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0xe75993951e3da79e1c0e799c97d363741efc69fc'
  is: false
  says: the holder that signed that transfer is not a moderator
  for:
  - evidence-2
- id: fees
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: comissionList()(address)
  is: '0x672f0c90f688e1309ad9e88ccd82a33154a39613'
  says: the commission list the signed paths ask
  for:
  - what
- id: fee-live
  call: '0x672f0c90f688e1309ad9e88ccd82a33154a39613'
  fn: calcTransfer(uint256)(uint256)
  args:
  - 500
  is: 100
  says: calcTransfer charges 1.00 EvaUSD on a 5.00 transfer, paid to staker
  for:
  - what
  - justification

- id: u-bal
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe75993951e3da79e1c0e799c97d363741efc69fc'
  is: 550
  says: the holder that signed still holds 5.50 EvaUSD
  for:
  - what
  - whose
- id: supply
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: totalSupply()(uint256)
  is: 15875
  says: 158.75 EvaUSD exist at the block
  for:
  - whose
- id: staker-bal
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 5616
  says: the owner, which also receives the commissions, holds 56.16 of them
  for:
  - whose
  - justification

- id: tx
  tx: '0xd5c2b5086a20c6fd01e0554a24d12cb07e0cfccd60fddfcaa5fd354af9772e14'
  to: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  ok: true
  says: a moderator's transaction that carried out a holder's signed transfer
  for:
  - evidence-2
- id: replay-op
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  data: '0x3165b26e000000000000000000000000ae048f26a6a2554f3373dc5e35799f6da2176f0500000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000005b8272ec000000000000000000000000000000000000000000000000000000000000001cb2bf214c35128e7ea1a6cc02adfc69ffb2bb0313deb145c679ec4b01a285e5895ae52e4ec162676f0866d4056ab46bb649740a5fc72f58f52b538f21feb82a3f'
  from: '0x07cdb222f9514cc8b9d174563d9e0c54e517bcfb'
  at: 6251877
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: that signed transfer passes one block earlier when the moderator sends it
  for:
  - evidence-1
  - evidence-2
  - what
- id: replay-holder
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  data: '0x3165b26e000000000000000000000000ae048f26a6a2554f3373dc5e35799f6da2176f0500000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000005b8272ec000000000000000000000000000000000000000000000000000000000000001cb2bf214c35128e7ea1a6cc02adfc69ffb2bb0313deb145c679ec4b01a285e5895ae52e4ec162676f0866d4056ab46bb649740a5fc72f58f52b538f21feb82a3f'
  from: '0xe75993951e3da79e1c0e799c97d363741efc69fc'
  at: 6251877
  reverts: true
  says: the same call reverts when the holder that signed it sends it
  for:
  - evidence-1
  - evidence-2
  - what
- id: replay-other
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  data: '0x3165b26e000000000000000000000000ae048f26a6a2554f3373dc5e35799f6da2176f0500000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000005b8272ec000000000000000000000000000000000000000000000000000000000000001cb2bf214c35128e7ea1a6cc02adfc69ffb2bb0313deb145c679ec4b01a285e5895ae52e4ec162676f0866d4056ab46bb649740a5fc72f58f52b538f21feb82a3f'
  from: '0x000000000000000000000000000000000000beef'
  at: 6251877
  reverts: true
  says: the same call reverts when an unrelated account sends it
  for:
  - notes
- id: no-1271
  bytecode: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 selector
  for:
  - what
- id: setlists
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  lines:
  - 494
  - 497
  has: moderList = _moderList;
  says: the owner can replace the moderator list and the commission list
  for:
  - notes
- id: owner-mod
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: true
  says: the owner is itself on the moderator list
  for:
  - what
- id: owner-bal
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 5616
  says: the owner holds 56.16 EvaUSD (two decimals)
  for:
  - notes
- id: staker
  call: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  fn: staker()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the staker who receives commissions is the owner 0x48d7...
  for:
  - what
  - justification
- id: fee-line-t
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
  file: EvaCurrency.sol
  line: 519
  has: balances[staker] = balances[staker].add(fee);
  says: transferOnBehalf credits its fee to staker
  for:
  - what
  - justification

- id: fee-line-w
  source: '0x4643f2a2e868d4110b8122b50b505fc4975ce68c'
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
  - '500'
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
  - '500'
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
  - '500'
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
- who: r-4643f2a2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-204, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EvaUSD''s last deployment: holders sign, only a listed moderator sends, and the direct transfer works:
    PQ-19, INFORMATIONAL, liveness, no-vouch for holders off the list. The owner holds tokens and is itself a moderator,
    so it could send its own signed call. Corrected after filing: the card named all holders and said that moderators
    send the calls; it is about holders who are not moderators, and moderators can send them (the last signed transfer
    found is of 2018).'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. EvaUSD's last deployment: holders sign, only a listed moderator sends, and the direct transfer works: PQ-19, INFORMATIONAL, liveness, no-vouch for hold"
  claims: "f0969e3fec6a96f3348a211b51d2ee3b54fe01eeab325ab77fa5f393e121187a"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "5a7162635e3ac880f707db72db93a489dceb3a1cdc753f81024d9b9c7fa1ed9d"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends, and on the fee-free withdrawal path it earns nothing.; checks re-ran on the node at the block"
  claims: "601f67abc257c2a0a8f4ce99c2f60aa478222900c919c379ef2f20ca3a55ec68"
related: []
---

## What happens

Listed moderators can send transfers and withdrawals that EvaUSD holders sign; this path is open. transferOnBehalf pays a 1.00 EvaUSD fee to staker; withdrawOnBehalf pays 0 on the payment systems checked, so the sender earns nothing on that path and no-vouch stays. Its direct transfer still works.

## Evidence

- [transferOnBehalf and withdrawOnBehalf](https://etherscan.io/address/0x4643f2a2e868d4110b8122b50b505fc4975ce68c#code) debit the address ecrecover returns, and accept calls from listed moderators only.
- [A signed transfer](https://etherscan.io/tx/0xd5c2b5086a20c6fd01e0554a24d12cb07e0cfccd60fddfcaa5fd354af9772e14) was sent by a moderator; the same call reverts when its signer sends it.
- [transfer](https://etherscan.io/address/0x4643f2a2e868d4110b8122b50b505fc4975ce68c#code) moves the caller's own tokens with no signature; burn destroys them but names no payment system.

## Reviewer notes

### Mechanism

transferOnBehalf (lines 505-525) and withdrawOnBehalf (528-547) hash the call's values with this address, recover the holder with ecrecover and debit that address. Neither compares it with a named user. Both carry onlyModer (499-502), which asks moderList.onList(msg.sender). With real code at the holder the recovery is empty and reads as the zero address, which holds nothing at the block, so a positive amount fails the balance check (512, 535). transferOnBehalf takes fee = comissionList.calcTransfer(_amount), a flat 1.00 EvaUSD at the block (check fee-live; fee-line-t), which goes to staker, the owner's side (check staker). withdrawOnBehalf takes fee = comissionList.calcWidthraw(_paySystem, _amount), which returns 0 on Payeer_USD_USD, Payeer_EUR_EUR and PerfectMoney_USD_USD at the block (checks fee-w-usd, fee-w-eur, fee-w-pm): on that path the moderator earns nothing, so no-vouch stays under the owner's sender ruling. Direct path: transfer (329-331, 194-202) debits msg.sender; the owner can pause it, and it is not paused at the block. The withdrawal has no exact direct twin: burn (223-225) destroys the caller's tokens but takes no payment system. A holder can transfer to another account of its own that still signs, and withdraw from there. State: the moderator that sent the signed transfer of block 6,251,878 (1 September 2018) is still listed, and the commission list answers, so signed calls can be sent at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: neither signed function has one, and the ERC-1271 selector is absent from the code.
- Stays no-vouch: transferOnBehalf pays a 1.00 EvaUSD fee to staker; withdrawOnBehalf pays 0 on the payment systems checked (fee-w-usd, fee-w-eur, fee-w-pm).
- Ruled out: a third party losing: the signature is checked in the call that uses it, and a refused call moves nothing.
- Ruled out: own signature as the only way out: transfer needs no signature, and a holder's call to it succeeds at the block.
- Ruled out: a fixed gas amount: the source calls ecrecover directly, which forwards the remaining gas.
- Ruled out: a closed path: the moderator list and the commission list answer, and the owner can replace both (setLists, 494-497).


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender is a set party that earns nothing; stays no-vouch.
- 2026-12-24: lead ruling on #4967: transferOnBehalf pays a 1.00 EvaUSD fee to staker; withdrawOnBehalf pays 0 on the payment systems checked; stays no-vouch on that path.
