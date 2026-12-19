---
id: slashingproposer-8a36b8f2-rotate-signer-before-migrating
format: 2
title: Aztec slashing votes stop for proposers that move to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a proposer moves its own account to real code; it can exit and restake first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8a36b8f2ca71d8d8bd98e03ebf8b4d0939daf0ba'
  name: SlashingProposer
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0x8a36b8f2ca71d8d8bd98e03ebf8b4d0939daf0ba#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Exit each attester and stake a new key before moving that attester's account to real code.
evidence_level: source
checks:
- id: c1
  source: '0x8a36b8f2ca71d8d8bd98e03ebf8b4d0939daf0ba'
  file: src/shared/libraries/SignatureLib.sol
  line: 25
  has: address recovered = ECDSA.recover(_digest, _signature.v, _signature.r, _signature.s);
  says: SignatureLib.verify checks signatures with ECDSA.recover against the expected signer.
  for:
  - evidence-1
  - what
- id: c2
  source: '0x8a36b8f2ca71d8d8bd98e03ebf8b4d0939daf0ba'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA recovery uses the ecrecover precompile.
  for:
  - what
- id: vote
  source: '0x8a36b8f2ca71d8d8bd98e03ebf8b4d0939daf0ba'
  file: src/core/slashing/SlashingProposer.sol
  has: require(_sig.verify(proposer, digest), Errors.SlashingProposer__InvalidSignature());
  says: vote accepts votes only with the current proposer's signature
  lines:
  - 386
  - 399
  for:
  - evidence-1
  - justification
  - what
- id: inst
  call: '0x8a36b8f2ca71d8d8bd98e03ebf8b4d0939daf0ba'
  fn: INSTANCE()(address)
  is: '0x91ff8bbd8ebb07893010d50a48a1609e5ebd8e34'
  says: the rollup whose proposers vote
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8a36b8f2, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Aztec slashing votes stop for proposers that move to real code. This slashing proposer records
    a round''s slashing votes only when the slot''s current proposer signs them with ECDSA. A proposer whose account
    moves to real code cannot vote in its slots until it exits and restakes a new key. An EIP-7702 delegation keeps
    working. Exit each attester and stake a new key before moving that attester''s account to real code. INFORMATIONAL
    PQ-17 (confirmed), re-rated from the old unrated entry. Refuter agreed.'
related: []
---

## What happens

This slashing proposer records a round's slashing votes only when the slot's current proposer signs them with ECDSA. A proposer whose account moves to real code cannot vote in its slots until it exits and restakes a new key. An EIP-7702 delegation keeps working.

## Evidence

- [vote](https://etherscan.io/address/0x8a36b8f2ca71d8d8bd98e03ebf8b4d0939daf0ba#code) requires the current proposer's ECDSA signature over the votes and slot.

## Reviewer notes

### Mechanism

vote (SlashingProposer.sol line 386) takes the current proposer from the rollup 0x91ff8bbd and requires its signature over the vote digest (line 399); SignatureLib.verify uses ECDSA.recover (line 25). There is no direct-call alternative in vote. Proposers are the rollup's attesters, which their withdrawers can exit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call path: vote checks only the signature (lines 386-399).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
