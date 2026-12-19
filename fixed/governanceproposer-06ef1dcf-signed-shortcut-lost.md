---
id: governanceproposer-06ef1dcf-signed-shortcut-lost
format: 2
title: Aztec proposers keep signalling by direct call after moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a proposer moves its own account to real code; it can still signal by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06ef1dcf87e419c48b94a331b252819fadbd63ef'
  name: GovernanceProposer
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0x06ef1dcf87e419c48b94a331b252819fadbd63ef#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Send signals from the proposer's own account by direct call once that account has real code.
evidence_level: source
checks:
- id: c1
  source: '0x06ef1dcf87e419c48b94a331b252819fadbd63ef'
  file: lib/l1-contracts/src/shared/libraries/SignatureLib.sol
  line: 25
  has: address recovered = ECDSA.recover(_digest, _signature.v, _signature.r, _signature.s);
  says: SignatureLib.verify recovers the signer with ECDSA.recover
  for:
  - what
- id: c2
  source: '0x06ef1dcf87e419c48b94a331b252819fadbd63ef'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery uses the ecrecover precompile
  for:
  - notes
- id: empty
  source: '0x06ef1dcf87e419c48b94a331b252819fadbd63ef'
  file: lib/l1-contracts/src/governance/proposer/EmpireBase.sol
  has: if (_sig.isEmpty()) {
  says: an empty signature takes the direct-call branch
  line: 292
  for:
  - action
  - evidence-1
  - what
- id: direct
  source: '0x06ef1dcf87e419c48b94a331b252819fadbd63ef'
  file: lib/l1-contracts/src/governance/proposer/EmpireBase.sol
  has: require(msg.sender == signaler, Errors.EmpireBase__OnlyProposerCanSignal(msg.sender, signaler));
  says: the proposer itself can signal by calling
  line: 293
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sig
  source: '0x06ef1dcf87e419c48b94a331b252819fadbd63ef'
  file: lib/l1-contracts/src/governance/proposer/EmpireBase.sol
  has: require(_sig.verify(signaler, digest), Errors.EmpireBase__OnlyProposerCanSignal(msg.sender, signaler));
  says: otherwise the proposer's ECDSA signature is required
  line: 298
  for:
  - evidence-1
  - what
- id: inst
  call: '0x06ef1dcf87e419c48b94a331b252819fadbd63ef'
  fn: getInstance()(address)
  is: '0xe37a2663cc9c119ba41572c40fab0bbb23a5402f'
  says: the rollup whose proposers signal
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-06ef1dcf, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Aztec proposers keep signalling by direct call after moving to real code. Aztec''s governance proposer
    counts a payload signal from the slot''s proposer, signed with ECDSA or sent by the proposer itself. A proposer
    whose account moves to real code loses only the signed form and still signals by calling directly. Send signals
    from the proposer''s own account by direct call once that account has real code. INFORMATIONAL PQ-19 (confirmed),
    moved from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

Aztec's governance proposer counts a payload signal from the slot's proposer, signed with ECDSA or sent by the proposer itself. A proposer whose account moves to real code loses only the signed form and still signals by calling directly.

## Evidence

- [_internalSignal](https://etherscan.io/address/0x06ef1dcf87e419c48b94a331b252819fadbd63ef#code) accepts an empty signature when the caller is the proposer, else recovers it with ECDSA.

## Reviewer notes

### Mechanism

EmpireBase._internalSignal takes the current proposer of the canonical rollup as signaler. With an empty signature it requires msg.sender == signaler (lines 292-293); otherwise it verifies the signature with SignatureLib.verify (line 298, ECDSA.recover at SignatureLib line 25). A proposer with real code cannot sign, but can still call signal itself.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
