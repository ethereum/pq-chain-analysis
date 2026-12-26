---
id: evacurrency-0ab6e894-own-signature-only-exit
format: 2
title: EvaCurrency holders who take real code lose the signed withdrawal
status: confirmed
severity: INFORMATIONAL
justification: 'A moderator sends the withdrawal and its side earns nothing at the block, so a holder with real code cannot vouch.'
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  name: EvaCurrency
  code: verified
  code_url: https://etherscan.io/address/0x0ab6e894c973932b64974bf9e91e93332e51a98c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders to withdraw before moving their account to real code; deploy a replacement that asks their
  account or lets them withdraw.
evidence_level: source
checks:
- id: name
  call: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: name()(string)
  is: EvaUSD
  says: the token's name is EvaUSD
  for:
  - what
- id: onlymoder
  source: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  file: EvaCurrency.sol
  lines:
  - 499
  - 502
  has: require(moderList.onList(msg.sender));
  says: onlyModer requires the caller to be on the moderator list
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wd-fn
  source: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  file: EvaCurrency.sol
  line: 528
  has: function withdrawOnBehalf(uint _amount, string _paySystem, uint _nonce, uint8 _v, bytes32 _r, bytes32 _s)
    onlyModer public returns (bool success) {
  says: withdrawOnBehalf is the withdrawal entry point and carries onlyModer
  for:
  - evidence-1
  - what
- id: wd-hash
  source: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  file: EvaCurrency.sol
  line: 531
  has: bytes32 hash = keccak256(address(0), _amount, _nonce, address(this));
  says: the signed message commits to the amount, nonce and this contract
  for:
  - what
- id: wd-recover
  source: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  file: EvaCurrency.sol
  line: 532
  has: address sender = ecrecover(hash, _v, _r, _s);
  says: the signer is recovered with the ecrecover precompile (ECDSA only)
  for:
  - evidence-1
  - justification
  - what
- id: wd-balance
  source: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  file: EvaCurrency.sol
  line: 535
  has: require(_amount <= balances[sender]);
  says: the amount must fit the recovered signer's own balance
  for:
  - evidence-1
  - justification
  - what
- id: wd-debit
  source: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  file: EvaCurrency.sol
  lines:
  - 540
  - 542
  has: balances[sender] = balances[sender].sub(_amount);
  says: the withdrawal debits the recovered signer's balance and reduces total supply
  for:
  - evidence-1
  - what
- id: wd-burn
  source: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  file: EvaCurrency.sol
  lines:
  - 544
  - 545
  has: Burn(sender, resultAmount);
  says: the withdrawal burns the recovered signer's balance
  for:
  - notes
- id: moderlist
  call: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the token's moderator list is 0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d
  for:
  - notes
- id: moder-owner
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: true
  says: the owner account is on the moderator list
  for:
  - what
- id: owner
  call: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: owner()(address)
  is: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  says: the owner is 0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add
  for:
  - what
- id: owner-code
  code: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: empty
  says: the owner account has no code at the block
  for:
  - what
- id: owner-nonce
  nonce: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: 102
  says: the owner account has sent 102 transactions, so it is live
  for:
  - what
- id: paused
  call: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - evidence-2
- id: supply
  call: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: totalSupply()(uint256)
  is: 0
  says: no token supply exists at the block
  for:
  - what
- id: bal0
  call: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: 0
  says: the zero address holds no balance
  for:
  - what
- id: refill
  source: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  file: EvaCurrency.sol
  lines:
  - 551
  - 560
  has: totalSupply_ = totalSupply_.add(_amount);
  says: refill mints new supply and is onlyModer
  for:
  - what
- id: refill-call
  call: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: refill(address,uint256,string)(bool)
  args:
  - '0x000000000000000000000000000000000000beef'
  - 1000
  - x
  from: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: true
  says: a simulated refill from the owner passes the moderator gate and returns true
  for:
  - what
- id: holder-call
  call: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: withdrawOnBehalf(uint256,string,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - 0
  - x
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000beef'
  reverts: true
  says: the same call from an account not on the moderator list reverts
  for:
  - what
- id: moder-call
  call: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: withdrawOnBehalf(uint256,string,uint256,uint8,bytes32,bytes32)(bool)
  args:
  - 0
  - x
  - 1
  - 27
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: true
  says: the owner passes the moderator gate on withdrawOnBehalf
  for:
  - what
- id: transfer-fn
  source: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  file: EvaCurrency.sol
  line: 329
  has: function transfer(address _to, uint256 _value) public whenNotPaused returns (bool) {
  says: transfer is a direct call of the holder, gated only by pause
  for:
  - evidence-2
- id: transfer-move
  source: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  file: EvaCurrency.sol
  lines:
  - 194
  - 199
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer debits the caller's own balance with no signature
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - notes
- id: no-upgrade
  selector: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
- id: no-proxy
  storage: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this is not a proxy
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers a delegation
  for:
  - evidence-3
  - what
- id: eip-vouch
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets an account with real code vouch only from its own code
  for:
  - justification
  - what
- id: gas-call
  bytecode: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  has: 0194505050505060206040516020810390808403906000865af115801561142a
  says: the ecrecover call forwards all gas (GAS before CALL), not a fixed amount
  for:
  - notes
- id: sel-withdraw
  selector: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: withdrawOnBehalf(uint256,string,uint256,uint8,bytes32,bytes32)
  says: the code dispatches withdrawOnBehalf
  for:
  - notes
- id: sel-transfer
  selector: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: transfer(address,uint256)
  says: the code dispatches transfer
  for:
  - notes
- id: sel-refill
  selector: '0x0ab6e894c973932b64974bf9e91e93332e51a98c'
  fn: refill(address,uint256,string)
  says: the code dispatches refill
  for:
  - notes
- id: "rate"
  call: "0x432aa788df5f131fc4da26340ca3cd654fe606db"
  fn: "calcWidthraw(string,uint256)(uint256)"
  args: ["", "100000000000000000000"]
  is: "0"
  says: "the commission on a withdrawal of 1e20 units is 0 at the block"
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
- who: r-0ab6e894, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: EvaCurrency 0x0ab6e894 (verified, not a proxy): withdrawOnBehalf (EvaCurrency.sol 528-547)
    is onlyModer (499-502), recovers the signer with ecrecover (532), debits that address''s balance (540), reduces
    totalSupply and emits Burn. No ERC-1271 path. PQ-16 migration notice, INFORMATIONAL, impact liveness, unfixed:
    no-vouch: the holder whose signature is required loses, a moderator sends the call and the holder cannot send
    it or vouch. transfer (194-202) stays open; supply is 0 at the block but the owner is a live EOA on moderList
    and a simulated refill succeeds, so the token is dormant and restartable. Reader corrected the author''s unfixed
    from third-party to no-vouch and rewrote what-3 and mechanism to match; refuter agreed with no objection.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyModer withdrawOnBehalf recovers ECDSA signer and debits it, no ERC-1271 path; transfer stays open; no other card."
  claims: "2c111ff05810e246ddbd2041b15cb2778f2aa383ece9c15813bebd4366bbe243"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyModer withdrawOnBehalf recovers ECDSA signer and debits it, no ERC-1271 path; transfer stays open; no other card."
  claims: "2c111ff05810e246ddbd2041b15cb2778f2aa383ece9c15813bebd4366bbe243"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. A moderator sends the call and its side earns nothing: the commission is 0, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "d7e2a1e5204340771300c1c6700a8a8e59b5718898b80976d20ec932e09dc8fe"
related: []
---

## What happens

A moderator withdraws an EvaUSD holder's balance on the holder's own ECDSA signature. The withdrawal carries no commission at the block, so the moderator's side earns nothing and a holder with real code cannot vouch in its call. Supply is zero at the block; the owner can mint.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0x0ab6e894c973932b64974bf9e91e93332e51a98c#code) recovers the signer with ECDSA and debits that signer's balance; only a moderator can call it.
- [transfer](https://etherscan.io/address/0x0ab6e894c973932b64974bf9e91e93332e51a98c#code) moves the caller's own balance with no signature, so the tokens stay transferable.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for an account with real code and still recovers an EIP-7702 delegation.

## Reviewer notes

### Mechanism

EvaCurrency is a flat ERC-20 token (Solidity 0.4.23), not a proxy, no upgrade function. withdrawOnBehalf (528-547) is onlyModer (499-502): it hashes address(0), _amount, _nonce and this contract (531), recovers sender with ecrecover (532), requires lastUsedNonce[sender] < _nonce (534) and _amount <= balances[sender] (535), charges calcWidthraw (537), debits balances[sender] (540), credits the fee (541), reduces totalSupply_ (542) and emits Burn (545). No ERC-1271 call or code check. Under EIP-8151 an account with real code recovers nothing (7702 still recovers), so sender is address(0); balanceOf(0) is 0, so the require fails and the call reverts. Only a moderator can send withdrawOnBehalf. The commission would go to staker, the owner, but the list charges 0 on a withdrawal that names no payment system, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. At the block: totalSupply 0, paused false, owner 0x48d7... is an EOA (nonce 102) on moderList; a simulated refill from it returns true, so the token is dormant and restartable. burn (223-224) is a direct call too.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: erc1271: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and the source has no code check.
- Ruled out: direct-path: no direct call performs the payment-system withdrawal; transfer (194-202) moves tokens to another address and burn (223-224) burns them without a payout, so this is not a shortcut beside the same act; the tokens stay transferable, hence impact liveness.
- Ruled out: rechecked-later: recovery and debit happen in the same call (531-542); it is not re-checked after another party relied on it.
- Ruled out: path-closed: not closed: owner is a live EOA (nonce 102), paused is false, owner is on moderList and a simulated refill from it succeeds, so supply can be minted.
- Ruled out: wrong-code: the Sourcify source matches the 13,520-byte runtime code; withdrawOnBehalf, transferOnBehalf, transfer and refill selectors are present; upgradeTo is absent.
- Ruled out: value-whose: the address holds 0 ETH and no priced tokens at the block; its supply is 0, and the balances it keeps are its holders' ledger.
- Ruled out: transferOnBehalf (505-525): recovers the same holder for a transfer, but direct transfer (194-202) does the same act; that is a signed-shortcut shape (PQ-19), a separate issue.
- Ruled out: dormancy: supply is 0 at the block; the owner is live and on the moderator list and can mint, so the contract is dormant, not closed.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's sender ruling of 2026-12-23: a moderator sends the call and its side earns nothing: the commission is 0, so it stays no-vouch.
