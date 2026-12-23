---
id: dolacore-0a00b643-signed-shortcut-lost
format: 2
title: Senders whose accounts take real code lose DolaCore's relayed transfers
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing locks: the tokens stay in the sender''s account, which can transfer them directly.'
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  name: DolaCore
  code: verified
  code_url: https://etherscan.io/address/0x0a00b643a01488cc24ed92cbff0fc7de15fe7707#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell senders to switch to the token's own transfer before their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  file: DolaCore.sol
  line: 13
  has: address recovered = ecrecover(hash, v, r, s);
  says: the signature is recovered with ecrecover, forwarding all gas
  for:
  - evidence-1
  - what
- id: compare
  source: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  file: DolaCore.sol
  line: 14
  has: return signerAddress == recovered;
  says: the recovered address must equal the named signer
  for:
  - evidence-1
  - what
- id: sender
  source: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  file: DolaCore.sol
  line: 116
  has: require(isValidSignature(requestHash, request.senderAddress, signature), "INVALID_REQUEST_SIGNATURE");
  says: a transfer runs when the signature recovers to the sender named in the request
  for:
  - action
  - evidence-1
  - justification
  - what
- id: relayer
  source: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  file: DolaCore.sol
  line: 113
  has: require(request.relayerAddress == msg.sender, "REQUEST_INVALID");
  says: the caller must be the relayer named in the request
  for:
  - evidence-2
  - what
- id: fields
  source: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  file: DolaCore.sol
  lines:
  - 38
  - 47
  has: '"address relayerAddress,"'
  says: the signed request names the relayer, so the sender chooses who may submit it
  for:
  - evidence-2
- id: epoch
  source: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  file: DolaCore.sol
  line: 111
  has: require(requestEpoch[request.senderAddress][request.relayerAddress] <= request.salt, "REQUEST_INVALID");
  says: the only other guard is a counter per sender and relayer
  for:
  - what
- id: pull
  source: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  file: DolaCore.sol
  lines:
  - 118
  - 125
  has: calldatacopy(36, 4, 96)
  says: the call passes sender, receiver and value to the token's transferFrom
  for:
  - evidence-1
  - justification
  - what
- id: fee
  source: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  file: DolaCore.sol
  lines:
  - 145
  - 148
  has: calldatacopy(68, 100, 64)
  says: a second transferFrom from the same sender takes the relayer and the fee
  for:
  - notes
- id: token
  call: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  fn: TOKEN_ADDRESS()(address)
  is: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  says: the token moved is 0x89d24a6b
  for:
  - what
- id: token-name
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: name()(bytes32)
  is: '0x44616920537461626c65636f696e2076312e3000000000000000000000000000'
  says: the token names itself Dai Stablecoin v1.0
  for:
  - what
- id: token-open
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: stopped()(bool)
  is: false
  says: the token is not stopped at the block
  for:
  - what
- id: pull-today
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: transferFrom(address,address,uint256)(bool)
  args:
  - '0xa5bec93ca6416eb03f41a392f6581557ca058624'
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  is: true
  says: at the block this contract can still pull the token from a past sender
  for:
  - what
- id: direct
  call: '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - 5
  from: '0xa5bec93ca6416eb03f41a392f6581557ca058624'
  is: true
  says: the same past sender can transfer the token directly, with no signature
  for:
  - action
  - justification
  - what
- id: past
  tx: '0x9cb8a865adf0c30ee984ee6c4cd2db51227e0ee31a05b8e2f184a37a9d369f16'
  to: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  ok: true
  says: a relayer submitted a sender's signed transfer and it succeeded
  for:
  - evidence-3
- id: past-epoch
  call: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  fn: requestEpoch(address,address)(uint256)
  args:
  - '0xa5bec93ca6416eb03f41a392f6581557ca058624'
  - '0xd0ba073bee6dc9e710ddc15d3f583c5bbbc0788a'
  is: 10
  says: the counter of that sender and relayer is 10, so signed transfers ran
  for:
  - evidence-3
- id: self
  call: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  fn: executeTransfer((address,address,uint256,address,uint256,uint256),bytes)()
  args:
  - - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
    - 0
    - 0
  - '0x3c2720566891e861754baa07206a50ba99f3b66f3c05625b54de611989a12d5e50c5fb8373f9ffd395a15b580c6633e5715e9724f12f12abba708c0d4e76cb6f1c'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  override:
    '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359':
      code: '0x600160005260206000f3'
  says: with the token stubbed to accept, a sender that names itself as relayer submits its own signed request and
    it passes
  for:
  - evidence-2
- id: other-relayer
  call: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  fn: executeTransfer((address,address,uint256,address,uint256,uint256),bytes)()
  args:
  - - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - '0x1111111111111111111111111111111111111111'
    - 0
    - 0
  - '0x80488f24ce3083c5935d27167302b6d241e3d30cb0e2dcf74257074b7d525d435e7e67e1ab535fe1eeeabc0ca1321ceacf905dea7f28d3670cffa30f6647922d1b'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: REQUEST_INVALID
  says: the sender cannot submit a request that names another relayer
  for:
  - evidence-2
- id: named-relayer
  call: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  fn: executeTransfer((address,address,uint256,address,uint256,uint256),bytes)()
  args:
  - - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - '0x1111111111111111111111111111111111111111'
    - 0
    - 0
  - '0x80488f24ce3083c5935d27167302b6d241e3d30cb0e2dcf74257074b7d525d435e7e67e1ab535fe1eeeabc0ca1321ceacf905dea7f28d3670cffa30f6647922d1b'
  from: '0x1111111111111111111111111111111111111111'
  is: 0x
  override:
    '0x89d24a6b4ccb1b6faa2625fe562bdd9a23260359':
      code: '0x600160005260206000f3'
  says: with the token stubbed to accept, the named relayer submits that same request and it passes
  for:
  - what
- id: wrong-sig
  call: '0x0a00b643a01488cc24ed92cbff0fc7de15fe7707'
  fn: executeTransfer((address,address,uint256,address,uint256,uint256),bytes)()
  args:
  - - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
    - '0x2222222222222222222222222222222222222222'
    - 5
    - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
    - 0
    - 0
  - '0x80488f24ce3083c5935d27167302b6d241e3d30cb0e2dcf74257074b7d525d435e7e67e1ab535fe1eeeabc0ca1321ceacf905dea7f28d3670cffa30f6647922d1b'
  from: '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: INVALID_REQUEST_SIGNATURE
  says: a signature that does not recover to the sender for this request is refused
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless its own code vouched in that transaction;
    a delegation still recovers
  for:
  - action
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0a00b643, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DolaCore relays transfers of the old Dai: the sender signs a request that names a relayer, and that
    relayer sends executeTransfer. The sender can name itself, so it can send the checking call: covered, no unfixed
    (15:00 interim; the census said third-party). PQ-19, INFORMATIONAL, liveness; the direct token transfer works
    too. The refuter agreed; no correction by the reader.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. DolaCore relays transfers of the old Dai: the sender signs a request that names a relayer, and that relayer sends executeTransfer. The sender can name"
  claims: "2b8a16bdf1b46badcb1c0ff683591f92c5cc168da71844111ceccad8486780b9"
related: []
---

## What happens

DolaCore lets a relayer move a sender's Dai Stablecoin v1.0 on the sender's ECDSA signature. This path is open. If the sender's account takes real code, its signature stops counting unless that account vouches for it. The sender can still transfer directly.

## Evidence

- [executeTransfer](https://etherscan.io/address/0x0a00b643a01488cc24ed92cbff0fc7de15fe7707#code) requires ecrecover to return the sender named in the request, then pulls that sender's tokens.
- [The caller](https://etherscan.io/address/0x0a00b643a01488cc24ed92cbff0fc7de15fe7707#code) must be the relayer the sender signed for; a sender can name itself and submit its own request.
- [A relayer's transaction](https://etherscan.io/tx/0x9cb8a865adf0c30ee984ee6c4cd2db51227e0ee31a05b8e2f184a37a9d369f16) carried out a sender's signed transfer.

## Reviewer notes

### Mechanism

executeTransfer (DolaCore.sol, lines 109-172) checks a counter per sender and relayer (111), requires msg.sender to be request.relayerAddress (113), hashes the six request fields (115) and requires ecrecover to return request.senderAddress (13-14, 116). It then calls transferFrom on TOKEN_ADDRESS twice: the value to the receiver and the fee to the relayer (118-168), and raises the counter (171). The signer is the sender, who is also the one who loses the path. The sender picks the relayer in what it signs, and nothing stops it from naming itself: the simulated call from the sender passes. Its account code then runs first and can vouch in that transaction, and no other party's signature is needed, so the amended text covers this contract. A request that names another relayer is sent by that relayer, in whose transaction the sender's code may not have run; the sender then signs a request naming itself or calls transfer on the token.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a sender with code: isValidSignature is an internal function that only compares ecrecover's result (lines 8-15).
- Ruled out: a closed path: the contract has no pause, owner, date or cap; the token is not stopped, and a pull from a past sender succeeds at the block.
- Ruled out: a signer that cannot send the checking call: a sender naming itself as relayer passes (self); only a request naming another relayer is refused to it (other-relayer).
- Ruled out: another party that relies on the signature: the signature is checked in the same call that moves the tokens and pays the fee.
- Ruled out: a fixed gas amount: the Solidity ecrecover builtin forwards all gas, and both token calls forward all gas.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
