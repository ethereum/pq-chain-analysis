---
id: bridge-b66bbf23-fixed-signer
format: 2
title: zkFair bridge's MPC key is fixed and its address must never take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the MPC key's address moves to real code; nothing here can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0xb66bbf236ce102a1de692f2a034b9db245986671#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have the MPC key holders keep the key's address free of real code; replacing the key needs a new bridge
  deployment.
evidence_level: source
checks:
- id: exec
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  has: if (!verify(proposals, signature)) revert InvalidProposalSigner();
  says: execution needs the MPC signature
  line: 322
  for:
  - what
- id: rec
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  has: return signer == _MPCAddress;
  says: the recovered signer must equal the MPC address
  lines:
  - 424
  - 428
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  has: if (_MPCAddress != address(0)) revert MPCAddressIsNotUpdatable();
  says: a set MPC key cannot be replaced
  lines:
  - 364
  - 367
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mpc
  call: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  fn: _MPCAddress()(address)
  is: '0xb2a240c6ceac75176d99287961f05ccb8db39a0e'
  says: the MPC key's address
  for:
  - action
  - what
- id: mpccode
  code: '0xb2a240c6ceac75176d99287961f05ccb8db39a0e'
  is: empty
  says: the MPC address has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b66bbf23, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: zkFair bridge''s MPC key is fixed and its address must never take real code. zkFair''s bridge executes
    incoming transfers only with a proposal batch signed with ECDSA by its MPC key, 0xb2a2...9a0e. The key is set
    once and cannot be changed; if its address takes real code, every incoming transfer stops. An EIP-7702 delegation
    keeps working. Have the MPC key holders keep the key''s address free of real code; replacing the key needs a
    new bridge INFORMATIONAL PQ-17 (confirmed), moved from the old INFORMATIONAL entry. Refuter agreed.'
related: []
---

## What happens

zkFair's bridge executes incoming transfers only with a proposal batch signed with ECDSA by its MPC key, 0xb2a2...9a0e. The key is set once and cannot be changed; if its address takes real code, every incoming transfer stops. An EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xb66bbf236ce102a1de692f2a034b9db245986671#code) requires the ECDSA-recovered signer to equal _MPCAddress; endKeygen refuses to change a set key.

## Reviewer notes

### Mechanism

executeProposals (Bridge.sol lines 320-344) requires verify (lines 410-429), which recovers the EIP-712 signature over the batch with ECDSA and requires _MPCAddress. endKeygen (lines 364-370) sets _MPCAddress only while it is zero and reverts once set; refreshKey only emits an event. The bridge is not a proxy.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify uses ECDSA recover only (line 427).
- Ruled out: a replacement path: endKeygen reverts with MPCAddressIsNotUpdatable once the key is set (line 366).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
