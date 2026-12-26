---
id: mincedmeat-7af27db2-signed-shortcut-lost
format: 2
title: Users whose accounts take real code lose signed token transfers
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only for a user with real code; the caller sends and takes 2 USDT, so it calls that wallet first.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  name: MincedMeat
  code: verified
  code_url: https://etherscan.io/address/0x7af27db2ed4e6875a01a04db71741d699c661648#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Warn users before their accounts take real code that signed transfers will stop and that they should transfer
  tokens directly.
evidence_level: source
checks:
- id: recover
  source: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  file: MincedMeat.sol
  line: 44
  has: return ecrecover(getSha3Result(_from,_to,_value,_contractAddress), _v, _r, _s);
  says: the signer is recovered with ecrecover, with no other way to ask the account
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match-fee
  source: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  file: MincedMeat.sol
  line: 27
  has: getVerifySignatureResult(_from[i],_to[i],_value[i],_r[i],_s[i],_v[i],_contractAddress) == _from[i]
  says: with a service charge, an entry runs only when the recovered address is the user named in the call; otherwise
    it is skipped
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: move
  source: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  file: MincedMeat.sol
  line: 29
  has: erc20.transferFrom(_from[i],_to[i],_value[i].sub(serviceCharge));
  says: the tokens are taken from the user's own account through its allowance
  for:
  - what
  - whose
- id: match-free
  source: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  file: MincedMeat.sol
  lines:
  - 36
  - 40
  has: if(getVerifySignatureResult(_from,_to,_value, _r, _s, _v,_contractAddress) == _from){
  says: without a service charge, the same comparison decides whether transferFrom runs
  for:
  - evidence-1
  - justification
  - what
  - whose
- id: entry
  source: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  file: MincedMeat.sol
  line: 18
  has: public onlyAllowCallers{
  says: transactionChannel carries the caller-list guard
  for:
  - evidence-2
- id: gate
  source: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  file: MincedMeat.sol
  line: 90
  has: require(allowCallers[msg.sender],'No call permission');
  says: only addresses on the caller list can send the call that checks the signature
  for:
  - evidence-2
  - what
- id: add-caller
  source: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  file: MincedMeat.sol
  lines:
  - 63
  - 65
  has: allowCallers[_caller] = true;
  says: an owner puts addresses on the caller list
  for:
  - evidence-2
- id: caller-live
  call: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  fn: allowCallers(address)(bool)
  args:
  - '0xd7c8cfd4340a97bfdf6cf48ee9d8199be2f5efb0'
  is: true
  says: the sender of the cited transaction is an allowed caller at the block
  for:
  - evidence-3
  - what
- id: open
  call: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  from: '0xd7c8cfd4340a97bfdf6cf48ee9d8199be2f5efb0'
  is: 0x
  says: a call by that allowed caller passes the guard at the block
  data: '0x97ecc80b00000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  for:
  - what
- id: gate-user
  call: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  fn: transactionChannel(address[],address[],uint256[],bytes32[],bytes32[],uint8[],address)
  args:
  - []
  - []
  - []
  - []
  - []
  - []
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  from: '0x26f80ac017e8d1eb77a8b312ad9531ac481e9b81'
  reverts_with: No call permission
  says: the same call sent by the user who signed the cited transfer is refused
  for:
  - what
- id: user-not-caller
  call: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  fn: allowCallers(address)(bool)
  args:
  - '0x26f80ac017e8d1eb77a8b312ad9531ac481e9b81'
  is: false
  says: that user is not an allowed caller
  for:
  - what
- id: owner-live
  call: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  fn: owners(address)(bool)
  args:
  - '0xc8e71e5b78113adca7fb5f61992cdc80f8abdfae'
  is: true
  says: 0xc8e7…dfae is an owner at the block and can add allowed callers
  for:
  - notes
- id: owner-eoa
  code: '0xc8e71e5b78113adca7fb5f61992cdc80f8abdfae'
  is: empty
  says: that owner is an ordinary account
  for:
  - notes
- id: direct
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  data: '0xa9059cbb000000000000000000000000328c841a827b93c03983ea54d4bec7b24727f1170000000000000000000000000000000000000000000000000000000000000001'
  from: '0x26f80ac017e8d1eb77a8b312ad9531ac481e9b81'
  is: 0x
  says: the user can transfer its USDT directly at the block, with no signature
  for:
  - action
  - justification
  - what
- id: tx
  tx: '0xf126c0c1488f88255d95158d43d0882adfded803c45b1dd77c5093edc9c60d26'
  to: '0x7af27db2ed4e6875a01a04db71741d699c661648'
  ok: true
  says: a successful call to this contract
  for:
  - evidence-3
- id: tx-from
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x00000000000000000000000026f80ac017e8d1eb77a8b312ad9531ac481e9b81'
  - '0x000000000000000000000000d7c8cfd4340a97bfdf6cf48ee9d8199be2f5efb0'
  from: 12644446
  to: 12644446
  count: 1
  says: in that block the user's USDT pays the service charge to the sender, the allowed caller
  for:
  - evidence-3
- id: "pays"
  source: "0x7af27db2ed4e6875a01a04db71741d699c661648"
  file: "MincedMeat.sol"
  line: 28
  has: "erc20.transferFrom(_from[i],tx.origin,serviceCharge);"
  says: "the charge goes to the account that sends the transaction"
  for:
  - what
  - justification
- id: "rate"
  call: "0x7af27db2ed4e6875a01a04db71741d699c661648"
  fn: "serviceCharges(address)(uint256)"
  args: ["0xdac17f958d2ee523a2206206994597c13d831ec7"]
  is: "2000000"
  says: "the charge on USDT is 2 USDT at the block"
  for:
  - what
  - justification
- id: "charge"
  logs: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  topics: ["0x00000000000000000000000026f80ac017e8d1eb77a8b312ad9531ac481e9b81", "0x000000000000000000000000d7c8cfd4340a97bfdf6cf48ee9d8199be2f5efb0"]
  from: 12644446
  to: 12644446
  count: 1
  says: "the last transfer paid the sender its 2 USDT"
  for:
  - notes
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
- who: r-7af27db2, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: it does not start with a verb, and it can be read as advice to move tokens out before
    migrating. It should say: Warn users before their accounts take real code that signed transfers will stop and
    that they should transfer tokens directly. (the card was edited after this answer)'
- who: reader-205, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MincedMeat, a token relay: a user signs a transfer, only an address on the caller list can send it,
    and a direct transfer does the same: PQ-19, INFORMATIONAL, liveness, no-vouch for users who are not on the list.
    The path is open. Mine after the refuter''s objection: the action''s wording.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. MincedMeat, a token relay: a user signs a transfer, only an address on the caller list can send it, and a direct transfer does the same: PQ-19, INFORMA"
  claims: "72561afb0619328a45905a7dee847c6627e0865f6578ee30aa67d26f55fa8e40"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the caller sends the call and takes 2 USDT, so it calls the user's wallet first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The caller sends the call and takes 2 USDT, so by the sender ruling it can call the user's wallet first: covered."
  claims: "2c0679c15a3d332c7cd60d3e94b3a2464ed9636e5f9dc4989afdd9c13cf8669e"
related: []
---

## What happens

MincedMeat moves a user's approved tokens when an allowed caller submits the user's ECDSA signature. On USDT the account that sends the transaction takes a charge of 2 USDT from each transfer, so it loses if the signature fails and can call the user's wallet first.

## Evidence

- [getVerifySignatureResult](https://etherscan.io/address/0x7af27db2ed4e6875a01a04db71741d699c661648#code) recovers the signer with ECDSA; tokens move only if it is the user named in the call.
- [transactionChannel](https://etherscan.io/address/0x7af27db2ed4e6875a01a04db71741d699c661648#code) accepts calls only from addresses that an owner put on its caller list.
- [This transaction](https://etherscan.io/tx/0xf126c0c1488f88255d95158d43d0882adfded803c45b1dd77c5093edc9c60d26), sent by an allowed caller, moves a user's USDT on that user's signature.

## Reviewer notes

### Mechanism

transactionChannel (lines 18-33, onlyAllowCallers) takes arrays of users, recipients, amounts and signatures and one token. For each entry it calls getVerifySignatureResult (lines 43-45), a plain ecrecover over the prefixed hash of user, recipient, amount and token, and compares the result with the user named in the call (line 27 when the token has a service charge, line 37 when it has none). On a match it calls the token's transferFrom out of the user's allowance, with the charge going to tx.origin. On a mismatch the entry is skipped without a revert. There is no ERC-1271 or code-size branch. Once the user's account has real code the recovery returns nothing, so the entry is skipped. The user loses the relayed transfer, but keeps its tokens and can call the token's transfer itself. The caller sends the call and takes 2 USDT, so it loses by a failure and can call the user's wallet first, whose code vouches. All six uses (XATU) were on USDT; a token without a charge would pay the sender nothing. State: at least one allowed caller is on the list and an ordinary account is an owner that can add others, so the path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a path closed for good: an allowed caller is on the list, its call with empty arrays passes the guard, and an owner can add callers (lines 63-65). There is no pause, date or cap in the source.
- Ruled out: a user who can send the checking call: the signer of the cited transaction is not on the caller list and its call reverts with No call permission. A user who is also an allowed caller could send its own signed transfer.
- Ruled out: an only way out: the signature moves tokens that sit in the user's own account, so the user can transfer them directly.
- Ruled out: a signature relied on earlier: the signature is checked in the same call that moves the tokens.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover, which forwards the remaining gas.
- Ruled out: getVerifySignatureByRandom (lines 48-50) also recovers an address, but it is a view that no function of this contract calls.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
