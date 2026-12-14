---
id: cyberagreementregistry-a9e808b8-signed-shortcut-lost
format: 2
title: Agreement parties whose accounts take real code must sign through a delegate
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a party moves its account to real code; it can then still sign through a delegate
  key.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa9e808b8ecbb60bb19abf026b5b863215bc4c134'
  name: CyberAgreementRegistry
  project: metalex
  code: verified
  code_url: https://etherscan.io/address/0x3eeedccdddab393541901e90b1b43a0b511d69cf#code
  proxy_of: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before a party's account takes real code, have it name a delegate key with setDelegation and submit its
  pending signatures.
evidence_level: source
checks:
- id: verify
  source: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  file: src/CyberAgreementRegistry.sol
  lines:
  - 1057
  - 1062
  has: address recoveredSigner = digest.recover(signature);
  says: _verifySignature recovers the signature with ECDSA and accepts it when it recovers the party
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-ok
  source: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  file: src/CyberAgreementRegistry.sol
  lines:
  - 1065
  - 1069
  has: 'if (delegation.delegate == recoveredSigner && '
  says: otherwise it accepts the signature when it recovers the party's unexpired delegate
  for:
  - evidence-1
  - what
- id: signcontract
  source: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  file: src/CyberAgreementRegistry.sol
  lines:
  - 532
  - 535
  has: msg.sender,
  says: signContract passes the caller as the signer to signContractFor
  for:
  - evidence-1
  - what
- id: verify-call
  source: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  file: src/CyberAgreementRegistry.sol
  lines:
  - 642
  - 645
  has: '!_verifySignature('
  says: signContractFor always checks the signature, whoever calls it
  for:
  - evidence-1
  - what
- id: setdelegation
  source: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  file: src/CyberAgreementRegistry.sol
  lines:
  - 543
  - 548
  has: 'delegations[msg.sender] = Delegation({delegate: delegate, expiry: expiry});'
  says: setDelegation stores the caller's delegate, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deal-tx
  tx: '0xd7c067cbf5dff3980dee184345dd1fe9088da5989666b0d6649b6a911ad0671a'
  to: '0x7f97642994fca902ca56c0c6c6970413b893854f'
  ok: true
  says: a deal transaction to 0x7f97642994fca902ca56c0c6c6970413b893854f succeeded
  for:
  - evidence-3
  - what
- id: signed-logs
  logs: '0xa9e808b8ecbb60bb19abf026b5b863215bc4c134'
  topic: '0x15b6614fc0b35df3dc3ae6b897b8a955b8a4d2ac2bac824e52d0759ae66e73d9'
  from: 26401000
  to: 26402999
  count: 2
  says: the registry emitted two AgreementSigned events between blocks 26,401,000 and 26,402,999
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - notes
- id: no-pause
  selector: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  fn: paused()
  absent: true
  says: the implementation has no paused() function
  for:
  - what
- id: team
  source: '0x3eeedccdddab393541901e90b1b43a0b511d69cf'
  file: src/CyberAgreementRegistry.sol
  line: 33
  has: copyright MetaLeX Labs, Inc.
  says: the verified source names MetaLeX Labs as its owner
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-a9e808b8, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: MetaLeX CyberAgreementRegistry signs by ECDSA only, a party can name
    a delegate by direct call (setDelegation); no contract holds a signature to check later. The refuter agrees.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "05c6906d18558c5fb90bc9517c8da65760b841312461754a7aedf123bb569fca"
related: []
---

## What happens

The registry records a party's signature only if ECDSA recovers the party or a delegate it named, even when the party calls it. A party whose account takes real code loses its own signature but can name a delegate key by a direct call. It is live: signatures were recorded at block 26,402,363.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xa9e808b8ecbb60bb19abf026b5b863215bc4c134#code) accepts a signature only if ECDSA recovers the party or its delegate; signContract checks it too.
- [setDelegation](https://etherscan.io/address/0xa9e808b8ecbb60bb19abf026b5b863215bc4c134#code) lets the caller name a delegate key without a signature.
- [A deal transaction](https://etherscan.io/tx/0xd7c067cbf5dff3980dee184345dd1fe9088da5989666b0d6649b6a911ad0671a) recorded two parties' signatures in the registry.

## Reviewer notes

### Mechanism

The proxy runs CyberAgreementRegistry at 0x3eeedccdddab393541901e90b1b43a0b511d69cf. signContract (lines 526-541) passes msg.sender to signContractFor, which always calls _verifySignature (lines 642-659), so a direct call needs a signature too. _verifySignature (lines 1048-1072) recovers the EIP-712 digest with OpenZeppelin ECDSA and accepts the party itself or the unexpired delegate in delegations[party]. Under EIP-8151 a party whose account has real code no longer recovers; an EIP-7702 delegation still does. setDelegation (lines 543-550) is a plain call by the party that stores any non-zero delegate, so the party can keep signing through a delegate key that has no real code. voidContractFor (lines 752-812) uses the same recover-or-delegate check through _verifyVoidSignature (lines 1126-1150), skipped when the agreement's finalizer calls. signContractWithEvidenceFor (lines 1367-1375) uses the same check. A signature a party gave but nobody submitted fails once that party's account has real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the implementation code has no isValidSignature(bytes32,bytes) selector and _verifySignature only recovers (lines 1048-1072).
- Ruled out: a pause that closes the path: the implementation has no paused() selector and the signing functions have no pause guard.
- Ruled out: a signature checked later after others relied on it: in the deal transaction 0xd7c067cbf5dff3980dee184345dd1fe9088da5989666b0d6649b6a911ad0671a the contract is created, both parties' signatures recorded and 1 USDC paid to 0x7f97642994fca902ca56c0c6c6970413b893854f in one call, so a failed check reverts the payment too. Other finalizer contracts that submit held signatures later were not listed (it needs logs beyond the window read).
- Ruled out: a gas amount fixed in the code: OpenZeppelin ECDSA forwards all gas to the precompile.
- Ruled out: the delegate path does not let a party with real code sign in its own name; it needs a separate key without real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
