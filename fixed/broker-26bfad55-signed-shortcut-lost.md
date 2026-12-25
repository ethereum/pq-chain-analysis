---
id: broker-26bfad55-signed-shortcut-lost
format: 2
title: Switcheo users with real code can no longer place or fill offers
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the signer moves to real code; the coordinator earns the fee, so it calls the wallet first."
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  name: Broker
  project: switcheo
  code: verified
  code_url: https://etherscan.io/address/0x26bfad55ad49fdfb0014f8c9deca55946848ad3e#code
  copies: 1
  admin: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell users to finish trading here before their accounts take real code; balances then leave by the slow,
  unsigned calls.
evidence_level: source
checks:
- id: gate
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 299
  - 305
  has: msg.sender == coordinator,
  says: onlyCoordinator lets only the stored coordinator send the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w-gate
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 524
  - 537
  has: onlyCoordinator
  says: withdraw can be sent only by the coordinator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: w-sig
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  line: 549
  has: _recoverAddress(msgHash, _v, _r, _s) == _withdrawer,
  says: withdraw requires the recovered signer to be the withdrawer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: m-gate
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 663
  - 679
  has: onlyCoordinator
  says: makeOffer can be sent only by the coordinator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: m-sig
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  line: 703
  has: _recoverAddress(offerHash, _v, _r, _s) == _maker,
  says: makeOffer requires the recovered signer to be the maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: f-gate
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 752
  - 766
  has: onlyCoordinator
  says: fillOffer can be sent only by the coordinator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: f-sig
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  line: 780
  has: _recoverAddress(msgHash, _v, _r, _s) == _filler,
  says: fillOffer requires the recovered signer to be the filler
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fs-gate
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 808
  - 822
  has: onlyCoordinator
  says: fillOffers can be sent only by the coordinator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fs-sig
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  line: 845
  has: _recoverAddress(msgHash, _v, _r, _s) == _filler,
  says: fillOffers requires the recovered signer to be the filler
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c-gate
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 880
  - 891
  has: onlyCoordinator
  says: cancel can be sent only by the coordinator
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c-sig
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  line: 898
  has: _v, _r, _s) == offers[_offerHash].maker,
  says: cancel requires the recovered signer to be the offer's maker
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  line: 1212
  has: return ecrecover(prefixedHash, _v, _r, _s);
  says: the signer is recovered with ecrecover and nothing else is asked
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ann-w
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 568
  - 586
  has: announcedWithdrawals[msg.sender][_token];
  says: announceWithdraw records a withdrawal of the caller's own balance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: slow-w
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 598
  - 620
  has: _withdraw(_withdrawer, _token, _amount, etherAddr, 0);
  says: slowWithdraw pays an announced withdrawal to its owner, with no signature and no sender check
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: slow-w-wait
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  line: 608
  has: announcement.canWithdrawAt != 0 && announcement.canWithdrawAt <= now,
  says: slowWithdraw waits until the announced time
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ann-c
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 914
  - 933
  has: offer.maker == msg.sender,
  says: announceCancel is sent by the offer's maker itself, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slow-c
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 944
  - 956
  has: _cancel(_offerHash, offer.availableAmount, etherAddr, 0);
  says: slowCancel returns an announced offer's remaining amount to its maker's balance, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: slow-c-wait
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  line: 948
  has: announcedCancellations[_offerHash] != 0 && announcedCancellations[_offerHash] <= now,
  says: slowCancel waits until the announced time
  for:
  - action
  - evidence-2
  - justification
  - what
- id: cap
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 323
  - 329
  has: _delay <= maxAnnounceDelay,
  says: neither wait can be set above the maximum
  for:
  - notes
- id: cap-value
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  line: 215
  has: uint32 constant maxAnnounceDelay = 604800;
  says: the maximum wait is 604,800 seconds, 7 days
  for:
  - notes
- id: wait-w
  call: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  fn: withdrawAnnounceDelay()(uint32)
  is: '604800'
  says: the withdrawal wait is 604,800 seconds, 7 days, at the block
  for:
  - what
- id: wait-c
  call: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  fn: cancelAnnounceDelay()(uint32)
  is: '604800'
  says: the cancel wait is 604,800 seconds, 7 days, at the block
  for:
  - what
- id: active
  call: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  fn: state()(uint8)
  is: '0'
  says: the contract is in its Active state (0) at the block
  for:
  - what
- id: coord
  call: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  fn: coordinator()(address)
  is: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  says: the coordinator set at the block
  for:
  - what
- id: coord-eoa
  code: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  is: empty
  says: the coordinator is an ordinary account without code at the block
  for:
  - notes
- id: coord-then
  nonce: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  at: 8837890
  is: 127924
  says: the coordinator's transaction count on 30 October 2019
  for:
  - what
- id: coord-now
  nonce: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  is: 127924
  says: 'the count is the same at the block: it has sent nothing since 30 October 2019'
  for:
  - what
- id: w-ok
  call: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  data: '0x58efd293000000000000000000000000ca3488333bf0f66ac8b654c5f7a35d916d21b88100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c155324d2e7f2c68f86c341f84be19f84d91a3cdb05d398781fd4ac46918e2e10664ae41c518e18ec7e925fdc3a4a21d4cbd2eace1f686df3bd2957df9735fc82'
  from: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  is: 0x
  says: a zero-amount withdraw signed by a test account passes when the coordinator sends it
  for:
  - evidence-1
  - what
- id: w-other
  call: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  data: '0x58efd293000000000000000000000000ca3488333bf0f66ac8b654c5f7a35d916d21b88100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000001c155324d2e7f2c68f86c341f84be19f84d91a3cdb05d398781fd4ac46918e2e10664ae41c518e18ec7e925fdc3a4a21d4cbd2eace1f686df3bd2957df9735fc82'
  from: '0xca3488333bf0f66ac8b654c5f7a35d916d21b881'
  reverts_with: Invalid sender
  says: the same signed withdraw is refused when the signer sends it itself
  for:
  - evidence-1
  - justification
  - what
- id: w-bad
  call: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  data: '0x58efd293000000000000000000000000ca3488333bf0f66ac8b654c5f7a35d916d21b88100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001c155324d2e7f2c68f86c341f84be19f84d91a3cdb05d398781fd4ac46918e2e10664ae41c518e18ec7e925fdc3a4a21d4cbd2eace1f686df3bd2957df9735fc82'
  from: '0x1f8cdd31345faa00bbdf946fa257b7feb706b535'
  reverts_with: Invalid signature
  says: with a signature that does not recover to the withdrawer, the coordinator's call is refused
  for:
  - evidence-1
  - what
- id: ann-ok
  call: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  data: '0x0929162300000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca3488333bf0f66ac8b654c5f7a35d916d21b881'
  is: 0x
  says: an ordinary account can call announceWithdraw at the block
  for:
  - evidence-2
  - what
- id: balances
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 251
  - 252
  has: mapping(address => mapping(address => uint256)) public balances;
  says: the contract books what it holds to each user's balance
  for:
  - whose
- id: pay
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  lines:
  - 1097
  - 1108
  has: ERC20(_token).transfer(_withdrawer, _amount);
  says: 'a withdrawal pays the withdrawer: ETH by a 2,300-gas transfer, tokens by the token''s transfer'
  for:
  - evidence-2
  - whose
- id: team
  source: '0x26bfad55ad49fdfb0014f8c9deca55946848ad3e'
  file: Broker.sol
  line: 182
  has: /// @author Switcheo Network
  says: the verified source names Switcheo Network as its author
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-26bfad55, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-204, the reader who settled the row
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Switcheo''s Broker: the user signs trades, cancels and withdrawals, and only the coordinator can
    send the calls that recover the signature. A user whose account takes real code loses them; it can cancel and
    withdraw itself, unsigned, after a delay. PQ-19, INFORMATIONAL, liveness, unfixed: no-vouch (15:00 interim);
    the census said third-party. The coordinator has sent nothing since October 2019. The sister card broker-d7b220ba
    is filed as PQ-21; PQ-19 is kept because withdraw and cancel have a direct path. The refuter agreed; no correction
    by the reader.'
- who: "reader-204"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Switcheo's Broker: the user signs trades, cancels and withdrawals, and only the coordinator can send the calls that recover the signature. A user whose"
  claims: "21cd31da07598a0f8f42d270f5c6924c7872fa065b0364c8a19b950e9ae78e75"
- who: "skylenet:T-01a29f53-7e13-7620-a29b-eccc64596a0a, Claude"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: makeOffer, fillOffer and fillOffers are onlyCoordinator and need the trader's own ecrecover match with no direct sibling, while announce and slow calls return balances unsigned: PQ-21"
  claims: "1a87aabacc7b89963babc91ece5d6b15e45d5d76cfe2763adae3234ea4d2ce76"
- who: "CPerezz:lead-01a252b1, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw, makeOffer, fillOffer, fillOffers and cancel are onlyCoordinator and compare plain ecrecover with the user named in the call; a test-signed call passes from the coordinator and reverts from the signer. The coordinator is the operator's account, and the operator is paid the fee each user signs, so by the owner's sender ruling of 2026-12-23 it calls the user's wallet first and the wallet vouches: covered, as for the same code at broker-d7b220ba. announceWithdraw and slowWithdraw still pay a user its balance unsigned after 7 days. Impact stays liveness, and the text no longer says no-vouch."
  claims: "490099782cbd8100b064ec249d12ab7c95ca17ef52bf2923c0ccf7819b1ed9a3"
related: []
---

## What happens

Switcheo's coordinator sends users' signed offers, fills, cancels and withdrawals. It is the operator and earns the fees users sign,
so it can call a user's wallet first. A user cancels and withdraws by itself after 7 days. The exchange is active; its
coordinator has sent nothing since October 2019.

## Evidence

- [withdraw, makeOffer, fillOffer, fillOffers and cancel](https://etherscan.io/address/0x26bfad55ad49fdfb0014f8c9deca55946848ad3e#code) accept only the coordinator as sender, and revert unless the signature recovers to the user.
- [announceWithdraw and slowWithdraw](https://etherscan.io/address/0x26bfad55ad49fdfb0014f8c9deca55946848ad3e#code) pay a user its balance with no signature; announceCancel and slowCancel do the same for an offer.

## Reviewer notes

### Mechanism

withdraw (Broker.sol 524-556), makeOffer (663-732), fillOffer (752-787), fillOffers (808-862) and cancel (880-903) are onlyCoordinator (299-305). Each recovers its signer with plain ecrecover (1205-1213) and compares it with the withdrawer, maker or filler named in the call, or the stored maker of the offer. With real code at that user the recovery is empty and the call reverts; an EIP-7702 delegation still recovers. The user does not send the call, but the coordinator does, and the operator it works for is paid the fee the user signs; so it calls the user's wallet first, which vouches (the owner's sender ruling of 2026-12-23). Direct siblings: announceWithdraw (568-586) and slowWithdraw (598-620) for withdraw; announceCancel (914-933) and slowCancel (944-956) for cancel. Both waits are 604,800 seconds at the block, the maximum the setters allow (323-329). makeOffer, fillOffer and fillOffers have no unsigned sibling: a user with real code can no longer trade by them. State: Active; the owner is also the coordinator, an account without code, which has sent nothing since 30 October 2019 but is still set, so the signed path is open and unused by it since then.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a signed shortcut beside a direct call: withdraw and cancel have one, but makeOffer, fillOffer and fillOffers, which only place or fill an offer, have none, and that loss decides the issue.
- Ruled out: an ERC-1271 or code-size branch: _recoverAddress only calls ecrecover (1205-1213).
- A call signed by a test account passes from the coordinator and reverts with Invalid sender from the signer: only the coordinator sends.
- Ruled out: funds locked: the holder announces and sends slowWithdraw itself, so its own code can run before the 2,300-gas ETH transfer (1099), and the wait is capped at 7 days.
- Ruled out: a signature another party relied on: each is checked in the call that moves the balances, and a refused fill leaves the maker's offer in place.
- Ruled out: a closed path or a retired copy: the state is Active, the coordinator is set and its call passes at the block; no read shows this address was retired.
- Ruled out: a fixed gas amount: the built-in ecrecover forwards all gas.
- Ruled out: holdings: ETH and priced tokens are 0 at the block; other tokens were not listed, so the card makes no claim on them.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-22: moved from PQ-19 to PQ-21, like the same code at broker-d7b220ba: trading has no direct path (#4623).
- 2026-12-24: covered by the owner's sender ruling of 2026-12-23, as its sister broker-d7b220ba (#4998): the coordinator earns the fee the user signs, so it calls the user's wallet first; parithosh on #5019 and the lead agree.
