---
id: daverifierecdsa-eedd9c29-fixed-signer
format: 2
title: Phylax DA prover key is fixed in this verifier and must not take real code
status: confirmed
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
  copies: 4
  family: '0x9867d6fe2c68cebb6974f17d7bf0184c96d6f5324b91dd3d1568267f3cf852ee'
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the DA prover key free of real code, or upgrade the StateOracle to a new verifier with a new key before it migrates.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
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
- id: oracle-verifier
  call: "0xbfbc833f12e973bd4a2cc46aae959ad1b9531262"
  fn: "DA_VERIFIER()(address)"
  is: "0xeedd9c29d597b378108483bd46eadc65044713f1"
  says: "Phylax's StateOracle checks proofs with this verifier"
  for: [notes]
- id: oracle-fixed
  source: "0xcd5fd8b8e0be3b9f9ce5c7e176e19e4add924686"
  file: src/StateOracle.sol
  line: 24
  has: "IDAVerifier public immutable DA_VERIFIER;"
  says: "the StateOracle's verifier is fixed in its implementation, so no setting replaces it"
  for: [action, notes]
- id: oracle-impl
  storage: "0xbfbc833f12e973bd4a2cc46aae959ad1b9531262"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x000000000000000000000000cd5fd8b8e0be3b9f9ce5c7e176e19e4add924686"
  says: "the StateOracle is a proxy running 0xcd5fd8b8"
  for: [notes]
- id: oracle-admin
  storage: "0xbfbc833f12e973bd4a2cc46aae959ad1b9531262"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x000000000000000000000000d808cf91d30a99dcb8f6d8c3563475628863bdee"
  says: "its proxy admin is 0xd808cf91"
  for: [notes]
- id: oracle-admin-owner
  call: "0xd808cf91d30a99dcb8f6d8c3563475628863bdee"
  fn: "owner()(address)"
  is: "0x2913e84c4a9065dab453c6746b61fd5f99ace221"
  says: "0x2913e84c owns that proxy admin"
  for: [notes]
- id: oracle-upgrade
  call: "0xd808cf91d30a99dcb8f6d8c3563475628863bdee"
  fn: "upgradeAndCall(address,address,bytes)()"
  args: ["0xbfbc833f12e973bd4a2cc46aae959ad1b9531262", "0xcd5fd8b8e0be3b9f9ce5c7e176e19e4add924686", "0x"]
  from: "0x2913e84c4a9065dab453c6746b61fd5f99ace221"
  is: "0x"
  says: "that owner can upgrade the StateOracle"
  for: [action, notes]
- id: oracle-owner-code
  code: "0x2913e84c4a9065dab453c6746b61fd5f99ace221"
  is: empty
  says: "the owner is a plain account"
  for: [notes]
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
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block; the readers record answers the closed question, and the signed path stays as the card says."
  claims: "27dcccce21c317a352785cc7d3c59282b30dda53441cfa82002d3860082a51d4"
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

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): Phylax's StateOracle, the proxy 0xbfbc833f, whose implementation 0xcd5fd8b8 fixes this verifier in its code (immutable DA_VERIFIER). It checks assertions, and its code has no call that could pay out ETH or a token. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- No setting replaces the verifier in the StateOracle. Its proxy can be upgraded to an implementation that names a new one: the ProxyAdmin 0xd808cf91 belongs to 0x2913e84c, a plain account.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a prover with code: verifyDA uses ECDSA recovery only (line 29).
- Ruled out: a dead key: the prover has no code and has never sent a transaction; it only signs, so it is presumed live.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: who reads it and who can change it answered, and the question closed (#6131).
