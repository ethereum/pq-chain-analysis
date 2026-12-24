---
id: proxy-313d0b73-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed transfers sent by a relayer
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the approved sender's side earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  name: Proxy
  code: verified
  code_url: https://etherscan.io/address/0x313d0b73c22c2a4adadbb434c4b8332d254643e4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders, before their accounts take real code, to use the token's own transfer instead of signed transfers.
evidence_level: source
checks:
- id: gate-1
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  line: 117
  has: if (!_senders[_msgSender()]) {
  says: proxyTransfer with a permit refuses a caller without the sender role
  for:
  - evidence-2
  - what
- id: gate-2
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  line: 159
  has: if (!_senders[_msgSender()]) {
  says: proxyTransfer refuses a caller without the sender role
  for:
  - evidence-2
  - what
- id: gate-3
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  line: 192
  has: if (!_senders[_msgSender()]) {
  says: the batch proxyTransfer refuses a caller without the sender role
  for:
  - evidence-2
  - what
- id: gate-4
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  line: 242
  has: if (!_senders[_msgSender()]) {
  says: paidProxyTransfer with a permit refuses a caller without the sender role
  for:
  - evidence-2
  - what
- id: gate-5
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  line: 287
  has: if (!_senders[_msgSender()]) {
  says: paidProxyTransfer refuses a caller without the sender role
  for:
  - evidence-2
  - what
  - justification

- id: gate-6
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  line: 323
  has: if (!_senders[_msgSender()]) {
  says: the batch paidProxyTransfer refuses a caller without the sender role
  for:
  - evidence-2
  - what
- id: recover
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  line: 180
  has: address signer = ECDSA.recover(hash, signature.v, signature.r, signature.s);
  says: the transfer's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  lines:
  - 181
  - 183
  has: if (signer != from) {
  says: the call reverts unless the recovered address is the holder named in the transfer
  for:
  - evidence-1
  - justification
  - what
- id: recover-paid
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  line: 309
  has: address signer = ECDSA.recover(hash, signature.v, signature.r, signature.s);
  says: the paid transfer's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match-paid
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  lines:
  - 310
  - 312
  has: if (signer != from) {
  says: the paid call reverts unless the recovered address is the holder
  for:
  - evidence-1
  - justification
  - what
- id: precompile
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library calls ecrecover and forwards the gas it has
  for:
  - evidence-1
  - what
- id: move
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  line: 186
  has: c.transferFrom(from, to, value);
  says: the holder's own tokens move to the recipient the holder signed for
  for:
  - evidence-1
  - whose
  - justification

- id: grant
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  lines:
  - 84
  - 86
  has: function grantSenderRole(address account) external onlyOwner() {
  says: the owner can approve further senders
  for:
  - evidence-2
- id: token
  call: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  fn: tokenContract()(address)
  is: '0xc5f0f7b66764f6ec8c8dff7ba683102295e16409'
  says: the contract moves one token, at 0xc5f0…6409
  for:
  - what
- id: token-name
  call: '0xc5f0f7b66764f6ec8c8dff7ba683102295e16409'
  fn: name()(string)
  is: First Digital USD
  says: that token is First Digital USD
  for:
  - what
- id: unpaused
  call: '0xc5f0f7b66764f6ec8c8dff7ba683102295e16409'
  fn: paused()(bool)
  is: false
  says: the token is not paused
  for:
  - what
- id: unfrozen
  call: '0xc5f0f7b66764f6ec8c8dff7ba683102295e16409'
  fn: frozen(address)(bool)
  args:
  - '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  is: false
  says: the token has not frozen this contract
  for:
  - what
- id: owner
  call: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  fn: owner()(address)
  is: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  says: the owner is 0xe3a5…d03c
  for:
  - notes
- id: owner-sender
  call: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  fn: hasSenderRole(address)(bool)
  args:
  - '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: true
  says: the owner is itself an approved sender
  for:
  - evidence-2
  - what
  - justification

- id: owner-eoa
  code: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: empty
  says: the owner is an account without code
  for:
  - notes
- id: owner-nonce
  nonce: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: 65
  says: the owner has sent 65 transactions
  for:
  - notes
- id: outsider
  call: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  data: '0xd33a334000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  reverts_with: '0xbca57e36'
  says: a token holder that is not an approved sender is refused, even with an empty batch
  for:
  - evidence-2
  - what
- id: sender-passes
  call: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  data: '0xd33a334000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xe3a5c73d02621d4d91409cc28803a933bd12d03c'
  is: 0x
  says: the same empty batch from the owner passes, so the sender check lets it in
  for:
  - what
- id: direct-code
  source: '0xa6b2c3d2910246fb0adb02e5f6b39e29026e6d50'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 118
  - 120
  has: _transfer(owner, to, amount);
  says: the token's transfer moves the caller's tokens without a signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: direct
  call: '0xc5f0f7b66764f6ec8c8dff7ba683102295e16409'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  - '1'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  is: true
  says: a holder's direct transfer succeeds with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: no-1271
  selector: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - what
- id: holds-none
  call: '0xc5f0f7b66764f6ec8c8dff7ba683102295e16409'
  fn: balanceOf(address)(uint256)
  args:
  - '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  is: 0
  says: the contract holds none of the token
  for:
  - notes
- id: fee-recipient
  source: '0x313d0b73c22c2a4adadbb434c4b8332d254643e4'
  file: contracts/Proxy.sol
  line: 279
  has: c.transferFrom(from, recepient, fee);
  says: the paid call sends the signed fee to the recipient the sender names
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
- who: r-313d0b73, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: A relay for First Digital USD: the holder signs a transfer, and only a sender approved by the owner
    can send the call that recovers the signature. A holder whose account takes real code loses the relayed transfer
    and can still transfer directly. PQ-19, INFORMATIONAL, liveness, unfixed: no-vouch (15:00 interim); the census
    said third-party. The refuter agreed; no correction by the reader.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. A relay for First Digital USD: the holder signs a transfer, and only a sender approved by the owner can send the call that recovers the signature. A ho"
  claims: "0f3272b9874eec643b1e35a590d7689fb9bf8330fe3b1d7462addf332d54f78c"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the approved sender sends the paid call and names the fee recipient, so it can call the holder's wallet first and the wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the approved sender's side earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "c2538784ca9b7b3ab1d3fca0010d9aa1ae15d08ec5ec36e36021adf0dfa10366"

related: []
---

## What happens

Approved senders can relay First Digital USD transfers holders sign with ECDSA; the path is open. A holder whose account takes real code loses it; an EIP-7702 delegation keeps working. The approved sender earns the fee and can call the signer's wallet first. Direct transfers stay open.

## Evidence

- [proxyTransfer and paidProxyTransfer](https://etherscan.io/address/0x313d0b73c22c2a4adadbb434c4b8332d254643e4#code) recover the signer with ECDSA and revert unless it is the holder whose tokens move.
- [Each transfer function](https://etherscan.io/address/0x313d0b73c22c2a4adadbb434c4b8332d254643e4#code) refuses a caller that the owner has not approved as a sender; the owner itself is approved.
- [transfer](https://etherscan.io/address/0xa6b2c3d2910246fb0adb02e5f6b39e29026e6d50#code) on the token moves the caller's tokens with no signature.

## Reviewer notes

### Mechanism

Three proxyTransfer and three paidProxyTransfer overloads (Proxy.sol lines 112-367) each start with a check that msg.sender has the sender role. Each hashes an EIP-712 struct (from, to, value, deadline, the holder's current balance, and a fee in the paid ones), recovers the signer with OpenZeppelin ECDSA.recover and reverts with ProxyInvalidSigner unless it equals from. Then transferFrom moves the holder's tokens; the paid ones also move the signed fee to an address the sender names. The first overload of each kind also submits the holder's permit to the token, itself an ECDSA check; the others rely on an allowance given earlier. Under EIP-8151 the recovery returns nothing for a holder with real code and the library reverts. The approved sender sends the call and its side earns the signed fee to the recipient it names (the paid calls transfer the fee to the recipient the sender passes (check fee-recipient)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The owner (an account without code, 65 transactions sent) is an approved sender and can add or remove others with grantSenderRole and revokeSenderRole. The contract is not an upgradeable proxy despite its name: it is a transfer relay.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the code has no isValidSignature selector and every overload uses ECDSA.recover.
- Ruled out: the holder sending the checking call: a holder without the sender role is refused (an empty batch reverts for a large holder and passes for the owner). A holder that the owner approves as a sender could send it; the card is about the others.
- Ruled out: a closed path: the owner is an approved sender, the token is not paused and has not frozen this contract, and the contract has no pause of its own.
- Ruled out: a signature rechecked later: it is checked in the same call that moves the tokens, and nothing is stored.
- Ruled out: a fixed gas amount: ecrecover is called through Solidity, which forwards the gas it has.
- Ruled out: a stored key: the recovered address is compared with the holder named in the call.
- Ruled out: funds held: the contract holds none of the token and moves holders' tokens by allowance.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
