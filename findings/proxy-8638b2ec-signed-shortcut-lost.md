---
id: proxy-8638b2ec-signed-shortcut-lost
format: 2
title: Relayed token transfers stop for users whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the allowed sender of proxyTransfer earns nothing, so no-vouch stays."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x8638b2ec23d4119e462803c097b20237d33c46ac#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell users, before their accounts take real code, that signed transfers will stop here and to transfer on
  the token directly.
evidence_level: source
checks:
- id: gate1
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  line: 106
  has: if (!_senders[_msgSender()]) {
  says: proxyTransfer with a permit refuses a caller that is not an allowed sender
  for:
  - evidence-2
  - justification
  - what
- id: gate2
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  line: 149
  has: if (!_senders[_msgSender()]) {
  says: proxyTransfer refuses a caller that is not an allowed sender
  for:
  - evidence-2
  - justification
  - what
- id: gate3
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  line: 183
  has: if (!_senders[_msgSender()]) {
  says: the batch proxyTransfer refuses a caller that is not an allowed sender
  for:
  - evidence-2
  - justification
  - what
- id: gate4
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  line: 234
  has: if (!_senders[_msgSender()]) {
  says: paidProxyTransfer with a permit refuses a caller that is not an allowed sender
  for:
  - evidence-2
  - justification
  - what
- id: gate5
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  line: 280
  has: if (!_senders[_msgSender()]) {
  says: paidProxyTransfer refuses a caller that is not an allowed sender
  for:
  - evidence-2
  - justification
  - what
- id: gate6
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  line: 317
  has: if (!_senders[_msgSender()]) {
  says: the batch paidProxyTransfer refuses a caller that is not an allowed sender
  for:
  - evidence-2
  - justification
  - what
- id: recover
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  lines:
  - 170
  - 173
  has: if (signer != from) {
  says: proxyTransfer recovers the signer with ECDSA and refuses one that is not the token holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-paid
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  lines:
  - 302
  - 305
  has: if (signer != from) {
  says: paidProxyTransfer makes the same comparison
  for:
  - evidence-1
  - what
- id: move
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  lines:
  - 308
  - 309
  has: c.transferFrom(from, to, value);
  says: after the check, paidProxyTransfer moves the signer's tokens to the recipient and a fee to recepient
  for:
  - evidence-3
  - justification
  - whose
- id: no-fee
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  lines:
  - 100
  - 225
  has: c.transferFrom(from, to, value);
  says: the three proxyTransfer variants move only the holder's tokens and pay the sender nothing
  for:
  - justification
  - what
- id: paid-fee
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  lines:
  - 227
  - 359
  has: c.transferFrom(from, recepient, fee);
  says: the three paidProxyTransfer variants pay a fee to recepient, an address the caller names
  for:
  - justification
  - what
- id: ozrec
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 142
  - 145
  has: if (signer == address(0)) {
  says: a recovery that returns nothing is treated as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: grant
  source: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  file: contracts/Proxy.sol
  lines:
  - 72
  - 74
  has: function grantSenderRole(address account) external onlyOwner()
  says: the owner can add allowed senders
  for:
  - notes
- id: owner
  call: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  fn: owner()(address)
  is: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  says: the owner at the block
  for:
  - notes
- id: sender
  call: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  fn: hasSenderRole(address)(bool)
  args:
  - '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: true
  says: the owner's account is an allowed sender at the block
  for:
  - evidence-3
  - what
- id: user-not
  call: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  fn: hasSenderRole(address)(bool)
  args:
  - '0x61e13a30956cfb39f9c5a47c49a59bfb9d89d934'
  is: false
  says: a user whose signed transfer was submitted here is not an allowed sender at the block
  for:
  - what
- id: sender-eoa
  code: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: empty
  says: the owner's account has no code at the block
  for:
  - notes
- id: ok
  call: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  data: '0xb7a7e4540000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000f04448767c7632333cd986f394a61bc51676d92f00000000000000000000000061e13a30956cfb39f9c5a47c49a59bfb9d89d934000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001bd739eff39a07d6f6cddee1d794ea6790da6da67bf2a221a33860a1574ee4665d711a08df0c6fe0a7f8220c72ce4db75cb1478e77c19a4e8be626bc2b34b9bd5d'
  from: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: 0x
  says: 'simulated: an allowed sender submits a transfer of zero DAI signed by a test account, and it succeeds at
    the block'
  for:
  - what
- id: ok-paid
  call: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  data: '0x16ca8e170000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000f04448767c7632333cd986f394a61bc51676d92f00000000000000000000000061e13a30956cfb39f9c5a47c49a59bfb9d89d934000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b28000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001cb0fbf88a84fbe32b99922e634c27bc5193ef9f73072e4907764a90f2712712f36f6a01edbd7dc1ae088244b0e32e60c0f0667472e122dc2c7666cc3972d3db0c000000000000000000000000e3a5c73d02621d4d91409cc28803a933bd12d03c'
  from: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: 0x
  says: 'simulated: the same for a transfer with a fee, both amounts zero'
  for:
  - what
- id: empty
  call: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  data: '0xb7a7e4540000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000f04448767c7632333cd986f394a61bc51676d92f00000000000000000000000061e13a30956cfb39f9c5a47c49a59bfb9d89d934000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b28000000000000000000000000000000000000000000000000000000000000000001d739eff39a07d6f6cddee1d794ea6790da6da67bf2a221a33860a1574ee4665d711a08df0c6fe0a7f8220c72ce4db75cb1478e77c19a4e8be626bc2b34b9bd5d'
  from: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  reverts_with: '0xf645eedf'
  says: 'simulated: the same signed transfer with a signature that recovers nobody is refused as an invalid signature'
  for:
  - action
  - what
- id: self
  call: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  data: '0xb7a7e4540000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000f04448767c7632333cd986f394a61bc51676d92f00000000000000000000000061e13a30956cfb39f9c5a47c49a59bfb9d89d934000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ee6b2800000000000000000000000000000000000000000000000000000000000000001bd739eff39a07d6f6cddee1d794ea6790da6da67bf2a221a33860a1574ee4665d711a08df0c6fe0a7f8220c72ce4db75cb1478e77c19a4e8be626bc2b34b9bd5d'
  from: '0xf04448767c7632333cd986f394a61bc51676d92f'
  reverts_with: '0xbca57e36000000000000000000000000f04448767c7632333cd986f394a61bc51676d92f'
  says: 'simulated: the signer sends its own valid signed transfer and is refused as an unauthorized account'
  for:
  - evidence-2
  - justification
  - what
- id: tx
  tx: '0x49f536b65f2c4bd71445ce78884d7f94778cf709c08b9a538c6cba2b8e2ff26c'
  to: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  ok: true
  says: an allowed sender submitted a user's signed DAI transfer with a fee, and it succeeded
  for:
  - evidence-3
  - whose
- id: direct
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x068aff0444004d474b184337afca15d962a9d697'
  - 898591741846757134
  from: '0x61e13a30956cfb39f9c5a47c49a59bfb9d89d934'
  is: true
  at: 19989605
  says: 'simulated one block before that transaction: the same user makes the same DAI transfer by a direct call
    to the token'
  for:
  - action
  - justification
  - what
- id: no1271
  bytecode: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - action
  - what
- id: noupg
  bytecode: '0x8638b2ec23d4119e462803c097b20237d33c46ac'
  has: 3659cfe6
  absent: true
  says: the upgradeTo selector is not in the code
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8638b2ec, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-205, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The newest of one owner''s five token relays: a user signs a transfer, only a listed sender can send
    it, and the token''s own transfer does the same: PQ-19, INFORMATIONAL, liveness, no-vouch. Open: the owner is
    a listed sender and a signed transfer passes from it. The refuter agreed and showed that no later relay of this
    owner replaced it; nothing changed.'
- who: "reader-205"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. The newest of one owner's five token relays: a user signs a transfer, only a listed sender can send it, and the token's own transfer does the same: PQ-"
  claims: "ac61438d41f04beef9c6cd0a70848562c912bdaf254b2797d0be7f087b963334"
- who: "skylenet:T-01a2a622-3998-733d-91fd-31b02d744550, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; proxyTransfer pays its sender nothing, so no-vouch stays for that path.; checks re-ran on the node at the block"
  claims: "b042593733a618cbfa253a87f3480dd38b786e71bc50094f8e43a8532d40d333"
related: []
---

## What happens

Users sign token transfers, and accounts on a sender list can submit them. The allowed sender of proxyTransfer earns nothing, so no-vouch stays for that path; paidProxyTransfer pays a fee to an address the sender names. Users not on the list cannot send the call; direct transfers still work.

## Evidence

- [proxyTransfer and paidProxyTransfer](https://etherscan.io/address/0x8638b2ec23d4119e462803c097b20237d33c46ac#code) accept only a signature that recovers to the token holder.
- [Both functions](https://etherscan.io/address/0x8638b2ec23d4119e462803c097b20237d33c46ac#code) refuse a caller that is not on the sender list, even when it is the signer.
- An allowed sender submitted a user's [signed DAI transfer](https://etherscan.io/tx/0x49f536b65f2c4bd71445ce78884d7f94778cf709c08b9a538c6cba2b8e2ff26c), with a fee taken from the user.

## Reviewer notes

### Mechanism

proxyTransfer (three variants, lines 100-225) and paidProxyTransfer (three variants, lines 227-359) first require the caller in _senders. Each hashes the token, the holder, the recipient, the amount, the deadline and the holder's token balance (and the fee in the paid variants), recovers the signer with OpenZeppelin ECDSA and requires it to equal the holder named in the call; then it calls transferFrom on the token with the allowance the holder gave this contract. The two permit variants also pass the holder's permit signature to the token, which does its own check. When the recovery returns nothing, ECDSA reverts with ECDSAInvalidSignature. The holder loses the relayed transfer; the allowed sender submits the call. The three proxyTransfer variants pay the sender nothing (only the holder's transfer moves; check no-fee), so under the owner's sender ruling the allowed sender is a set party that loses nothing if the check fails and no-vouch stays for that path. The three paidProxyTransfer variants send a fee to recepient, an address the caller gives (check paid-fee), so the sender can take the fee there; the card stays no-vouch for the unpaid path. An allowed sender that signs for its own tokens can send its own call and vouch; the owner's account (no code) is one such sender at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: its selector is absent and each function compares only the ECDSA result.
- Ruled out: A user that sends the signed call itself: refused unless on the sender list. The owner could add it with grantSenderRole, which would also let it submit other users' transfers; the user cited is not on the list.
- Ruled out: A closed path: the owner's account is an allowed sender at the block, and a simulated zero-DAI signed transfer from it succeeds. The cited transaction is from May 2024; later use was not established.
- Ruled out: Locked funds: the tokens stay in the user's account until the transfer, and a direct transfer needs no signature here; the user sends its own transaction instead.
- Ruled out: A signature relied on earlier and checked later: the signature is checked in the call that uses it.
- Ruled out: A fixed gas amount: the recovery is Solidity's ecrecover in OpenZeppelin ECDSA, which passes the remaining gas.
- Stays no-vouch: the three proxyTransfer variants pay the sender nothing (check no-fee); the paid variants pay recepient, an address the caller names (check paid-fee).
- Ruled out: An upgrade: the code has no delegate call and no upgrade function, so another way to check signatures needs a new contract.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: proxyTransfer pays its sender nothing, so no-vouch stays for that path; paidProxyTransfer pays a fee to an address the caller names.
