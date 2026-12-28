---
id: daverifierecdsa-eedd9c29-fixed-signer
format: 2
title: Phylax DA prover key is fixed in this verifier and must not take real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, users of the verifier lose the proof and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xeedd9c29d597b378108483bd46eadc65044713f1'
  name: DAVerifierECDSA
  code: verified
  code_url: https://etherscan.io/address/0xeedd9c29d597b378108483bd46eadc65044713f1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Have the DA prover keep its account free of real code, or deploy a new verifier with a new key before it
  migrates.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/42dc589b66c6bda4b7fa877627affebf17c6c8ee/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: rec
  source: '0xeedd9c29d597b378108483bd46eadc65044713f1'
  file: src/verification/da/DAVerifierECDSA.sol
  has: return ECDSA.recoverCalldata(assertionId, proof) == DA_PROVER;
  says: the proof must recover to DA_PROVER
  line: 29
  for:
  - evidence-1
  - justification
  - what
- id: imm
  source: '0xeedd9c29d597b378108483bd46eadc65044713f1'
  file: src/verification/da/DAVerifierECDSA.sol
  has: address public immutable DA_PROVER;
  says: the prover is an immutable set at deployment
  lines:
  - 15
  - 20
  for:
  - action
  - evidence-1
  - justification
  - what
- id: prover
  call: '0xeedd9c29d597b378108483bd46eadc65044713f1'
  fn: DA_PROVER()(address)
  is: '0x3c03f3b143fb9da33856c0e2204cb4b4d40276c9'
  says: the DA prover
  for:
  - action
  - what
- id: pcode
  code: '0x3c03f3b143fb9da33856c0e2204cb4b4d40276c9'
  is: empty
  says: the prover has no code
  for:
  - what
- id: who-sends
  source: '0xeedd9c29d597b378108483bd46eadc65044713f1'
  file: 'src/verification/da/DAVerifierECDSA.sol'
  line: 28
  has: 'function verifyDA(bytes32 assertionId, bytes calldata, bytes calldata proof) external view returns (bool verified) {'
  says: 'any contract asks the verifier; the prover is never called'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-eedd9c29, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Phylax DA prover key is fixed in this verifier and must not take real code. Phylax''s DA verifier
    accepts a data-availability proof only when it ECDSA-recovers to the prover key fixed at deployment, 0x3c03...76c9.
    If that account takes real code, every proof fails until users of this verifier switch to a new one; an EIP-7702
    delegation keeps working. Have the DA prover keep its account free of real code, or deploy a new verifier with
    a new key before it INFORMATIONAL PQ-17 (candidate), moved from the old INFORMATIONAL entry. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: users of the verifier need the key's signature and lose the proof; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "7f44a3c1aa2feece6f262ab76d3c0efbcfa5d089227127d80092ceb72868fba7"
related: []
---

## What happens

Phylax's DA verifier accepts a data-availability proof only when it ECDSA-recovers to the prover key fixed at deployment, 0x3c03...76c9. If that account takes real code, every proof fails until users of this verifier switch to a new one. Users of the verifier can't make the key vouch.

## Evidence

- [verifyDA](https://etherscan.io/address/0xeedd9c29d597b378108483bd46eadc65044713f1#code) returns true only when the ECDSA-recovered signer equals the immutable DA_PROVER.

## Reviewer notes

### Mechanism

verifyDA (DAVerifierECDSA.sol lines 28-30) recovers the assertion id's signature with solady ECDSA.recoverCalldata and compares it with DA_PROVER, an immutable set in the constructor (lines 15-21). The contract has no setter or upgrade path. Under the amended EIP-8151 only the key's own code could vouch for its signature. Users of the verifier lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): Phylax's 0xbfbc833f, and 0xcd5fd8b8, which holds the address in its code; they check assertions, and their code has no call that could pay out ETH or a token. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a prover with code: verifyDA uses ECDSA recovery only (line 29).
- Ruled out: a dead key: the prover has no code and has never sent a transaction; it only signs, so it is presumed live.

### Questions

- Which contract calls verifyDA on 0xeedd9c29d597b378108483bd46eadc65044713f1 (Phylax's assertion registry or state oracle), and can its admin switch to another DA verifier by a setting? That decides whether the fix is a setting or a redeployment.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
