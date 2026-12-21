---
id: orchidlottery-f28ee367-signed-shortcut-lost
format: 2
title: Orchid lottery tickets stop paying once the signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a signer moves to real code; the signer can pay the pot out with give and the funder
  with pull.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  name: OrchidLottery
  project: orchid
  code: verified
  code_url: https://etherscan.io/address/0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell signers to pay recipients with give, or funders to fund a fresh signer with push, before a signer's
  account takes real code.
evidence_level: source
checks:
- id: team
  source: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  file: OrchidLottery.sol
  line: 2
  has: The Orchid Authors
  says: the verified source is copyright the Orchid authors
  for:
  - project
- id: ticket
  source: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  file: OrchidLottery.sol
  line: 297
  has: bytes32 ticket = keccak256(abi.encode(commit, nonce, funder, amount, ratio, start, range, target, receipt));
  says: the ticket binds the funder, amount, ratio, window, recipient and receipt
  for:
  - what
- id: win
  source: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  file: OrchidLottery.sol
  lines:
  - 293
  - 294
  has: require(keccak256(abi.encodePacked(reveal)) == commit); require(uint256(keccak256(abi.encodePacked(reveal,
    nonce))) >> 128 <= ratio);
  says: grab requires the reveal to open the commit and the win ratio to pass
  for:
  - what
- id: recover
  source: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  file: OrchidLottery.sol
  line: 298
  has: address signer = ecrecover(keccak256(abi.encodePacked(
  says: grab recovers the ticket's signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: nonzero
  source: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  file: OrchidLottery.sol
  line: 299
  has: require(signer != address(0));
  says: a recovery that returns no address makes grab revert
  for:
  - evidence-1
  - what
- id: pays
  source: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  file: OrchidLottery.sol
  line: 325
  has: take(funder, signer, amount, target, receipt);
  says: grab pays from the pot of the funder and the recovered signer
  for:
  - evidence-1
  - what
- id: pay
  source: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  file: OrchidLottery.sol
  lines:
  - 250
  - 267
  has: require(token_.transfer(target, amount));
  says: take debits the pot and transfers its tokens to the recipient
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: give
  source: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  file: OrchidLottery.sol
  lines:
  - 328
  - 331
  has: address signer = msg.sender;
  says: give runs the same payment with the caller as signer, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pull
  source: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  file: OrchidLottery.sol
  lines:
  - 333
  - 337
  has: take(funder, signer, amount, target, pot);
  says: the funder's pull takes the unescrowed amount with no unlock check
  for:
  - justification
- id: push
  source: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  file: OrchidLottery.sol
  lines:
  - 196
  - 206
  has: require(token_.transferFrom(funder, address(this), total));
  says: the caller funds its own pot for a signer it names, paying its own tokens
  for:
  - action
  - whose
- id: token
  call: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  fn: what()(address)
  is: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  says: the lottery's pots use this token
  for:
  - evidence-3
- id: token-name
  call: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  fn: name()(string)
  is: TestToken
  says: the token is named TestToken
  for:
  - evidence-3
- id: token-symbol
  call: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  fn: symbol()(string)
  is: OTT
  says: the token's symbol is OTT
  for:
  - evidence-3
- id: balance
  call: '0xff9978b7b309021d39a76f52be377f2b95d72394'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  is: '9999281917285739893'
  says: the lottery holds 9.99928 OTT at the block
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns no address for an account with real code, keeps EIP-7702 delegations, and lets the account's
    own code vouch
  for:
  - action
  - evidence-3
  - justification
  - what
- id: allgas
  bytecode: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  has: 6020604051602081039080840390855afa
  says: the ecrecover STATICCALL takes GAS just before the call
  for:
  - notes
- id: no1271
  selector: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime has no ERC-1271 selector
  for:
  - notes
- id: noupgrade
  selector: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  fn: upgradeTo(address)
  absent: true
  says: the runtime has no upgradeTo selector
  for:
  - notes
- id: owner
  call: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  fn: owner()(address)
  reverts: true
  says: owner() reverts at the block
  for:
  - notes
- id: admin
  call: '0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239'
  fn: admin()(address)
  reverts: true
  says: admin() reverts at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f28ee367, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-171, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: moved: Orchid lottery (verified source) is not PQ-15: grab recovers the ticket signer and pays the
    recipient in the same call, and the signer can already empty the pot to itself with give (the funder can pull
    it), so nothing another party relied on is lost by migrating. A signer whose account takes real code loses the
    signed ticket path, but give keeps the payment open; PQ-19 signed-shortcut-lost, migration notice, INFORMATIONAL.
    The lottery holds 9.99928 TestToken (OTT), an unpriced token, so value.usd is 0. Fix: keep the EIP-7702 delegation,
    or pay with give before taking real code. Refuter agreed; confirmed (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: grab recovers the ticket signer with ecrecover and pays from that signer's pot, while give pays the same pot with msg.sender as signer and no signature; the signer is the one who loses and can vouch, so the PQ-19 migration notice holds."
  claims: "9c416e1623c26c58fcb5694c74ee63f5e95890e2bdd816649e355db1218215d7"
related: []
---

## What happens

This Orchid lottery pays a recipient from a funder's pot for a winning ticket its signer signed with ECDSA. If the signer's account takes real code, its tickets stop paying; an EIP-7702 delegation still works, the signer's own code can vouch, and it can still pay by calling give.

## Evidence

- [grab](https://etherscan.io/address/0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239#code) recovers the ticket's signer with ecrecover, rejects a zero result and pays from that signer's pot.
- [give](https://etherscan.io/address/0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239#code) runs the same payment with the caller as signer, with no signature.
- The [lottery](https://etherscan.io/address/0xf28ee3675d0c9fe8f29abd25da4ae0d940fe8239#code) holds 9.99928 of TestToken (OTT), the token its pots use; [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns no address for an account with real code and keeps EIP-7702 delegations.

## Reviewer notes

### Mechanism

grab (lines 284-326) checks reveal against commit and the win ratio (293-294), hashes the ticket over commit, nonce, funder, amount, ratio, start, range, target and receipt (297), recovers the signer with ecrecover over the eth-signed hash (298) and requires a non-zero result (299). It records the ticket per target (302-317) and calls take(funder, signer, amount, target, receipt) (325), which pays target from lotteries_[funder].pots_[signer] (270) up to pot.amount_ of token_ (250-267). Under EIP-8151 ecrecover returns no address for an account with real code (an EIP-7702 delegation still recovers), so require(signer != address(0)) reverts and tickets stop paying. The amended text lets the signer's own account vouch for a signature from its code in the transaction that checks it, once its code runs first. give (328-331) runs the same take with signer = msg.sender, so the signer pays a recipient from its pot by a direct call with no signature. The funder withdraws pot.amount_ at once through pull (333-337, debiting amount_ with no unlock check at 250-259); only escrow waits for warn plus one day (340-345, 354-370). A recipient holding tickets relies on nothing the signer or funder could not already take back, so migrating adds nothing: this is the migration notice, not a rated finding. The ecrecover STATICCALL forwards all remaining gas (runtime bytes 6020604051602081039080840390855afa), and the runtime has no ERC-1271 selector.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A signature another party relies on that the signer cannot take back (signature-rechecked): grab checks the ticket and pays in the same call (lines 298-325), and the signer can move pot.amount_ to a target with give (328-331) while the funder can withdraw it with pull (333-337), so migrating adds nothing.
- Ruled out: An ERC-1271 path for a signer with real code: the runtime has no isValidSignature selector (0x1626ba7e).
- Ruled out: A fixed gas amount: the ecrecover STATICCALL takes GAS just before the call (runtime bytes 6020604051602081039080840390855afa).
- Ruled out: An update path: the contract is not upgradeable, no upgrade selector is present, and owner() and admin() revert.
- Ruled out: A path closed for good: push (lines 196-206) lets a funder open a pot for a signer it names, so the ticket path stays open.
- Ruled out: A third party taking a pot: grab needs the pot signer's signature (lines 298-299) and give uses the caller as signer (lines 328-331).
- Ruled out: The amended EIP-8151: the signer whose tickets stop paying is the one whose own account can vouch for the signature, and an EIP-7702 delegation still recovers.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
