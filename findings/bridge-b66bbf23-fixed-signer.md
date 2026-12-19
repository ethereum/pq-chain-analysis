---
id: bridge-b66bbf23-fixed-signer
format: 2
title: This bridge's MPC key is fixed and its address must never take real code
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
unfixed: third-party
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
- id: setter
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  lines:
  - 364
  - 367
  has: if (_MPCAddress != address(0)) revert MPCAddressIsNotUpdatable();
  says: endKeygen sets the MPC key once and refuses to change it after
  for:
  - notes
- id: open-submit
  source: '0xb66bbf236ce102a1de692f2a034b9db245986671'
  file: project:/contracts/Bridge.sol
  lines:
  - 320
  - 320
  has: function executeProposals(Proposal[] memory proposals, bytes calldata signature) public whenNotPaused {
  says: executeProposals has no caller check
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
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
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeProposals has no caller check (Bridge.sol:320) and endKeygen writes _MPCAddress once (lines 364-367); nothing replaces the key, so relayed transfers stop; liveness"
  claims: "f226dfa163da871d6d086cb7eff423c2de9bf325c8a4673823800386ea2958b7"
- who: "parithosh:01a25f3a-cd7a, Zhipu GLM"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: executeProposals takes any caller (open-submit, Bridge.sol:320) and only endKeygen writes the MPC key, once, refusing changes after (Bridge.sol:364-367); no proxy or upgrade path; all node checks re-ran ok at the block."
  claims: "f226dfa163da871d6d086cb7eff423c2de9bf325c8a4673823800386ea2958b7"
related: []
---

## What happens

This bridge executes incoming transfers when its MPC key signs the batch with ECDSA; anyone sends executeProposals. A key address with real code cannot vouch there, as its code does not run in that call. The key is set once and nothing replaces it, so users' transfers stop. EIP-7702 still works.

## Evidence

- [verify](https://etherscan.io/address/0xb66bbf236ce102a1de692f2a034b9db245986671#code) requires the ECDSA-recovered signer to equal _MPCAddress; endKeygen refuses to change a set key.

## Reviewer notes

### Mechanism

executeProposals (Bridge.sol lines 320-344) requires verify (lines 410-429), which recovers the EIP-712 signature over the batch with ECDSA and requires _MPCAddress. endKeygen (lines 364-370) sets _MPCAddress only while it is zero and reverts once set; refreshKey only emits an event. The bridge is not a proxy. Amended text: executeProposals takes any caller (open-submit); the key's code never runs there to vouch, and only endKeygen (setter) writes the key, once.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: verify uses ECDSA recover only (line 427).
- Ruled out: a replacement path: endKeygen reverts with MPCAddressIsNotUpdatable once the key is set (line 366).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3675: back from fixed/: a relayer or user submits, and the signers' code cannot vouch there (unfixed: third-party).
