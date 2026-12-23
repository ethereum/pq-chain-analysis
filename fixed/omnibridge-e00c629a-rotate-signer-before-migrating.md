---
id: omnibridge-e00c629a-rotate-signer-before-migrating
format: 2
title: OmniBridge's signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the key's account moves to real code; the admin Safe can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe00c629afaccb0510995a2b95560e446a24c85b9'
  name: OmniBridge
  code: verified
  code_url: https://etherscan.io/address/0x53785920165fbdf33b3f56885dbc8d12854ac414#code
  proxy_of: '0x53785920165fbdf33b3f56885dbc8d12854ac414'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 24620179
  whose: users
  basis: held
activity:
  txs_90d: 5920
impact: liveness
action: Have the admin Safe set a new key with setNearBridgeDerivedAddress before the current key's account takes
  real code.
evidence_level: source
checks:
- id: recover-fin
  source: '0x53785920165fbdf33b3f56885dbc8d12854ac414'
  file: src/omni-bridge/contracts/OmniBridge.sol
  line: 216
  has: if (ECDSA.recover(hashed, signatureData) != nearBridgeDerivedAddress) {
  says: finTransfer requires the stored key's signature
  for:
  - evidence-1
  - justification
  - what
- id: pay-eth
  source: '0x53785920165fbdf33b3f56885dbc8d12854ac414'
  file: src/omni-bridge/contracts/OmniBridge.sol
  line: 221
  has: 'payload.recipient.call{value: payload.amount}("");'
  says: after the check it sends escrowed ETH
  for:
  - what
  - whose
- id: pay-token
  source: '0x53785920165fbdf33b3f56885dbc8d12854ac414'
  file: src/omni-bridge/contracts/OmniBridge.sol
  line: 229
  has: IERC20(payload.tokenAddress).safeTransfer(payload.recipient, payload.amount);
  says: after the check it sends escrowed tokens
  for:
  - what
- id: lock-token
  source: '0x53785920165fbdf33b3f56885dbc8d12854ac414'
  file: src/omni-bridge/contracts/OmniBridge.sol
  line: 273
  has: IERC20(tokenAddress).safeTransferFrom(msg.sender, address(this), amount);
  says: users' tokens are escrowed here by initTransfer
  for:
  - whose
- id: setter
  source: '0x53785920165fbdf33b3f56885dbc8d12854ac414'
  file: src/omni-bridge/contracts/OmniBridge.sol
  lines:
  - 316
  - 320
  has: nearBridgeDerivedAddress = nearBridgeDerivedAddress_;
  says: the admin can replace the key
  for:
  - action
  - justification
  - what
- id: stored
  call: '0xe00c629afaccb0510995a2b95560e446a24c85b9'
  fn: nearBridgeDerivedAddress()(address)
  is: '0x22eb4d37677ed931d9de2218cece1a832a147490'
  says: the stored key
  for:
  - what
- id: signer-code
  code: '0x22eb4d37677ed931d9de2218cece1a832a147490'
  is: empty
  says: the key account has no code today
  for:
  - justification
- id: admin-role
  call: '0xe00c629afaccb0510995a2b95560e446a24c85b9'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x2468603819bf09ed3fb6f3efeff24b1955f3cde1'
  is: 'true'
  says: the Safe holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - justification
- id: safe-threshold
  call: '0x2468603819bf09ed3fb6f3efeff24b1955f3cde1'
  fn: getThreshold()(uint256)
  is: '3'
  says: the admin Safe needs 3 signatures
  for:
  - action
- id: replay-8151
  replay: '0xae88af19e2ab26c6417a6a1abfeceb05487f67eac560bb925d0a4f78a944da1e'
  run: eip8151
  ok: true
  says: a real finTransfer passes under EIP-8151 alone
  for:
  - evidence-2
- id: replay-code
  replay: '0xae88af19e2ab26c6417a6a1abfeceb05487f67eac560bb925d0a4f78a944da1e'
  run: eip8151_signer_code
  ok: false
  says: it reverts with real code at the signer
  for:
  - evidence-2
  - what
- id: replay-deleg
  replay: '0xae88af19e2ab26c6417a6a1abfeceb05487f67eac560bb925d0a4f78a944da1e'
  run: eip8151_signer_delegated
  ok: true
  says: it passes with a delegation at the signer
  for:
  - what
- id: tx-to
  tx: '0xae88af19e2ab26c6417a6a1abfeceb05487f67eac560bb925d0a4f78a944da1e'
  to: '0xe00c629afaccb0510995a2b95560e446a24c85b9'
  ok: true
  says: the replayed transaction calls OmniBridge directly
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: RefuterB66b, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: OmniBridge: the 3-of-5 admin Safe can replace the NEAR-derived key before that account takes
    code: a rotate-signer notice, INFORMATIONAL (the bridge''s quantum exposure is the separate PQ-4 card). Re-rated
    MEDIUM to INFORMATIONAL. Refuter agreed.'
related: []
---

## What happens

OmniBridge releases escrowed ETH and tokens, and mints bridged tokens, only on an ECDSA signature from one stored key derived by NEAR. If that key's account takes real code, every transfer out stops until the admin sets a new key. An EIP-7702 delegation keeps working.

## Evidence

- [finTransfer](https://etherscan.io/address/0x53785920165fbdf33b3f56885dbc8d12854ac414#code) reverts unless ECDSA.recover returns nearBridgeDerivedAddress.
- A real [finTransfer](https://etherscan.io/tx/0xae88af19e2ab26c6417a6a1abfeceb05487f67eac560bb925d0a4f78a944da1e) passes under EIP-8151 and reverts with real code at the signer.

## Reviewer notes

### Mechanism

finTransfer (OmniBridge.sol, lines 190-242) hashes the payload and reverts unless ECDSA.recover(hashed, signatureData) equals nearBridgeDerivedAddress (line 216), then sends ETH, mints or transfers tokens to the recipient. deployToken uses the same check (line 107). setNearBridgeDerivedAddress (lines 316-320, DEFAULT_ADMIN_ROLE) replaces the key; a 3-of-5 Safe holds that role. The key account has no code and nonce 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: finTransfer only compares the recovered address (line 216).
- Ruled out: a break with nobody migrating: the replay passes under EIP-8151 alone.
- Ruled out: the quantum-exposure finding on the same key is filed separately (omnibridge-e00c629a-operator-key).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
