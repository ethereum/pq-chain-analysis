---
id: competition-5652ac06-entry-by-own-signature-only
format: 2
title: Fund managers whose accounts take real code cannot sign new entries
status: confirmed
severity: INFORMATIONAL
justification: Fails only for a manager whose account takes real code; the registrant can name another account that
  signs.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  name: Competition
  code: verified
  code_url: https://etherscan.io/address/0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Register before moving the manager account to real code, or name a manager account that can still sign.
evidence_level: source
checks:
- id: fund
  source: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  file: Competition.sol
  lines:
  - 28
  - 31
  has: address fund; // Address of the Melon fund
  says: each entry holds a Melon fund, its manager and its registrant
  for:
  - what
- id: recover
  source: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  file: Competition.sol
  lines:
  - 84
  - 97
  has: ) == byManager; // Has sender signed TERMS_AND_CONDITIONS
  says: the address recovered from the signature must equal the named manager
  for:
  - action
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  file: Competition.sol
  line: 93
  has: keccak256("\x19Ethereum Signed Message:\n32", TERMS_AND_CONDITIONS),
  says: the message signed is the hash of the terms and conditions
  for:
  - evidence-1
- id: gate
  source: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  file: Competition.sol
  lines:
  - 169
  - 181
  has: pre_cond(termsAndConditionsAreSigned(manager, v, r, s) && isKYCVerified(msg.sender))
  says: registration requires the signature check on the named manager and a certified sender; its conditions hold
    no time check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: body
  source: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  file: Competition.sol
  lines:
  - 183
  - 202
  has: 'registrant: msg.sender,'
  says: the sender is recorded as registrant beside the named manager; the body has no time check
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: end
  call: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  fn: endTime()(uint256)
  is: 1518606000
  says: the competition's end time is 14 February 2018
  for:
  - what
- id: open
  call: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  from: '0x009b25796a57ae8c418bBA130d5B78Ddf25dbB23'
  data: '0xb19c0f5e000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000a92cc2135a88e82a65f85799440d63958b750020000000000000000000000000beb9ef514a379b997e0798fdcc901ee474b6d9a1000000000000000000000000beb9ef514a379b997e0798fdcc901ee474b6d9a1000000000000000000000000009b25796a57ae8c418bba130d5b78ddf25dbb230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b5b6807d7c83f4db6ddc88c3dc247867039beafca361bae33448bdcefb625c8e231418427aa29f0812fd68d9e426b2ff1a942df0db831b51c3fc5d67f459c4255'
  is: 0x
  says: a simulated registration by one account, naming another account as manager with that account's signature,
    passes
  for:
  - action
  - justification
  - what
- id: open-self
  call: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  from: '0xa92cC2135a88e82A65f85799440d63958B750020'
  data: '0xb19c0f5e000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000a92cc2135a88e82a65f85799440d63958b750020000000000000000000000000beb9ef514a379b997e0798fdcc901ee474b6d9a1000000000000000000000000beb9ef514a379b997e0798fdcc901ee474b6d9a1000000000000000000000000009b25796a57ae8c418bba130d5b78ddf25dbb230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b5b6807d7c83f4db6ddc88c3dc247867039beafca361bae33448bdcefb625c8e231418427aa29f0812fd68d9e426b2ff1a942df0db831b51c3fc5d67f459c4255'
  is: 0x
  says: the same registration passes when the manager sends it itself
  for:
  - notes
- id: wrong-manager
  call: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  from: '0x009b25796a57ae8c418bBA130d5B78Ddf25dbB23'
  data: '0xb19c0f5e000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000009b25796a57ae8c418bba130d5b78ddf25dbb23000000000000000000000000beb9ef514a379b997e0798fdcc901ee474b6d9a1000000000000000000000000beb9ef514a379b997e0798fdcc901ee474b6d9a1000000000000000000000000009b25796a57ae8c418bba130d5b78ddf25dbb230000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b5b6807d7c83f4db6ddc88c3dc247867039beafca361bae33448bdcefb625c8e231418427aa29f0812fd68d9e426b2ff1a942df0db831b51c3fc5d67f459c4255'
  reverts: true
  says: the same call reverts when the named manager is not the account that signed
  for:
  - notes
- id: certifier
  call: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  fn: isKYCVerified(address)(bool)
  args:
  - '0x1234567890123456789012345678901234567890'
  is: true
  says: the certifier in place answers true for an arbitrary address
  for:
  - notes
- id: entries
  storage: '0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47'
  slot: 11
  is: 370
  says: 370 entries are registered
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5652ac06, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-184, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Melon Competition: registering an entry needs the ECDSA signature of a manager account the sender
    names. PQ-21 INFORMATIONAL, liveness, no unfixed: the manager can send the registration itself, and another
    sender can name another signing account, so the amended text covers it (the old note said third-party). The
    path is live: no time guard, 370 of 10,000 places used. Refuter agreed; no correction.'
- who: "reader-184"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks and header facts re-ran ok, no duplicate. Melon Competition: registering an entry needs the ECDSA signature of a manager account the sender names. PQ-21 INFORMATIONAL, liveness, no unfixed: the"
  claims: "13e65714b85bbff30849301e392a1361165523c6f8ba4c3463733b06cdb5db98"
related: []
---

## What happens

This competition for Melon funds registers an entry with a signature from the fund manager it names. That signature stops counting if the manager's account takes real code; an EIP-7702 delegation keeps working. The competition ended in February 2018, but registration is still open.

## Evidence

- [termsAndConditionsAreSigned](https://etherscan.io/address/0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47#code) recovers the signer of the terms and compares it with the named manager.
- [registerForCompetition](https://etherscan.io/address/0x5652ac06e148b8c8d86c2c040fdbbbf98860ef47#code) requires that signature and records the sender as registrant beside the manager.

## Reviewer notes

### Mechanism

registerForCompetition (lines 169-203) requires termsAndConditionsAreSigned(manager, v, r, s) and isKYCVerified(msg.sender). The first (lines 84-98) recovers a fixed message, the hash of the terms, and compares the result with the manager argument; there is no ERC-1271 path. The manager need not be the sender: the sender is stored as registrant and is the one finalizeAndPayoutForHopeful pays. No line of registration reads startTime or endTime, and the certifier set at the block answers true for the oracle and for an unused address, so the path is live. A manager whose account takes real code fails the comparison. The registrant can name another account that signs, a manager can send the call itself, and a sender can call the manager's wallet first so that it vouches: the amended text covers the contract.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed path: registration has no time check, and a simulated registration passes at the block from the oracle's account and from an address never used before.
- Ruled out: another function that registers an entry: hopefuls.push is reached only in registerForCompetition, and the oracle's functions only disqualify, pay out and change the certifier (lines 208-247).
- Ruled out: a signature checked again later: disqualifyHopeful and finalizeAndPayoutForHopeful read no signature, so existing entries are unaffected.
- Ruled out: a third party that cannot act: the sender chooses the manager account and can be the manager; the certifier does not keep the manager from sending.
- Ruled out: a fixed gas amount: the precompile call forwards the remaining gas less a constant of 25,710.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
