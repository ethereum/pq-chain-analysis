---
id: pumapaypullpayment-185d15b9-entry-by-own-signature-only
format: 2
title: Clients lose pull-payment registration once their account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only an executor sends these calls, so a client whose account takes real code cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x185d15b993a42bded5f40519dd81e17e499ce3f1'
  name: PumaPayPullPayment
  code: verified
  code_url: https://etherscan.io/address/0x185d15b993a42bded5f40519dd81e17e499ce3f1#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5e12f5a03518824e77e5edf5e7703809f6de7d5c'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Tell clients to register or cancel pull payments before their account takes real code; only an executor
  submits them.
evidence_level: source
checks:
- id: reg
  source: '0x185d15b993a42bded5f40519dd81e17e499ce3f1'
  file: PumaPayPullPayment.sol
  lines:
  - 623
  - 639
  has: isExecutor()
  says: registerPullPayment can be sent only by an executor
  for:
  - evidence-1
  - evidence-2
  - what
- id: del
  source: '0x185d15b993a42bded5f40519dd81e17e499ce3f1'
  file: PumaPayPullPayment.sol
  lines:
  - 687
  - 696
  has: isExecutor()
  says: deletePullPayment can be sent only by an executor
  for:
  - evidence-3
  - what
- id: exec
  source: '0x185d15b993a42bded5f40519dd81e17e499ce3f1'
  file: PumaPayPullPayment.sol
  line: 639
  has: isExecutor()
  says: registerPullPayment carries the isExecutor modifier
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x185d15b993a42bded5f40519dd81e17e499ce3f1'
  file: PumaPayPullPayment.sol
  lines:
  - 801
  - 813
  has: v, r, s) == _client;
  says: isValidRegistration recovers with ecrecover and requires the client address
  for:
  - action
  - evidence-1
  - evidence-2
  - evidence-3
  - justification
  - what
- id: del-cmp
  source: '0x185d15b993a42bded5f40519dd81e17e499ce3f1'
  file: PumaPayPullPayment.sol
  lines:
  - 837
  - 843
  has: ), v, r, s) == _client
  says: isValidDeletion recovers with ecrecover and requires the client address
  for:
  - notes
- id: pull
  source: '0x185d15b993a42bded5f40519dd81e17e499ce3f1'
  file: PumaPayPullPayment.sol
  line: 731
  has: function executePullPayment(address _client, string _paymentID)
  says: executePullPayment is the beneficiary's own call
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-185d15b9, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-181, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PumaPayPullPayment, verified source: clients sign pull-payment registrations and cancellations; registerPullPayment
    and deletePullPayment are isExecutor-only and recover the client with ecrecover, requiring it to equal the named
    client. PQ-21 INFORMATIONAL, impact liveness, unfixed no-vouch: only an executor sends these calls, so the client
    cannot vouch; its tokens stay in its wallet. Refuter agreed; draft written in this lane''s author session.'
- who: "reader-181"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerPullPayment and deletePullPayment are isExecutor-only and require ecrecover to equal _client; the client cannot vouch; checks pass."
  claims: "7e60cde7922006279ac3f8549a02f0c61d36a91caf5b5543cea48a3234f7bb05"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. An executor sends the call and is paid nothing, so the signer's wallet has no turn to vouch: no-vouch stays."
  claims: "8fdba0662f0df6a65299f078adf4206468837af4f367a5664b3d74d33c82cbac"
- who: "skylenet:T-01a2ad45-a70a-7664-bae8-1419c94e2142, GLM"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: reg and del show only an executor sends the signed calls and the executor is paid nothing by them: no-vouch holds"
  claims: "8fdba0662f0df6a65299f078adf4206468837af4f367a5664b3d74d33c82cbac"
related: []
---

## What happens

Clients sign pull-payment registrations and cancellations. Both calls recover the client with ecrecover and require it to equal the named client; only an executor sends them. A client whose account takes real code cannot vouch and loses these calls; its tokens stay in its wallet.

## Evidence

- [registerPullPayment](https://etherscan.io/address/0x185d15b993a42bded5f40519dd81e17e499ce3f1#code) is isExecutor and requires isValidRegistration to recover the client.
- [isValidRegistration](https://etherscan.io/address/0x185d15b993a42bded5f40519dd81e17e499ce3f1#code) returns ecrecover(...) == _client.
- [deletePullPayment](https://etherscan.io/address/0x185d15b993a42bded5f40519dd81e17e499ce3f1#code) checks isValidDeletion the same way; the client's tokens stay in its wallet.

## Reviewer notes

### Mechanism

registerPullPayment and deletePullPayment both carry the isExecutor modifier, so only an executor address sends them. registerPullPayment stores the pull payment, then requires isValidRegistration(v, r, s, _client, _beneficiary, pullPayment), which returns ecrecover(keccak256(...), v, r, s) == _client. deletePullPayment requires isValidDeletion, which returns ecrecover(keccak256(paymentID, beneficiary), v, r, s) == _client and the payment id matches. Only an executor can send these calls, which record or delete the payment plan and pay nobody, so the signer's wallet has no turn to vouch: `unfixed: no-vouch`. The tokens a pull payment covers stay in the client's own wallet under its allowance. executePullPayment is the beneficiary's own call and needs no client signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path: isValidRegistration and isValidDeletion call ecrecover directly.
- Ruled out: A direct call by the client: registerPullPayment and deletePullPayment are isExecutor; executePullPayment is the beneficiary's own call and needs no client signature.
- Ruled out: Client funds locked: pull payments are over tokens the client keeps in its own wallet under allowance.
- Ruled out: State at the block: the contract has no pause; a registration with valid fields and a future start timestamp is open to an executor.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5010: re-judged by the owner's sender ruling of 2026-12-23: an executor sends the call and is paid nothing, so it stays no-vouch.
