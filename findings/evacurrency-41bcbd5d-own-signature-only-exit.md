---
id: evacurrency-41bcbd5d-own-signature-only-exit
format: 2
title: EvaCurrency holders with real code lose the moderator-sent withdrawal
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a holder's account takes real code; a moderator sends it, may earn no fee, and the holder can't vouch."
category: migration-notice
pattern: PQ-16
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  name: EvaCurrency
  code: verified
  code_url: https://etherscan.io/address/0x41bcbd5de6860354fb718976d8356d9d825fa125#code
  copies: 1
  upgradeable: 'no'
  admin: '0xf3394ac8a25d232db210ddb23b24287fa899f670'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell holders to withdraw, or transfer their tokens to another account, before moving their accounts to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  file: EvaCurrency.sol
  lines:
  - 531
  - 532
  has: address sender = ecrecover(hash, _v, _r, _s);
  says: withdrawOnBehalf recovers the signer with ecrecover from the holder's signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: debit
  source: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  file: EvaCurrency.sol
  line: 540
  has: balances[sender] = balances[sender].sub(_amount);
  says: the recovered holder's balance is debited
  for:
  - action
  - evidence-1
  - justification
  - what
- id: burn
  source: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  file: EvaCurrency.sol
  line: 542
  has: totalSupply_ = totalSupply_.sub(resultAmount);
  says: the withdrawal removes the amount from total supply
  for:
  - evidence-1
  - what
- id: guard
  source: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  file: EvaCurrency.sol
  line: 528
  has: function withdrawOnBehalf(uint _amount, string _paySystem, uint _nonce, uint8 _v, bytes32 _r, bytes32 _s)
    onlyModer public returns (bool success)
  says: withdrawOnBehalf is guarded by onlyModer
  for:
  - evidence-2
  - justification
  - what
- id: gate
  source: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  file: EvaCurrency.sol
  lines:
  - 499
  - 502
  has: require(moderList.onList(msg.sender));
  says: only an address on the moderator list can pass onlyModer
  for:
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no ERC-1271 signature check
  for:
  - evidence-2
  - what
- id: balance0
  call: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000'
  is: '0'
  says: the zero address holds no balance, so an empty recovery fails the amount check
  for:
  - justification
  - what
- id: transfer
  source: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  file: EvaCurrency.sol
  lines:
  - 194
  - 201
  has: balances[msg.sender] = balances[msg.sender].sub(_value);
  says: transfer debits the caller's own balance with no signature check
  for:
  - action
  - evidence-3
  - what
- id: transfer-entry
  source: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  file: EvaCurrency.sol
  lines:
  - 329
  - 331
  has: function transfer(address _to, uint256 _value) public whenNotPaused returns (bool)
  says: the public transfer is callable when not paused and forwards to the balance transfer
  for:
  - action
  - evidence-3
  - what
- id: paused
  call: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  fn: totalSupply()(uint256)
  is: '200'
  says: the total supply is 200 units at the block
  for:
  - evidence-3
- id: moderlist
  call: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  fn: moderList()(address)
  is: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  says: the moderator list is the AddressList contract at 0xcfcf
  for:
  - evidence-2
  - what
- id: moderator
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x48d7d2fbcc8d0d4e994e5c57e4afaa6d74961add'
  is: true
  says: the moderator list's owner is on the list, so a listed moderator exists
  for:
  - evidence-2
  - what
- id: fee-staker
  source: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  file: EvaCurrency.sol
  line: 541
  has: balances[staker] = balances[staker].add(fee);
  says: withdrawOnBehalf credits the fee to staker, not to the moderator who sends it
  for:
  - what
  - justification

- id: staker
  call: '0x41bcbd5de6860354fb718976d8356d9d825fa125'
  fn: staker()(address)
  is: '0x24f0c615f188b3d5665c6e566650d8c62c92d2f7'
  says: the staker who receives the fee is 0x24f0...
  for:
  - what
  - justification

- id: staker-not-moder
  call: '0xcfcf8f75cc1fdc673ced1c8434dcbf3af038cb0d'
  fn: onList(address)(bool)
  args:
  - '0x24f0c615f188b3d5665c6e566650d8c62c92d2f7'
  is: false
  says: the staker 0x24f0... is not on the moderator list, so no sender earns the fee
  for:
  - what
  - justification
- id: fee-usd
  call: '0xa3cefe8572781206a138723928c5ec3c67cd3190'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - Payeer_USD_USD
  - 100000
  is: 3000
  says: calcWidthraw charges 3% on Payeer_USD_USD at the block
  for:
  - what
  - justification
- id: fee-eur
  call: '0xa3cefe8572781206a138723928c5ec3c67cd3190'
  fn: calcWidthraw(string,uint256)(uint256)
  args:
  - Payeer_EUR_EUR
  - 100000
  is: 0
  says: calcWidthraw charges 0 on Payeer_EUR_EUR, the only payment system the refills used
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
- who: r-41bcbd5d, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-203, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: EvaCurrency 0x41bcbd5d (verified, not a proxy): withdrawOnBehalf (EvaCurrency.sol 528-547)
    is onlyModer (499-502), recovers the signer with ecrecover (532), debits that address''s balance (540), reduces
    totalSupply and emits Burn. No ERC-1271 path. PQ-16 migration notice, INFORMATIONAL, impact liveness, unfixed:
    no-vouch: the holder whose signature is required loses, a moderator sends the call and the holder cannot send
    it or vouch. transfer (194-202) stays open and the token is not paused, with 200 units of supply at the block.
    Refuter agreed with no objection; no reader correction.'
- who: "reader-203"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyModer withdrawOnBehalf recovers ECDSA signer and debits it, no ERC-1271 path; transfer stays open; no other card."
  claims: "8b6cd7a1eefb2c18734de9664c36febab79ebc5aa4a09e291aa334c1ee2779d0"
- who: "skylenet:T-01a29eae-21f9-7469-8448-04db55caf5ad, DeepSeek"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: onlyModer withdrawOnBehalf recovers ECDSA signer and debits it, no ERC-1271 path; transfer stays open; no other card."
  claims: "8b6cd7a1eefb2c18734de9664c36febab79ebc5aa4a09e291aa334c1ee2779d0"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; a moderator sends and earns nothing, so no-vouch stays.; checks re-ran on the node at the block"
  claims: "f7f53963389fc76952bd5b3951473258bd11485dba92fbfa24cc35ad065960bf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawOnBehalf is moderator-only and needs the signature of the holder; both fee checks re-ran: 3,000 of 100,000 on USD, 0 on EUR; on the free path the sender loses nothing: no-vouch, as the lead ruled"
  claims: "cb65a5bf99960c8ea0c9739d3f4dfbe2180b2122dabeecf299ea26dc0de61216"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: only a listed moderator sends withdrawOnBehalf (gate) and the holder signs; the fee is 3% on one payment system and 0 on the only one used (fee-usd, fee-eur), so on that path the sender loses nothing: no-vouch; transfer stays open; notes cut under the limit"
  claims: "fb0b6ea70995b456963c82826e35e9e0244df4676b99836e19e6f1e0997ace41"
related: []
---

## What happens

withdrawOnBehalf burns a holder's balance only on the holder's ECDSA signature. If that account takes real code, the withdrawal fails. A moderator sends it, so the holder can't vouch. The moderator picks the payment system: the fee is 3% on Payeer_USD_USD, 0 on Payeer_EUR_EUR. transfer still works.

## Evidence

- [withdrawOnBehalf](https://etherscan.io/address/0x41bcbd5de6860354fb718976d8356d9d825fa125#code) recovers the signer with ecrecover, debits that address's balance and removes the amount from total supply.
- [onlyModer](https://etherscan.io/address/0x41bcbd5de6860354fb718976d8356d9d825fa125#code) requires the caller on the moderator list; the code has no ERC-1271 signature check.
- [transfer](https://etherscan.io/address/0x41bcbd5de6860354fb718976d8356d9d825fa125#code) moves a holder's own balance directly; the token is not paused and has 200 units in supply at the block.

## Reviewer notes

### Mechanism

withdrawOnBehalf (EvaCurrency.sol 528-547) is guarded by onlyModer (499-502), which requires moderList.onList(msg.sender). It hashes (address(0), _amount, _nonce, address(this)) and recovers sender = ecrecover(hash, _v, _r, _s) (531-532), requires lastUsedNonce[sender] < _nonce and _amount <= balances[sender] (534-535), debits balances[sender] (540), credits the fee to staker (541) and removes resultAmount from totalSupply_ (542). Under EIP-8151, real code at the recovered holder makes ecrecover return address(0); balanceOf(0) is 0, so any positive withdrawal reverts. The holder does not send the call: only an address on moderList may call it, and the function calls only comissionList.calcWidthraw, never the holder's account. The fee goes to staker (checks fee-staker, staker) and depends on the payment system the moderator picks: calcWidthraw returns 3% for Payeer_USD_USD and 0 for Payeer_EUR_EUR, the only system this token's refills used (checks fee-usd, fee-eur). On the fee-free path the moderator earns nothing, so the holder cannot count on a vouch and no-vouch stays under the owner's sender ruling. transferOnBehalf (505-525) also recovers the holder, but direct transfer (194-201, 329-331) moves the same balance, so it is a signed shortcut, not an own-signature-only exit. At the block totalSupply() is 200 and paused() false; moderList() is AddressList 0xcfcf8F75Cc1FDc673CeD1c8434dCBf3Af038Cb0D with owner 0x48D7D2FBcC8D0D4E994E5c57E4afAa6d74961add listed; no ERC-1271 selector exists.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Stays no-vouch: on the payment system with no fee the sender earns nothing (checks fee-usd, fee-eur).
- Ruled out: Funds locked: a holder can move the same balance with a direct transfer (194-201, 329-331) when not paused, and paused() is false; the tokens are not stuck in the contract.
- Ruled out: A direct call that does the same: transfer moves the tokens but burns none for a payout.
- Ruled out: An ERC-1271 path: the final selector 0x1626ba7e is absent from the runtime code; only ecrecover is used.
- Ruled out: A fixed gas amount: the source calls ecrecover directly with no gas operand, and all CALLs in the runtime code use GAS; the price rise only costs the sender gas.
- Ruled out: Path closed: paused() is false and the moderator list is a live AddressList contract with its owner listed; the token's owner functions change only the lists, name, staker and pause state, not the recovery.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: a moderator sends and earns nothing; stays no-vouch.
- 2026-12-24: lead ruling on #4960: the fee is 3% on Payeer_USD_USD and 0 on Payeer_EUR_EUR; stays no-vouch on the fee-free path.
