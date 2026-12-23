---
id: contract-88dc3f75-fixed-gas-recovery
format: 2
title: FsTK authority's signed approvals fail on its fixed 3,000-gas recovery
status: candidate
severity: LOW
justification: Signed approvals stop counting, but an authorized caller can still record the same approval on chain.
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x88dc3f7554ef092ea5c750cec7dfd31d732a2794'
  code: bytecode
  code_url: https://etherscan.io/address/0x88dc3f7554ef092ea5c750cec7dfd31d732a2794#code
  copies: 2
  family: fe3c33795d17df3bd44e20ca5a7de21a
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Have an authorized caller record approvals on chain with selector 0x42053ac5 instead of relying on signed
  approvals.
evidence_level: bytecode
checks:
- id: gas-3000
  bytecode: '0x88dc3f7554ef092ea5c750cec7dfd31d732a2794'
  has: 6020816080836001610bb8fa
  says: the precompile call gets a fixed 3,000 gas
  for:
  - evidence-1
  - justification
  - what
- id: recover-addr
  bytecode: '0x88dc3f7554ef092ea5c750cec7dfd31d732a2794'
  has: 6001610bb8fa
  says: the call goes to the ecrecover precompile with 3,000 gas
  for:
  - evidence-1
  - what
- id: approved-sel
  bytecode: '0x88dc3f7554ef092ea5c750cec7dfd31d732a2794'
  has: 63c3662528
  says: isApproved selector
  for:
  - what
- id: fallback
  bytecode: '0x88dc3f7554ef092ea5c750cec7dfd31d732a2794'
  has: 60008481526002602052604090205460ff16
  says: isApproved falls back to the stored approval in mapping slot 2
  for:
  - evidence-2
  - justification
  - what
- id: store-sel
  bytecode: '0x88dc3f7554ef092ea5c750cec7dfd31d732a2794'
  has: 6342053ac5
  says: selector 0x42053ac5 is in the dispatcher
  for:
  - action
  - evidence-2
  - justification
  - what
- id: store-slot
  bytecode: '0x88dc3f7554ef092ea5c750cec7dfd31d732a2794'
  has: '6000918252600260205260409091208054'
  says: the writer keys mapping slot 2 by the hash
  for:
  - evidence-2
  - what
- id: store-auth
  bytecode: '0x88dc3f7554ef092ea5c750cec7dfd31d732a2794'
  has: 3360009081526001602052604090205460ff16
  says: the writer requires the caller to be authorized in mapping slot 1
  for:
  - action
  - evidence-2
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: a successful recovery costs more than 3,000 gas under the change
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-14
reviews:
- who: r-3f8a1c2e, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-140, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: kept: FsTK authority, unverified: isApproved(bytes32,uint256,bytes) recovers the signer through the
    only call in the runtime, a STATICCALL to the ecrecover precompile with a fixed 3,000 gas (bytes 6020816080836001610bb8fa),
    and when that check fails it returns the stored approval of the hash in mapping slot 2; selector 0x42053ac5
    takes (bytes32,bool), requires an authorized caller (mapping slot 1) and writes that slot. isAuthorized reads
    stored permissions and recovers nothing. No upgrade selector, not a proxy, 0 ETH. Signed approvals stop under
    EIP-8151, but the stored approval is another path for the same act, so LOW PQ-14 as the old rating. Draft written
    by the reader from the bytecode; the refuter agreed with no objection, and the card check accepted it.'
- who: "reader-140"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the runtime calls the ecrecover precompile with a fixed 3,000 gas (bytes 6020816080836001610bb8fa); isApproved falls back to the stored approval of the hash in mapping slot 2 (bytes 60008481526002602052604090205460ff16), which selector 0x42053ac5 writes for an authorized caller, so the same approval stays open by another path and LOW holds"
  claims: "3197f03bf99ec2d40b8a387acd5d7a591509f25a88de19962bb84c74aecc4648"
related: []
---

## What happens

This FsTK authority checks a signed approval in isApproved through ecrecover with a fixed 3,000 gas. Under EIP-8151 that recovery fails, so isApproved is false unless the hash was approved on chain. An authorized caller can record that approval with selector 0x42053ac5, so it stays open another way

## Evidence

- The [authority code](https://etherscan.io/address/0x88dc3f7554ef092ea5c750cec7dfd31d732a2794#code) calls the ecrecover precompile with STATICCALL and the gas constant 0x0bb8, which is 3,000.
- In the [authority code](https://etherscan.io/address/0x88dc3f7554ef092ea5c750cec7dfd31d732a2794#code), isApproved reads a stored approval of the hash from mapping slot 2 when the signature check returns false, and selector 0x42053ac5 writes that slot for an authorized caller.

## Reviewer notes

### Mechanism

The code is unverified. The recovery routine at 0x075b calls the precompile with STATICCALL, pushing gas 0x0bb8 (3,000) and address 0x01 (bytes 6020816080836001610bb8fa); it is the only call in the runtime. isApproved(bytes32,uint256,bytes) (selector c3662528) calls the signature check at 0x064a, which recovers the signer at 0x06bd and returns whether that signer is authorized and the timestamp is inside the window in slot 0. When the check returns false, isApproved loads mapping slot 2 keyed by the hash and returns that flag (bytes 60008560005260026020526040812054). Selector 0x42053ac5 takes (bytes32,bool), requires the caller to be authorized in mapping slot 1 (bytes 3560005260016020526040812054), and writes the bool into mapping slot 2 keyed by the hash. isAuthorized(address,address,bytes) (selector 0a85bb25) reads stored permissions and does not recover a signature; the recovery is reached only from isApproved. Once EIP-8151 is active the signed check fails for every signature, and an approval counts only if an authorized caller recorded it. The code has no upgrade selector and is not a proxy, but the stored approval is another path for the same act, so the finding is LOW.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: isAuthorized recovering a signature: its body reads stored permissions and never reaches the recovery.
- Ruled out: the recovery getting all remaining gas: the gas operand is the constant 0x0bb8.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
