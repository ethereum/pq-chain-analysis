---
id: broker-d7b220ba-entry-by-own-signature-only
format: 2
title: Switcheo Broker traders whose accounts take real code can no longer trade
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the coordinator earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  name: Broker
  project: switcheo
  code: verified
  code_url: https://etherscan.io/address/0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell traders to withdraw with announceWithdraw and slowWithdraw before their accounts take real code.
evidence_level: source
checks:
- id: make-sig
  source: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  file: Broker.sol
  line: 701
  has: _recoverAddress(offerHash, _v, _r, _s) == _maker
  says: makeOffer requires the recovered signer to be the maker named in the call
  for:
  - evidence-1
  - justification
  - what
- id: fill-sig
  source: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  file: Broker.sol
  line: 778
  has: _recoverAddress(msgHash, _v, _r, _s) == _filler
  says: fillOffer requires the recovered signer to be the filler named in the call
  for:
  - evidence-1
  - what
- id: fills-sig
  source: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  file: Broker.sol
  line: 843
  has: _recoverAddress(msgHash, _v, _r, _s) == _filler
  says: fillOffers requires the recovered signer to be the filler named in the call
  for:
  - what
- id: recover
  source: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  file: Broker.sol
  line: 1209
  has: return ecrecover(prefixedHash, _v, _r, _s);
  says: the signer is recovered with ecrecover only
  for:
  - what
- id: only-coord
  source: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  file: Broker.sol
  lines:
  - 300
  - 306
  has: msg.sender == coordinator
  says: onlyCoordinator lets only the stored coordinator call makeOffer, fillOffer and fillOffers
  for:
  - evidence-2
  - what
  - justification

- id: coord
  call: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  fn: coordinator()(address)
  is: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  says: the coordinator, the only sender of offers and fills, is 0x1f8c…b535
  for:
  - evidence-2
  - what
  - justification

- id: coord-eoa
  code: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  is: empty
  says: the coordinator is the operator and has no code, so it sends and earns the fees
  for:
  - evidence-2
  - what
- id: coord-nonce-before
  nonce: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  is: 127923
  at: 8836913
  says: the coordinator had sent 127,923 transactions by 29 October 2019
  for:
  - what
- id: coord-nonce-after
  nonce: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  is: 127924
  at: 8837890
  says: its last transaction was sent by 30 October 2019
  for:
  - what
- id: coord-nonce-now
  nonce: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  is: 127924
  says: the coordinator has sent nothing since
  for:
  - what
- id: state
  call: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  fn: state()(uint8)
  is: '0'
  says: the exchange is in its Active state
  for:
  - what
- id: balances
  source: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  file: Broker.sol
  lines:
  - 252
  - 253
  has: mapping(address => mapping(address => uint256)) public balances;
  says: what the contract holds is booked to each user's balance
  for:
  - whose
- id: announce-withdraw
  source: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  file: Broker.sol
  line: 577
  has: announcedWithdrawals[msg.sender][_token]
  says: announceWithdraw records a withdrawal of the caller's own balance without a signature
  for:
  - action
  - justification
- id: slow-withdraw
  source: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  file: Broker.sol
  lines:
  - 596
  - 618
  has: _withdraw(_withdrawer, _token, _amount, etherAddr, 0);
  says: slowWithdraw pays an announced withdrawal after the delay, with no signature and no coordinator
  for:
  - action
  - justification
- id: team
  source: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  file: Broker.sol
  line: 183
  has: /// @author Switcheo Network
  says: the verified source names Switcheo Network as its author
  for:
  - project
- id: coord-addr
  call: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  fn: coordinator()(address)
  is: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  says: the coordinator who sends offers and fills is 0x1f8c...
  for:
  - what
  - justification

- id: operator
  call: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  fn: operator()(address)
  is: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  says: the operator who receives the fees is the same 0x1f8c...
  for:
  - what
  - justification

- id: fee-line
  source: '0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4'
  file: Broker.sol
  line: 1292
  has: balances[operator][_feeAsset] = balances[operator][_feeAsset].add(_feeAmount);
  says: fees are added to the operator's balance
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
- who: r-d7b220ba, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-188, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Switcheo Broker: makeOffer, fillOffer and fillOffers need the trader''s own signature, recovered
    with plain ecrecover (no ERC-1271), and only the coordinator 0x1f8c...b535, an account without code, sends them;
    traders still exit without a signature (announceWithdraw/slowWithdraw, announceCancel/slowCancel); the exchange
    is dormant since 2019 but its state is still Active. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch
    under the lead''s interim rule (15:00 UTC on #209). Refuter agrees; no corrections.'
- who: "reader-188"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. Switcheo Broker: makeOffer, fillOffer and fillOffers need the trader's own signature, recovered with plain ecrecover (no ERC-1271), and only the coordinator 0x1f8c...b535, an account without code, sends them; traders still exit without a signature (announceWithdraw/slowWithdraw, announceCancel/slowCancel); the exchange is dormant since 2019 but its state is still Active. PQ-21 INFORMATIONAL migration notice with unfixed: no-vouch under the lead's interim rule (15:00 UTC on #209). Refuter agrees; no corrections."
  claims: "25e6b5454f651be01824f2ef031795603d53922d6b30f13afb3b90af205d44fc"
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the coordinator sends and loses or earns by the call, so it can call the signer's wallet first and the signer's wallet vouches."
- who: "skylenet:T-01a2a52c-a1bd-7563-8811-43806ff936e6, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Breaks only if the signer moves to real code; the coordinator earns the fee, so it calls the wallet first.; checks re-ran on the node at the block"
  claims: "24368945a600d7085bf7d3d76035bb02ac54c5d2d96b2132b0d1e1a6417ee4a0"

related: []
---

## What happens

Switcheo's Broker places or fills an offer only on the trader's ECDSA signature, sent by its coordinator. The coordinator is the operator and earns the fees, so it can call the traders' wallets first. The exchange is active; its coordinator has sent nothing since October 2019.

## Evidence

- [makeOffer](https://etherscan.io/address/0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4#code) requires the recovered signer to be the maker named in the call; fillOffer does the same for the filler.
- [onlyCoordinator](https://etherscan.io/address/0xd7b220ba72e6738ddfb5d1d31194f78e5c57c0c4#code) lets only the coordinator, an account without code, submit offers and fills.

## Reviewer notes

### Mechanism

makeOffer (lines 661-730), fillOffer (750-785) and fillOffers (806-860) hash their arguments, recover the signer with _recoverAddress (lines 1202-1210, plain ecrecover over the EIP-191 prefixed hash) and require it to equal the _maker or _filler named in the call. All three carry onlyCoordinator (lines 300-306): msg.sender must be the stored coordinator, which at the block is 0x1f8cdd31345faa00bbdf946fa257b7feb706b535, an account without code that is also owner and operator. No function lets a trader place or fill an offer from its own address. The coordinator sends the call and its side earns the fees (the coordinator is the operator and fees go to the operator (checks coord, operator, fee-line)); under the owner's sender ruling it can call the signer's wallet first, whose code vouches: covered by the amended EIP-8151. The contract is in state Active (state() = 0); the coordinator's nonce is 127,923 at block 8,836,913 and 127,924 from block 8,837,890 to 26,438,999, so it has sent nothing since 30 October 2019. Exits stay open without a signature: announceWithdraw (lines 566-584) records the caller's own amount, and slowWithdraw (596-618) pays it after the delay; announceCancel and slowCancel do the same for an offer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: _recoverAddress (lines 1202-1210) only calls ecrecover.
- Ruled out: a direct path to place or fill an offer: makeOffer, fillOffer and fillOffers are all onlyCoordinator; depositEther and announceWithdraw/slowWithdraw/announceCancel/slowCancel act for msg.sender without a signature, so withdraw and cancel (signed, coordinator-only) have direct siblings and are not this card's loss.
- Ruled out: an upgrade: the scaffold reads no proxy slot and no upgrade selector; the owner can only change coordinator, operator, state, delays and spenders.
- Ruled out: ETH paid by slowWithdraw uses transfer (2,300 gas, line 1097); the contract holds 0 ETH at the block, so no ETH is stranded there today.
- Ruled out: fixed gas: ecrecover is called through Solidity's built-in with all gas forwarded.


### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #4936: re-judged under the owner's sender ruling: the sender loses or earns by the call, so it can call the signer's wallet first; covered by the amended text, moves to fixed/.
