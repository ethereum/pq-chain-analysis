---
id: slashingproposer-a2ff1bf7-rotate-signer-before-migrating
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
  address: '0xa2ff1bf784d6b1d7ba1bfd67c3538b85f9f85295'
  name: SlashingProposer
  project: aztec
  code: verified
  code_url: https://etherscan.io/address/0xa2ff1bf784d6b1d7ba1bfd67c3538b85f9f85295#code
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
  source: '0xa2ff1bf784d6b1d7ba1bfd67c3538b85f9f85295'
  file: src/shared/libraries/SignatureLib.sol
  line: 25
  has: address recovered = ECDSA.recover(_digest, _signature.v, _signature.r, _signature.s);
  says: SignatureLib.verify recovers the signer with ECDSA.recover.
  for:
  - evidence-1
  - what
- id: c2
  source: '0xa2ff1bf784d6b1d7ba1bfd67c3538b85f9f85295'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.tryRecover uses the ecrecover precompile.
  for:
  - what
- id: vote
  source: '0xa2ff1bf784d6b1d7ba1bfd67c3538b85f9f85295'
  file: src/core/slashing/SlashingProposer.sol
  has: require(_sig.verify(proposer, digest), Errors.SlashingProposer__InvalidSignature());
  says: vote accepts votes only with the current proposer's signature
  lines:
  - 389
  - 402
  for:
  - evidence-1
  - justification
  - what
- id: inst
  call: '0xa2ff1bf784d6b1d7ba1bfd67c3538b85f9f85295'
  fn: INSTANCE()(address)
  is: '0xe37a2663cc9c119ba41572c40fab0bbb23a5402f'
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
- who: r-a2ff1bf7, the row's refuter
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

- [vote](https://etherscan.io/address/0xa2ff1bf784d6b1d7ba1bfd67c3538b85f9f85295#code) requires the current proposer's ECDSA signature over the votes and slot.

## Reviewer notes

### Mechanism

vote (SlashingProposer.sol line 389) takes the current proposer from the rollup 0xe37a2663 and requires its signature over the vote digest (line 402); SignatureLib.verify uses ECDSA.recover (line 25). There is no direct-call alternative in vote. Proposers are the rollup's attesters, which their withdrawers can exit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a direct-call path: vote checks only the signature (lines 389-402).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
