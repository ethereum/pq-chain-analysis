---
id: exchange-335fe4a7-signed-shortcut-lost
format: 2
title: DMEX exchange users with real code lose signed trades and admin withdrawals
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the admin's side earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  name: Exchange
  project: dmex
  code: verified
  code_url: https://etherscan.io/address/0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users, before their accounts take real code, that signed trades will stop and that withdraw needs no
  signature.
evidence_level: source
checks:
- id: gate
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  line: 90
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: onlyAdmin admits only the owner or an address the owner made an admin
  for:
  - evidence-1
  - justification
  - what
- id: w-gate
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  line: 398
  has: ) onlyAdmin returns (bool success) {
  says: adminWithdraw carries the onlyAdmin gate
  for:
  - evidence-1
  - justification
  - what
- id: w-sig
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  line: 402
  has: v, r, s) != user) throw;
  says: adminWithdraw reverts unless the signature recovers to the user named in the call
  for:
  - evidence-1
  - justification
  - what
- id: t-gate
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  line: 502
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: trade carries the onlyAdmin gate
  for:
  - evidence-1
  - justification
  - what
- id: t-maker
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  lines:
  - 547
  - 551
  has: v[0], rs[0], rs[1]) != t.maker)
  says: trade logs an error and returns 0 unless the maker's signature recovers to the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: t-taker
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  lines:
  - 554
  - 558
  has: v[1], rs[2], rs[3]) != t.taker)
  says: trade logs an error and returns 0 unless the taker's signature recovers to the taker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c-gate
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  line: 779
  has: ) onlyAdmin {
  says: cancelOrder carries the onlyAdmin gate
  for:
  - notes
- id: c-sig
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  line: 789
  has: v[1], rs[2], rs[3]) == cancelAddresses[3]);
  says: cancelOrder requires the user's signature on the cancellation
  for:
  - notes
- id: allow-sig
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  lines:
  - 364
  - 368
  has: v, r, s) != user) throw;
  says: allowFuturesContractForUser is admin-only and requires the user's signature
  for:
  - notes
- id: allow-fc
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  lines:
  - 374
  - 378
  has: onlyFuturesContract returns (bool)
  says: the second allow function can be called only by a listed futures contract and requires the user's signature
  for:
  - notes
- id: allow-direct
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  lines:
  - 356
  - 359
  has: userAllowedFuturesContracts[msg.sender][futuresContract] = true;
  says: a user allows a futures contract by a direct call, with no signature
  for:
  - notes
- id: direct
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  lines:
  - 340
  - 346
  has: subBalance(token, msg.sender, amount);
  says: withdraw debits the caller's own balance, with no signature and no admin gate
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: direct-idle
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  line: 341
  has: //if (safeSub(block.number, lastActiveTransaction[msg.sender]) < inactivityReleasePeriod) throw;
  says: the waiting period of withdraw is commented out, so it does not apply
  for:
  - what
- id: direct-pay
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  lines:
  - 348
  - 352
  has: if (!msg.sender.send(amount)) throw;
  says: 'withdraw pays the caller: ETH by a 2,300-gas send, tokens by transfer'
  for:
  - evidence-2
- id: deposit
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  line: 322
  has: addBalance(address(0), msg.sender, msg.value);
  says: a deposit is credited to the user who sends it
  for:
  - whose
- id: team
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  line: 19
  has: // The DMEX base Contract
  says: the verified source names the contract as DMEX's base contract
  for:
  - project
- id: set-admin
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  lines:
  - 72
  - 73
  has: admins[admin] = isAdmin;
  says: the owner can add or remove admins
  for:
  - notes
- id: owner
  call: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: owner()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the owner at the block, who may send the signed calls
  for:
  - what
- id: owner-code
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-live
  nonce: '0x95445852148540acb6fcb9e39856d15f1c416381'
  min: 921
  says: the owner's account has sent at least 921 transactions
  for:
  - notes
- id: sim-owner
  call: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: adminWithdraw(address,uint256,address,uint256,uint8,bytes32,bytes32,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - '0x05b3bb77918654daff3aff6f214541a6f8255bc7'
  - '1'
  - '27'
  - '0xf11814b06eb0b8fcb48e648fbb85014dc43cdbcf8a987f644b7bea7cadcffcf4'
  - '0x14a603febcc385e769ac8525d5e7809336c1ed55dd911c74345c23498981ec18'
  - '0'
  from: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: 'false'
  says: a zero-amount adminWithdraw with a test key's valid signature does not revert when the owner sends it
  for:
  - what
- id: sim-user
  call: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: adminWithdraw(address,uint256,address,uint256,uint8,bytes32,bytes32,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - '0x05b3bb77918654daff3aff6f214541a6f8255bc7'
  - '1'
  - '27'
  - '0xf11814b06eb0b8fcb48e648fbb85014dc43cdbcf8a987f644b7bea7cadcffcf4'
  - '0x14a603febcc385e769ac8525d5e7809336c1ed55dd911c74345c23498981ec18'
  - '0'
  from: '0x05b3bb77918654daff3aff6f214541a6f8255bc7'
  reverts: true
  says: the same call reverts when the signer sends it itself
  for:
  - justification
  - what
- id: sim-wrong
  call: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: adminWithdraw(address,uint256,address,uint256,uint8,bytes32,bytes32,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0'
  - '0x000000000000000000000000000000000000beef'
  - '1'
  - '27'
  - '0xf11814b06eb0b8fcb48e648fbb85014dc43cdbcf8a987f644b7bea7cadcffcf4'
  - '0x14a603febcc385e769ac8525d5e7809336c1ed55dd911c74345c23498981ec18'
  - '0'
  from: '0x95445852148540acb6fcb9e39856d15f1c416381'
  reverts: true
  says: the owner's call reverts when the signature does not recover to the user named
  for:
  - what
- id: sim-direct
  call: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: withdraw(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0'
  from: '0x05b3bb77918654daff3aff6f214541a6f8255bc7'
  is: 'false'
  says: a zero-amount withdraw sent by the user itself goes through at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  is: '0'
  says: the contract holds 0 ETH at the block
  for:
  - what
- id: fee-credit
  call: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: balanceOf(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: '541466860000000000'
  says: the ledger credits the owner's account 0.5415 ETH
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns no address for an account with real code unless that account's own code has vouched for
    the signature in the transaction
  for:
  - action
  - justification
  - what
- id: fee-account
  call: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  fn: feeAccount()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: feeAccount is 0x9544..., the owner who sends the signed calls
  for:
  - what
  - justification

- id: fee-line
  source: '0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9'
  file: Exchange.sol
  line: 616
  has: addBalance(t.makerTokenBuy, feeAccount, safeMul(tv.qty, makerFee) / (1 ether));
  says: each trade credits maker and taker fees to feeAccount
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
- who: r-335fe4a7, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DMEX exchange: the user signs, and only the owner or an admin sends adminWithdraw, trade and cancelOrder,
    which recover the user''s signature with ECDSA. PQ-19, INFORMATIONAL, liveness, unfixed: no-vouch (15:00 interim);
    the user''s own withdraw needs no signature. The census said third-party. Same shape as the set-party exchange
    cards of #4311. The refuter agreed; no correction by the reader.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. DMEX exchange: the user signs, and only the owner or an admin sends adminWithdraw, trade and cancelOrder, which recover the user's signature with ECDSA"
  claims: "cb387c4fc582e1cfb8051484a80e09331cb0a64b828b5988d375b4ed627a76e6"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin or owner sends the call and its side earns the fee credited to feeAccount, so it can call the signer's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the admin's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "b4106411725f6011f4154c5bd5858b8e562545d6755b1fe1795d5c4fe09332f2"

related: []
---

## What happens

On this exchange an admin submits trades and relayed withdrawals, which need users' ECDSA signatures. The admin or owner earns the fee and can call the signer's wallet first. Its own withdraw call needs no signature. The signed calls are open to the owner; the contract holds no ETH now.

## Evidence

- [adminWithdraw and trade](https://etherscan.io/address/0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9#code) are admin-only and compare each recovered signer with the user named in the call.
- [withdraw](https://etherscan.io/address/0x335fe4a7ff2150d88f66b8cfd6eadbe0656e9ca9#code) debits and pays the caller, with no signature and no admin.

## Reviewer notes

### Mechanism

onlyAdmin (line 90) admits the owner or an admin. adminWithdraw (389-425) throws unless ecrecover gives the user (402); trade (497-726) logs an error and returns 0 unless it gives the maker (547) and the taker (554); cancelOrder (748-812) needs the user's two signatures (785, 789). The batch functions loop over these. With real code at the user the recovery is empty. The admin or owner sends the call and its side earns the fee to feeAccount, the owner 0x9544 (feeAccount is the owner and trading fees credit it (checks fee-account, fee-credit)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. Allowing a futures contract by signature is sent by an admin (364) or a listed futures contract (374). Direct calls: withdraw (340-354), whose waiting period is commented out (341), and userAllowFuturesContract (356). Trading and cancelling have no direct call. An order whose signer has real code cannot fill either, since trade recovers the same signer. withdraw pays ETH by send (349), which the holder sends itself, so its code can be warm: not a lock. State: no pause, date or cap guards the signed calls; the owner has no code, and a zero-amount adminWithdraw signed by a test key passes from the owner and reverts from the signer. The contract holds 0 ETH while its ledger credits the owner's account 0.5415 ETH, so an ETH withdrawal, signed or direct, pays only once ETH is there.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: the selector is absent and each check compares the ecrecover result directly.
- Covered by the amended text: the admin or owner sends the call and its side earns the fee to feeAccount, the owner 0x9544 (feeAccount is the owner and trading fees credit it (checks fee-account, fee-credit)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151.
- Ruled out: funds locked: withdraw needs no signature, admin or wait, and the holder sends it itself.
- Ruled out: path closed: the owner can send the signed calls at the block. When they were last used was not read (no logs).
- Ruled out: holdings: 0 ETH and no priced token at the block; unpriced tokens were not listed, so the card does not say it holds nothing.
- Ruled out: rechecked later: signatures are checked in the call that uses them, and a refused trade moves no balance.
- Ruled out: fixed gas: the source calls ecrecover directly, which forwards the remaining gas.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
