---
id: groupchallenge-dac8193f-fixed-signer
format: 2
title: Runners can lose their stakes if the fixed attestor's account takes real code
status: confirmed
severity: CRITICAL
justification: Breaks only if the attestor takes real code; runners who submit its signature cannot make it vouch
  or replace it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  name: GroupChallenge
  code: verified
  code_url: https://etherscan.io/address/0xdac8193feaa1fe71287998673d8f3937b9a6c17a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 14
  whose: users
  basis: held
activity: {}
impact: funds-loss
unfixed: third-party
action: Deploy a new contract with another attestor key before the attestor's account takes real code; this one
  cannot change it.
evidence_level: source
checks:
- id: immutable
  source: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  file: src/GroupChallenge.sol
  line: 64
  has: address public immutable attestor;
  says: the attestor is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  file: src/GroupChallenge.sol
  lines:
  - 102
  - 104
  has: attestor = _attestor;
  says: the constructor sets it, and refuses the zero address
  for:
  - action
  - evidence-1
- id: join
  source: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  file: src/GroupChallenge.sol
  lines:
  - 144
  - 159
  has: c.totalStake += uint128(msg.value);
  says: a runner joins with a stake in ETH
  for:
  - what
  - whose
- id: prove
  source: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  file: src/GroupChallenge.sol
  lines:
  - 164
  - 180
  has: if (att.athlete != msg.sender) revert NotYou();
  says: the runner sends the proof itself
  for:
  - justification
  - what
- id: compare
  source: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  file: src/GroupChallenge.sol
  line: 174
  has: if (_recover(_digest(att), signature) != attestor) revert InvalidSignature();
  says: the recovered signer must be the attestor
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim
  source: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  file: src/GroupChallenge.sol
  lines:
  - 184
  - 195
  has: uint256 payout = uint256(p.stake) * c.totalStake / c.winnerStake;
  says: runners who proved share the whole pot
  for:
  - evidence-2
  - what
- id: refund
  source: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  file: src/GroupChallenge.sol
  lines:
  - 200
  - 211
  has: c.winnerStake != 0) revert NotRefundable();
  says: stakes go back only when nobody proved
  for:
  - evidence-2
  - what
  - whose
- id: create
  source: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  file: src/GroupChallenge.sol
  lines:
  - 117
  - 136
  has: id = nextId++;
  says: anyone can open a challenge
  for:
  - what
- id: next
  call: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  fn: nextId()(uint256)
  is: 6
  says: six challenges exist
  for:
  - what
- id: c0
  call: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  fn: challenges(uint256)(uint64,uint64,uint32,uint32,address,bool,uint128,uint128,address)
  args:
  - 0
  is:
  - 1787011200
  - 1787702399
  - 1000
  - 600
  - '0xc30405985dfe3a34b08e6fd7638c3d851c116998'
  - false
  - 1568940000000000
  - 0
  - '0x68dc3ad11fcfb0383ffc10f49e0460423050a905'
  says: challenge 0 ended in August 2026 and has no proved stake
  for:
  - evidence-3
  - what
- id: c1
  call: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  fn: challenges(uint256)(uint64,uint64,uint32,uint32,address,bool,uint128,uint128,address)
  args:
  - 1
  is:
  - 1787184000
  - 1787875199
  - 10000
  - 420
  - '0x7033dbe7d3caa1844e6549163c3edab860d62cc8'
  - false
  - 871110000000000
  - 0
  - '0x8c7b326d2b66832704a9cc9b9078546997978c5e'
  says: challenge 1 ended in August 2026 and has no proved stake
  for:
  - evidence-3
  - what
- id: c2
  call: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  fn: challenges(uint256)(uint64,uint64,uint32,uint32,address,bool,uint128,uint128,address)
  args:
  - 2
  is:
  - 1787184000
  - 1787875199
  - 5000
  - 435
  - '0x27bc76b3f7bf2654350d5c0d5d773e985ca1509e'
  - false
  - 878470000000000
  - 0
  - '0x53958981f04597ef5402e95d8c5919749824a18d'
  says: challenge 2 ended in August 2026 and has no proved stake
  for:
  - evidence-3
  - what
- id: c3
  call: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  fn: challenges(uint256)(uint64,uint64,uint32,uint32,address,bool,uint128,uint128,address)
  args:
  - 3
  is:
  - 1787184000
  - 1787875199
  - 5000
  - 300
  - '0x4dfdf1cd8d7b6f4884f1cbcdea8eb7e383715c7d'
  - false
  - 439880000000000
  - 0
  - '0x53958981f04597ef5402e95d8c5919749824a18d'
  says: challenge 3 ended in August 2026 and has no proved stake
  for:
  - evidence-3
  - what
- id: c4
  call: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  fn: challenges(uint256)(uint64,uint64,uint32,uint32,address,bool,uint128,uint128,address)
  args:
  - 4
  is:
  - 1787184000
  - 1787875199
  - 1000
  - 330
  - '0x0000000000000000000000000000000000000000'
  - true
  - 877280000000000
  - 0
  - '0x68dc3ad11fcfb0383ffc10f49e0460423050a905'
  says: challenge 4 ended in August 2026 and has no proved stake
  for:
  - evidence-3
  - what
- id: c5
  call: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  fn: challenges(uint256)(uint64,uint64,uint32,uint32,address,bool,uint128,uint128,address)
  args:
  - 5
  is:
  - 1787270400
  - 1787961599
  - 5000
  - 300
  - '0x9b85dacb668c1dc7edff2f83ceb75d0b97c1ee95'
  - false
  - 2918540000000000
  - 0
  - '0x68dc3ad11fcfb0383ffc10f49e0460423050a905'
  says: challenge 5 ended in August 2026 and has no proved stake
  for:
  - evidence-3
  - what
- id: key
  call: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  fn: attestor()(address)
  is: '0xb7784f012d24531441c1c0e6eb629759181e83da'
  says: the attestor at the block
  for:
  - notes
- id: keycode
  code: '0xb7784f012d24531441c1c0e6eb629759181e83da'
  is: empty
  says: the attestor account has no code
  for:
  - notes
- id: used
  tx: '0xf9b40dd963f7ee7e1373521ceb94100e0b64fbdbbe257868e077a2e5be3540cd'
  to: '0xdac8193feaa1fe71287998673d8f3937b9a6c17a'
  ok: true
  says: a runner joined in August 2026
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code unless that account's own code vouches in the same
    transaction
  for:
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: "census-01a28342, Claude"
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-dac8193f, the row's refuter
  date: 2026-12-22
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title: runners do not always lose their stakes; when nobody has proved, refund returns them,
    and after the attestor''s account takes code no new proof can pass. Say ''Runners can lose their stakes if the
    fixed attestor''s account takes real code''. (the card was edited after this answer)'
- who: reader-201, the reader who settled the row (also its author)
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refuter disagreed on the title only (stakes are lost only when another runner proved); corrected'
- who: "reader-201"
  date: 2026-12-22
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Refuter disagreed on the title only (stakes are lost only when another runner proved); corrected"
  claims: "9c29611d183b4e93fae8344e2204d5694383032bd234598bd7da84efc4586cae"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "cc59193f6542a7b8a6ee282db9048713a7c09e012787c9ea47b200f55b1393a8"
- who: "skylenet:T-01a2ad7c-ed9b-7340-bc0e-586b82643f89, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 19 checks and header facts re-ran ok, no other card covers this issue; runners who had not proved lose their stake once the attestor migrates mid-challenge: CRITICAL by R3/R4."
  claims: "cc59193f6542a7b8a6ee282db9048713a7c09e012787c9ea47b200f55b1393a8"
related: []
---

## What happens

Runners stake ETH and share the pot if the attestor's signature proves their run. If that fixed key's account takes real code, proofs fail: a runner who has not proved loses the stake to those who have, or gets it back if nobody has. Six challenges are over; anyone can open another.

## Evidence

- [prove](https://etherscan.io/address/0xdac8193feaa1fe71287998673d8f3937b9a6c17a#code) reverts unless the recovered signer equals the attestor, which the constructor fixes.
- [claim and refund](https://etherscan.io/address/0xdac8193feaa1fe71287998673d8f3937b9a6c17a#code) pay the pot to runners who proved, and return stakes only when nobody did.
- [A runner joined](https://etherscan.io/tx/0xf9b40dd963f7ee7e1373521ceb94100e0b64fbdbbe257868e077a2e5be3540cd) in August 2026; no run has been proved in the six challenges.

## Reviewer notes

### Mechanism

join (lines 144-159) takes a stake. prove (164-180) must be sent by the runner before windowEnd plus one hour; it recovers the signer of the run's data and requires the immutable attestor (174). An empty recovery gives the zero address, which the constructor refuses as attestor (103), so the call reverts. claim (184-195) divides the whole pot among runners who proved; refund (200-211) returns stakes only if winnerStake is 0. So a key that moves in the middle of a challenge costs the runners who had not proved yet, once anyone had. The runner is the caller and cannot make the attestor's account vouch: third-party.

join also checks an invite signature against gateKey (151-154). The creator picks that key for one challenge and its private key travels in the invite link, so it is a throwaway key; the card is about the attestor.

State: open. create (117-136) has no caller check. Six challenges exist; all ended in August 2026 with no proof, so their stakes, 0.0075 ETH in all, can be refunded without a signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: only the recovered address is compared.
- Ruled out: a setter or upgrade for the attestor: it is immutable and the address is not a proxy.
- Ruled out: stakes locked for good: refund and claim need no signature.
- Ruled out: an attestation relied on earlier and checked later: the runner sends it in the call that checks it; what the runner relied on is the attestor's service.
- Ruled out: a fixed gas amount: ecrecover is Solidity's built-in, which forwards all gas.
- Ruled out: the key's holder sending the proof: prove records the caller as the runner (lines 166-169).

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others lose funds, with no update path.
