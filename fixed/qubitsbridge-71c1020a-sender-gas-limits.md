---
id: qubitsbridge-71c1020a-sender-gas-limits
format: 2
title: QubitsBridge releases can run out of gas at the limit their sender sets
status: confirmed
severity: LOW
justification: A real release has little gas margin; EIP-8151 charges more per recovery. The sender can raise the
  limit.
category: breaks-at-activation
pattern: PQ-18
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  name: QubitsBridge
  code: verified
  code_url: https://etherscan.io/address/0x71c1020abf460342a3d5b6a96c719b95d1dfee40#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5cc95f47da9606bdd023adaf821b72262bf98942'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 41
impact: liveness
action: Re-estimate the gas limit of release calls under EIP-8151, which charges more for each signature check.
evidence_level: executed
checks:
- id: recover
  source: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  file: src/QubitsBridge.sol
  line: 88
  has: address signer = ECDSA.recover(hash, signatures[i]);
  says: release recovers every signature with ECDSA, with no gas amount fixed
  for:
  - evidence-1
  - what
- id: tx
  tx: '0xce83230891c40028f8c6c7e0507dddb8768cf58109fcc5a4af7f468ff721c730'
  to: '0x71c1020abf460342a3d5b6a96c719b95d1dfee40'
  ok: true
  says: a real call to release succeeded in block 26,395,134
  for:
  - evidence-2
  - justification
  - what
- id: replay-today
  replay: '0xce83230891c40028f8c6c7e0507dddb8768cf58109fcc5a4af7f468ff721c730'
  run: today
  ok: true
  says: replayed with today's rules it succeeds
  for:
  - evidence-2
  - justification
  - what
- id: replay-8151
  replay: '0xce83230891c40028f8c6c7e0507dddb8768cf58109fcc5a4af7f468ff721c730'
  run: eip8151
  ok: false
  says: replayed under EIP-8151 with the same gas limit it runs out of gas
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-71c1020a, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card). PQ-18 LOW stays LOW.'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: release (QubitsBridge.sol:88) calls ECDSA.recover per signature with no fixed gas; a real release at limit 87,107 fits PQ-18 (sender gas limit), no other card covers it."
  claims: "0c580c562bdc9a878aba7991fb02ca0282f47bb007a93a7d734fe0cc98a4db43"
related: []
---

## What happens

QubitsBridge releases tokens when attesters sign a batch; release recovers each signature with ECDSA. A real release used 86,182 gas under a limit of 87,107. Replayed under EIP-8151 it uses the whole limit and runs out of gas.

## Evidence

- [release](https://etherscan.io/address/0x71c1020abf460342a3d5b6a96c719b95d1dfee40#code) recovers one signer per signature in a loop.
- [Release transaction](https://etherscan.io/tx/0xce83230891c40028f8c6c7e0507dddb8768cf58109fcc5a4af7f468ff721c730) with a gas limit of 87,107.

## Reviewer notes

### Mechanism

release (QubitsBridge.sol line 83) calls ECDSA.recover once per signature (line 88); no gas is fixed in the code, so each recovery gets the caller's remaining gas. The traced transaction had limit 87,107 (used 86,182 today). The dossier's replay under EIP-8151 consumes the whole 87,107 and fails with out of gas. No replay with more gas is recorded, so that more gas fixes it rests on the code forwarding all gas to the recovery. Owner is 0x5cc9...8942 (setAttesters/pause only; no upgrade path).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a fixed gas amount for the recovery: none in release (lines 83-92), so this is not a fixed-gas card
- Ruled out: an ERC-1271 path: release only recovers (line 88)
- Ruled out: a replay with more gas is not in the dossier, so the fix is not shown by replay

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
