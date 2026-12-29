---
id: committee-1e601435-starkex-dac-signers
format: 2
title: Myria StarkEx data committee accepts ECDSA attestations quantum attackers forge
status: confirmed
severity: LOW
justification: "The exchange is frozen and refuses state updates; only Myria's governor can unfreeze it, and users exit by escape."
category: quantum-exposure
pattern: PQ-5
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e601435e181423e7a8430813d7500012a6169cb'
  name: Committee
  project: myria
  code: verified
  code_url: https://etherscan.io/address/0x1e601435e181423e7a8430813d7500012a6169cb#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: "Hand the governor role of 0xc49ec6bb to a post-quantum account; before resuming, register a post-quantum availability verifier."
evidence_level: source
checks:
- id: c1
  source: '0x1e601435e181423e7a8430813d7500012a6169cb'
  file: Committee.sol
  line: 76
  has: address recovered = ecrecover(claimHash, v, r, s);
  says: Signers are recovered with ECDSA ecrecover over the claim hash.
  for:
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x1e601435e181423e7a8430813d7500012a6169cb'
  file: Committee.sol
  has: require(isMember[recovered], "AVAILABILITY_PROVER_NOT_IN_COMMITTEE");
  line: 79
  says: Recovered signer must be a committee member.
  for:
  - evidence-2
  - what
- id: c3
  source: '0x1e601435e181423e7a8430813d7500012a6169cb'
  file: Committee.sol
  has: registerFact(claimHash);
  line: 83
  says: The claim hash is registered as a fact after signature checks.
  for:
  - evidence-3
  - what
- id: c4
  source: '0x1e601435e181423e7a8430813d7500012a6169cb'
  file: Committee.sol
  has: signaturesRequired = numSignaturesRequired;
  line: 40
  says: Threshold is set only in the constructor; fixing needs a new verifier.
  for:
  - action
  - justification
- id: verifier-of
  call: "0x3071be11f9e92a9eb28f305e1fa033cd102714e7"
  fn: "getRegisteredAvailabilityVerifiers()(address[])"
  is: ["0x1e601435e181423e7a8430813d7500012a6169cb"]
  says: "Myria's exchange takes its data attestations from this committee"
  for: [what, notes]
- id: frozen
  call: "0x3071be11f9e92a9eb28f305e1fa033cd102714e7"
  fn: "isFrozen()(bool)"
  is: true
  says: "the exchange is frozen"
  for: [what, justification, notes]
- id: no-update
  call: "0x3071be11f9e92a9eb28f305e1fa033cd102714e7"
  fn: "updateState(uint256[],uint256[])()"
  args: [[], []]
  reverts_with: "STATE_IS_FROZEN"
  says: "a frozen exchange refuses every state update"
  for: [justification, what, notes]
- id: unfreeze-gov
  call: "0x3071be11f9e92a9eb28f305e1fa033cd102714e7"
  data: "0x7cf12b90"
  from: "0xc49ec6bb817e17a9ca5b738ca330db403cc74245"
  reverts_with: "UNFREEZE_NOT_ALLOWED_YET"
  says: "the governor passes the caller check of unFreeze; the exchange's own delay still runs"
  for: [justification, action, notes]
- id: unfreeze-stranger
  call: "0x3071be11f9e92a9eb28f305e1fa033cd102714e7"
  data: "0x7cf12b90"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "ONLY_GOVERNANCE"
  says: "another account cannot"
  for: [justification, notes]
- id: escape
  call: "0x3071be11f9e92a9eb28f305e1fa033cd102714e7"
  fn: "escape(uint256,uint256,uint256,uint256)()"
  args: ["1", "1", "1", "1"]
  reverts_with: "ESCAPE_LACKS_PROOF"
  says: "while frozen, users can leave with a proof of their balance: escape refuses this call only for lack of one"
  for: [justification, notes]
- id: governor-main
  call: "0x3071be11f9e92a9eb28f305e1fa033cd102714e7"
  fn: "mainIsGovernor(address)(bool)"
  args: ["0xc49ec6bb817e17a9ca5b738ca330db403cc74245"]
  is: true
  says: "that governor holds the main role"
  for: [action, notes]
- id: governor-proxy
  call: "0x3071be11f9e92a9eb28f305e1fa033cd102714e7"
  fn: "proxyIsGovernor(address)(bool)"
  args: ["0xc49ec6bb817e17a9ca5b738ca330db403cc74245"]
  is: true
  says: "and the role that upgrades the exchange"
  for: [action, notes]
- id: governor-plain
  code: "0xc49ec6bb817e17a9ca5b738ca330db403cc74245"
  is: "empty"
  says: "the governor is an account without code"
  for: [action, notes]
- id: governor-key
  nonce: "0xc49ec6bb817e17a9ca5b738ca330db403cc74245"
  min: 13
  says: "it has sent transactions, so its public key is known"
  for: [notes]
- id: governor-hand
  call: "0x3071be11f9e92a9eb28f305e1fa033cd102714e7"
  data: "0x8c4bce1c0000000000000000000000002222222222222222222222222222222222222222"
  from: "0xc49ec6bb817e17a9ca5b738ca330db403cc74245"
  is: "0x"
  says: "the governor can name a successor"
  for: [action, notes]
- id: governor-hand-stranger
  call: "0x3071be11f9e92a9eb28f305e1fa033cd102714e7"
  data: "0x8c4bce1c0000000000000000000000002222222222222222222222222222222222222222"
  from: "0x2222222222222222222222222222222222222222"
  reverts_with: "ONLY_GOVERNANCE"
  says: "another account cannot"
  for: [notes]
sources:
- study: top-callers-classification
  who: Review10 (source and on-chain review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Myria's exchange is frozen and refuses state updates; only its governor can unfreeze it; users leave with escape, which needs no committee."
  claims: "174fee34420650dcd0bc7fa9d5f0be62566181a818ce79ccb480878976781ffb"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The governor 0xc49ec6bb is a plain key holding both governor roles; it can name a successor, a stranger can't. The action names it; path stays closed; LOW holds"
  claims: "522b929f14098445b40ee7e510f74230c9423c5969132b47fdb78f30d614d631"
related: []
---

## What happens

This committee registers a data availability fact for a claim hash once enough member ECDSA signatures recover to committee members. A quantum attacker who derives member keys could attest to data that is withheld, with the operator key also needed to use it. The exchange is frozen today.

## Evidence

- [verifyAvailabilityProof](https://etherscan.io/address/0x1e601435e181423e7a8430813d7500012a6169cb#code) recovers each signer with ecrecover over the claim hash.
- [verifyAvailabilityProof](https://etherscan.io/address/0x1e601435e181423e7a8430813d7500012a6169cb#code) requires each recovered address to be a committee member.
- [verifyAvailabilityProof](https://etherscan.io/address/0x1e601435e181423e7a8430813d7500012a6169cb#code) registers the claim hash as a fact after the signature loop.

## Reviewer notes

### Mechanism

verifyAvailabilityProof (lines 60-84) requires signaturesRequired 65-byte (r,s,v) entries (line 65). For each, ecrecover(claimHash, v, r, s) at line 76 must be a member (line 79) and addresses must be strictly increasing (line 80); then registerFact(claimHash) at line 83. Members and threshold are set only in the constructor (lines 31-41); there are no admin functions. StarkExchange updateState consumes this fact alongside a STARK fact, so forged attestations (plus the operator key) only enable withholding data, locking users out of the escape hatch. The exchange is frozen, and updateState reverts (frozen, no-update).

Who can reopen it: 0xc49ec6bb, a plain account that holds both governor roles (governor-main, governor-proxy). Whoever recovers its key can unfreeze the exchange once its delay has passed, or upgrade it. Its holder can name a successor (governor-hand). Governor events up to block 26,720,000 leave no other governor (a reading).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A false state transition cannot be proven: STARK proofs are still required.
- Ruled out: The committee itself holds no funds.

### History

- 2026-11-17: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): the exchange is frozen, only Myria's governor can call unFreeze, and users leave with escape, which needs no committee. The exchange was not checked on the card before.
- 2026-12-28: after the census's clarification on #5908 (05:04): the governor is a plain key, so the action names it.
