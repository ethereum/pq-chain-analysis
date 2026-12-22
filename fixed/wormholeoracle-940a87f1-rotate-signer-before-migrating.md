---
id: wormholeoracle-940a87f1-rotate-signer-before-migrating
format: 2
title: Wormhole oracle rejects messages signed by a guardian on real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a guardian moves its account to real code; the guardian set is held by Wormhole.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  name: WormholeOracle
  code: verified
  code_url: https://etherscan.io/address/0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x712e90032d8f44be276a903e1769d64dd1c7f45a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 42
impact: liveness
evidence_level: source
checks:
- id: ecdsa
  source: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  file: src/integrations/oracles/wormhole/external/callworm/WormholeVerifier.sol
  line: 124
  has: address signatory = ecrecover(hash, v, r, s);
  says: each guardian signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  source: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  file: src/integrations/oracles/wormhole/external/callworm/WormholeVerifier.sol
  line: 128
  has: if (signatory == address(0)) revert InvalidSignatory();
  says: an empty recovery reverts the message
  for:
  - evidence-1
  - what
- id: match
  source: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  file: src/integrations/oracles/wormhole/external/callworm/WormholeVerifier.sol
  line: 144
  has: if (signatory != guardianSet.keys[guardianIndex]) revert VMSignatureInvalid();
  says: the recovered address must equal the guardian key at that index
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  file: src/integrations/oracles/wormhole/external/callworm/WormholeVerifier.sol
  line: 55
  has: getGuardianSet(guardianSetIndex);
  says: the guardian set is read from the Wormhole contract
  for:
  - justification
  - what
- id: wormhole
  call: '0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c'
  fn: WORMHOLE()(address)
  args: []
  is: '0x98f3c9e6E3fAce36bAAd05FE09d375Ef1464288B'
  says: the oracle points at Wormhole's core contract
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-940a87f1, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecrecover at WormholeVerifier.sol:124 compared with guardian key at line 144 (reverts line 128); quorum check at line 78; no ERC-1271 or alternate signer path in source."
  claims: "73d758bd4ed437d3ce5751f2782953a56075a43ef815ed0a32a843e1f83c5769"
related: []
---

## What happens

The oracle accepts a Wormhole message only when its guardian signatures recover to keys in Wormhole's guardian set. A guardian whose account takes real code no longer recovers, so a message carrying its signature reverts. An EIP-7702 delegation keeps working.

## Evidence

- [verifySignatures](https://etherscan.io/address/0x940a87f18ceb24e58c447851cbb3a57c6fa8d52c#code) recovers each signature with ecrecover and reverts unless it equals the guardian key at its index.

## Reviewer notes

### Mechanism

receiveMessage calls parseAndVerifyVM, which reads the guardian set from the Wormhole core contract (immutable WORMHOLE_STATE) and runs verifySignatures: ecrecover per signature, revert if zero (InvalidSignatory) or if it differs from the key at the given index (VMSignatureInvalid). Under EIP-8151 ecrecover returns nothing for a guardian account with real code, so any VAA carrying that guardian's signature reverts; a relayer can use other guardians' signatures as long as the count meets quorum. The guardian keys live in Wormhole's contract, so who can replace them is not read here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for guardians with code: verifySignatures has none.
- Ruled out: the owner (admin) of this contract cannot change the guardian keys: they are read from the Wormhole contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
