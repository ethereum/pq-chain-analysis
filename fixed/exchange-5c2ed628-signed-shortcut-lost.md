---
id: exchange-5c2ed628-signed-shortcut-lost
format: 2
title: Exchange users whose accounts take real code lose signed withdrawals and orders
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the admin sends and its owner is paid a fee, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  name: Exchange
  code: verified
  code_url: https://etherscan.io/address/0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x95445852148540acb6fcb9e39856d15f1c416381'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users to withdraw by calling withdraw directly before moving their account to real code; the signed
  withdrawal and order paths stop.
evidence_level: source
checks:
- id: balances
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  line: 106
  has: mapping (address => mapping (address => uint256)) public balances;
  says: user balances are kept per token and user in the contract's ledger
  for:
  - what
  - whose
- id: deposit
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  line: 318
  has: addBalance(address(0), msg.sender, msg.value);
  says: deposit credits the sender's own balance
  for:
  - what
  - whose
- id: onlyadmin
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  lines:
  - 89
  - 92
  has: if (msg.sender != owner && !admins[msg.sender]) throw;
  says: only the owner or an address in admins may call the signed functions
  for:
  - evidence-1
  - what
- id: adminfn
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  line: 368
  has: ) onlyAdmin returns (bool success) {
  says: adminWithdraw is restricted to the owner or an admin
  for:
  - evidence-1
  - what
- id: adminwithdraw
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  line: 372
  has: if (ecrecover(keccak256("\x19Ethereum Signed Message:\n32", hash), v, r, s) != user) throw;
  says: adminWithdraw recovers the signature and reverts unless it equals the user named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tradefn
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  line: 472
  has: ) onlyAdmin returns (uint filledTakerTokenAmount)
  says: trade is restricted to the owner or an admin
  for:
  - evidence-1
  - what
- id: trademaker
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  lines:
  - 517
  - 521
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32", t.makerOrderHash), v[0], rs[0], rs[1]) != t.maker
  says: trade requires the maker's signature to recover to the maker named in the call, or it logs an error and
    returns 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: tradetaker
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  line: 524
  has: ecrecover(keccak256("\x19Ethereum Signed Message:\n32", t.takerOrderHash), v[1], rs[2], rs[3]) != t.taker
  says: trade requires the taker's signature to recover to the taker named in the call
  for:
  - evidence-1
  - what
- id: cancelfn
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  line: 749
  has: ) onlyAdmin {
  says: cancelOrder is restricted to the owner or an admin
  for:
  - evidence-1
  - what
- id: cancelorder
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  line: 755
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", orderHash), v[0], rs[0], rs[1]) == cancelAddresses[2]);
  says: cancelOrder requires the order signature to recover to the order owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cancelcancel
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  line: 759
  has: require(ecrecover(keccak256("\x19Ethereum Signed Message:\n32", cancelHash), v[1], rs[2], rs[3]) == cancelAddresses[3]);
  says: cancelOrder requires the cancel signature to recover to the cancel initiator named in the call
  for:
  - evidence-1
  - what
- id: withdrawfn
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  line: 336
  has: function withdraw(address token, uint256 amount) returns (bool success) {
  says: withdraw is a public function with no signature check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdrawpay
  source: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  file: Exchange.sol
  lines:
  - 339
  - 347
  has: if (availableBalanceOf(token, msg.sender) < amount) throw;
  says: withdraw checks the caller's own available balance, debits it and pays the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: withdrawcall
  call: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  fn: withdraw(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000000'
  - 1
  from: '0x000000000000000000000000000000000000bEEF'
  override:
    '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9':
      stateDiff:
        '0x6e93575923228da91eeb569b8f2f3c54e9a014463ce4b0cd86916793cd17f48c': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts: false
  is: false
  says: a plain account with a one-wei balance withdraws it by calling withdraw directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no1271legacy
  bytecode: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  has: 20c13b0b
  absent: true
  says: the runtime code holds no legacy ERC-1271 selector
  for:
  - what
- id: ecref
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner
  call: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  fn: owner()(address)
  is: '0x95445852148540acb6fcb9e39856d15f1c416381'
  says: the owner is 0x95445852148540acb6fcb9e39856d15f1c416381
  for:
  - notes
- id: ownercode
  code: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: empty
  says: the owner is a plain address, not a contract
  for:
  - notes
- id: ownernonce
  nonce: '0x95445852148540acb6fcb9e39856d15f1c416381'
  is: 921
  says: the owner has sent transactions and is live
  for:
  - notes
- id: notproxy
  storage: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: noupgrade
  selector: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: ethbalance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  is: '20000000000'
  says: the contract holds 20,000,000,000 wei (20 gwei) of ETH at the block
  for:
  - notes
- id: zerobalance
  call: '0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9'
  fn: balances(address,address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address has no balance in the ledger at the block
  for:
  - notes
- id: "pays"
  source: "0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9"
  file: "Exchange.sol"
  line: 386
  has: "addBalance(address(0), feeAccount, feeWithdrawal);"
  says: "a signed withdrawal credits a fee to feeAccount"
  for:
  - what
  - justification
- id: "fee-to"
  call: "0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9"
  fn: "feeAccount()(address)"
  is: "0x95445852148540acb6fcb9e39856d15f1c416381"
  says: "feeAccount is the owner's account"
  for:
  - what
  - justification
- id: "rate"
  call: "0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9"
  fn: "takerFee()(uint256)"
  is: "2000000000000000"
  says: "the taker fee is 0.2% at the block"
  for:
  - what
  - justification
- id: "amended-text"
  ref: "https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md"
  says: "the amended EIP-8151 recovers an account with real code when its own code vouched earlier in the transaction"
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
- who: r-5c2ed628, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: Exchange 0x5c2ed628 (verified, not a proxy) belongs to signed-shortcut-lost (PQ-19): adminWithdraw,
    trade and cancelOrder are onlyAdmin and recover the user''s ECDSA signature with ecrecover (Exchange.sol 372,
    517/524, 755/759), with no ERC-1271 path, while withdraw (336-350) pays msg.sender its own balance with no signature.
    INFORMATIONAL migration notice, impact liveness, unfixed: no-vouch: the user whose signature is required loses
    the signed paths, the admin sends these onlyAdmin calls and nothing runs the user''s account before the check,
    so the user cannot vouch. Reader corrected the author''s draft from no unfixed to unfixed: no-vouch, reworded
    the mechanism and ruled-out text to match, and trimmed it under the limits; refuter agreed with no objection.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin-only signed calls recover the user's ECDSA with no ERC-1271 path; direct withdraw stays; no-vouch holds; no other card."
  claims: "b4e8bf34c89634590775739e5486534f38d6a063689cc0dd3d23005090a9b829"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Admin-only signed calls recover the user's ECDSA with no ERC-1271 path; direct withdraw stays; no-vouch holds; no other card."
  claims: "b4e8bf34c89634590775739e5486534f38d6a063689cc0dd3d23005090a9b829"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the admin sends the call and its owner is paid a fee, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The admin sends the call and its owner is paid a fee, so by the sender ruling it can call the user's wallet first: covered."
  claims: "e638eeb127b179b61cebfacb4ab2e65bc33e573613cd86cf4ab16269074b08b2"
related: []
---

## What happens

Exchange holds user balances; an admin submits signed withdrawals and orders. The user can also call withdraw directly. The admin sends the call and its owner is paid a fee, so it loses if the signature fails and can call the user's wallet first, which vouches.

## Evidence

- The [verified source](https://etherscan.io/address/0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9#code) checks ecrecover of the signed withdrawal, trade and cancel against the user named in the call, and only the owner or an admin can submit them.
- [withdraw](https://etherscan.io/address/0x5c2ed62830f2a3898af43916ff0d0e87fed04ea9#code) pays the caller its own available balance with no signature, so an account with real code keeps that exit.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md) returns nothing from ecrecover for an account with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

Exchange is standalone. adminWithdraw (Exchange.sol 359-395) is onlyAdmin (368; modifier 89-92): it hashes the request, requires ecrecover(ethSigned(hash), v, r, s) == user (372), then moves the user's balance. trade (467) is onlyAdmin (472); it requires the maker's signature to recover to tradeAddresses[2] (517) and the taker's to tradeAddresses[5] (524), returning 0 on a mismatch. cancelOrder (718) is onlyAdmin (749); it requires the order signature to recover to cancelAddresses[2] (755) and the cancel signature to cancelAddresses[3] (759). withdraw (336-350) has no signature check: it checks the caller's available balance (339), debits msg.sender (342) and pays msg.sender by send (345) or token transfer (347). No ERC-1271 selector is in the code. Under EIP-8151 (8194528a) ecrecover returns empty output for an account with raw code that is not an EIP-7702 delegation, so the three signed paths fail for a user with real code while withdraw keeps working. The admin sends the call and its owner is paid a fee, so it loses by a failure and can call the user's wallet first, whose code vouches.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A locked exit: withdraw (336-350) pays msg.sender its own available balance with no signature; the ETH send stipend is pushed by the holder's own call and no holder receive code is shown.
- Ruled out: An ERC-1271 path: the code holds neither 0x1626ba7e nor 0x20c13b0b; the signed functions call ecrecover directly.
- Ruled out: A fixed gas amount: the code puts GAS before CALL at the ecrecover sites; the dossier has no replay, so no gas finding is made.
- Ruled out: A closed path: the owner 0x9544...6381 is a plain address with nonce 921 and can still call the onlyAdmin functions and add admins with setAdmin (line 72).
- Ruled out: An upgrade path: the EIP-1967 slot is 0 and there is no upgradeTo(address) selector.
- Ruled out: A stored signer key: the recovered address is compared with the user named in the call (user, maker, taker, cancel addresses), not a stored key.
- Ruled out: A second party's signature: cancelOrder needs the same user's order and cancel signatures (line 762); trade needs the maker's and taker's; adminWithdraw needs only the user's.
- Ruled out: An empty answer passing: ecrecover's empty output equals the user only when it is address(0); only the owner or an admin can call these, and address(0) has no balance in the ledger.
- Ruled out: Dormancy: the dossier's use and scan are empty, so recent activity is not established; the contract holds 20 gwei of ETH and its owner is live, so it could be used again.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5009: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
