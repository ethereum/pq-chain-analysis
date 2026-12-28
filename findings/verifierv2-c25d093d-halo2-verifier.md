---
id: verifierv2-c25d093d-halo2-verifier
format: 2
title: Zircuit's retired Halo2 verifier accepts forgeable BN254 proofs
status: confirmed
severity: LOW
justification: "Zircuit's portal takes withdrawals from games that call no proof verifier; only its upgrade Safe can change that."
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc25d093d3a3f58952252d2e763beaf2559dc9737'
  name: VerifierV2
  project: zircuit
  code: verified
  code_url: https://etherscan.io/address/0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0#code
  proxy_of: '0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5b1ef673d9c316b3ee9ed3b4e3cc84952bfc5257'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: c1
  source: '0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0'
  file: src/L1/VerifierV2.sol
  line: 1772
  has: eq(staticcall(gas(), 0x7, 0x3cc0, 0x60, 0x3cc0, 0x40), 1),
  says: Line 1772 calls the BN254 ecMul precompile (0x07) and requires success.
  for:
  - evidence-1
  - justification
  - what
- id: c2
  source: '0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0'
  file: src/L1/VerifierV2.sol
  line: 1780
  has: eq(staticcall(gas(), 0x6, 0x3d20, 0x80, 0x3d20, 0x40), 1),
  says: Line 1780 calls the BN254 ecAdd precompile (0x06) and requires success.
  for:
  - evidence-2
  - justification
  - what
- id: c3
  source: '0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0'
  file: src/L1/VerifierV2.sol
  line: 1787
  has: eq(staticcall(gas(), 0x7, 0x3da0, 0x60, 0x3da0, 0x40), 1),
  says: Line 1787 calls ecMul (0x07) on proof data.
  for:
  - evidence-1
  - what
- id: c4
  source: '0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0'
  file: src/L1/VerifierV2.sol
  line: 1795
  has: eq(staticcall(gas(), 0x6, 0x3e00, 0x80, 0x3e00, 0x40), 1),
  says: Line 1795 calls ecAdd (0x06) to accumulate points.
  for:
  - evidence-2
- id: c5
  source: '0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0'
  file: src/L1/VerifierV2.sol
  line: 1802
  has: eq(staticcall(gas(), 0x7, 0x3e80, 0x60, 0x3e80, 0x40), 1),
  says: Line 1802 calls ecMul (0x07) on proof data.
  for:
  - evidence-1
- id: c6
  source: '0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0'
  file: src/L1/VerifierV2.sol
  line: 1810
  has: eq(staticcall(gas(), 0x6, 0x3ee0, 0x80, 0x3ee0, 0x40), 1),
  says: Line 1810 calls ecAdd (0x06) to accumulate points.
  for:
  - evidence-2
- id: game-type
  call: "0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1"
  fn: "respectedGameType()(uint32)"
  is: 1
  says: "Zircuit's portal accepts permissioned dispute games (type 1)"
  for: [justification, what, notes]
- id: game-factory
  call: "0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1"
  fn: "disputeGameFactory()(address)"
  is: "0x6b9e81504e961a9cdf81a06e916720fb4c273e90"
  says: "the portal reads games from this factory"
  for: [justification, notes]
- id: game-impl
  call: "0x6b9e81504e961a9cdf81a06e916720fb4c273e90"
  fn: "gameImpls(uint32)(address)"
  args: ["1"]
  is: "0xe1dffcbe4e22b813f26d2106d943c102e7cab87e"
  says: "the factory's type 1 game"
  for: [justification, notes]
- id: no-type-0
  call: "0x6b9e81504e961a9cdf81a06e916720fb4c273e90"
  fn: "gameImpls(uint32)(address)"
  args: ["0"]
  is: "0x0000000000000000000000000000000000000000"
  says: "the factory has no permissionless game"
  for: [notes]
- id: not-in-game
  bytecode: "0xe1dffcbe4e22b813f26d2106d943c102e7cab87e"
  has: "c25d093d3a3f58952252d2e763beaf2559dc9737"
  absent: true
  says: "that game's code does not hold this verifier's address"
  for: [justification, what, notes]
- id: portal-admin
  storage: "0x17bfafa932d2e23bd9b909fd5b4d2e2a27043fb1"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000003a317fcee068868be7628efb233170df2dd5b71d"
  says: "the portal's proxy admin"
  for: [justification, notes]
- id: portal-admin-owner
  call: "0x3a317fcee068868be7628efb233170df2dd5b71d"
  fn: "owner()(address)"
  is: "0x4a4962275df8c60a80d3a25faec5aa7de116a746"
  says: "its owner, who alone can upgrade the portal, is the Safe 0x4a496227"
  for: [justification, notes]
- id: factory-owner
  call: "0x6b9e81504e961a9cdf81a06e916720fb4c273e90"
  fn: "owner()(address)"
  is: "0x4a4962275df8c60a80d3a25faec5aa7de116a746"
  says: "the same Safe sets the factory's games"
  for: [justification, notes]
- id: pairing
  source: "0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0"
  file: "src/L1/VerifierV2.sol"
  line: 2159
  has: "eq(staticcall(gas(), 0x8, 0x4fc0, 0x180, 0x4fc0, 0x20), 1),"
  says: "the last step is a call to the BN254 pairing precompile"
  for: [what, notes]
- id: not-in-oracle
  bytecode: "0xf243bed163251380e78068d317ae10f26042b292"
  has: "c25d093d3a3f58952252d2e763beaf2559dc9737"
  absent: true
  says: "the code of Zircuit's output oracle does not hold this verifier's address"
  for: [notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review16 (verified source of VerifierV2 and the L2OutputOracle/OptimismPortal implementations, on-chain reads)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Zircuit's portal takes withdrawals from permissioned games that name no proof verifier; only the upgrade Safe can change that; withdrawals run without this contract."
  claims: "58cdbb85559b64e8354e3ae046ce078626d93a03d44a23ea92c7e7d84125fd1a"
related: []
---

## What happens

This contract is Zircuit's Halo2-KZG proof verifier and accepts a proof when its BN254 elliptic-curve checks succeed. With the setup trapdoor, a quantum attacker could make it accept a false proof, but it no longer guards any withdrawals.

## Evidence

- [VerifierV2](https://etherscan.io/address/0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0#code) checks the proof with BN254 ecMul (0x07) precompile calls.
- [VerifierV2](https://etherscan.io/address/0x5d4f36e70ab3ccd8ca898a06c2d725b22a1d57f0#code) combines proof points with BN254 ecAdd (0x06) precompile calls.

## Reviewer notes

### Mechanism

VerifierV2 is a generated snark-verifier contract that has only a fallback. It accumulates proof and verifying-key points with ecMul (0x07, lines 1772, 1787, 1802, 1817) and ecAdd (0x06, lines 1780, 1795, 1810, 1825) staticcalls. Each result is ANDed into `success`, and a final ecPairing (0x08) call stands at line 2159. Zircuit's portal proves withdrawals against permissioned dispute games (game-type, game-impl), whose code does not name this verifier (not-in-game); neither does the older output oracle (not-in-oracle). Only the Safe 0x4a496227 can upgrade the portal or set another game.

### Checks

- Header facts: this address alone, at block 26,438,999.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: LOW kept under the closed-path ruling (#5908): the portal's games call no proof verifier, only the upgrade Safe can change them, and withdrawals run without this contract. Portal, game and Safe are now checked.
