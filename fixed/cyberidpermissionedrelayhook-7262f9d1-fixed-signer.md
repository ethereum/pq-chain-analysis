---
id: cyberidpermissionedrelayhook-7262f9d1-fixed-signer
format: 2
title: CyberID hook registrations stop if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the hook holds no ETH.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7262f9d1d4d87d850273f5b8a61dfee2e6f509b1'
  name: CyberIDPermissionedRelayHook
  code: verified
  code_url: https://etherscan.io/address/0x7262f9d1d4d87d850273f5b8a61dfee2e6f509b1#code
  copies: 2
  family: 6284c348a1199e1b15d6418ae200aff9
  upgradeable: 'no'
  admin: '0x7884f7f04f994da14302a16cf15e597e31eebecf'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Deploy a new relay hook with another signer before the signer 0xb6f5…a098 moves its account to real code.
evidence_level: source
checks:
- id: rec
  source: '0x7262f9d1d4d87d850273f5b8a61dfee2e6f509b1'
  file: src/periphery/CyberIDPermissionedRelayHook.sol
  has: _requiresExpectedSigner(
  says: processRelay requires a signature of signer
  lines:
  - 96
  - 114
  for:
  - justification
  - what
- id: eq
  source: '0x7262f9d1d4d87d850273f5b8a61dfee2e6f509b1'
  file: src/base/EIP712.sol
  has: require(recoveredAddress == expectedSigner, "INVALID_SIGNATURE");
  says: the recovered address must equal the signer
  lines:
  - 59
  - 60
  for:
  - what
- id: imm
  source: '0x7262f9d1d4d87d850273f5b8a61dfee2e6f509b1'
  file: src/periphery/CyberIDPermissionedRelayHook.sol
  has: address public immutable signer;
  says: the signer is an immutable
  line: 27
  for:
  - action
  - justification
  - what
- id: sig
  call: '0x7262f9d1d4d87d850273f5b8a61dfee2e6f509b1'
  fn: signer()(address)
  is: '0xb6f53fcf8a8f9e2b9d7c5fcf1d6d052496e8a098'
  says: the signer
  for:
  - action
- id: sigcode
  code: '0xb6f53fcf8a8f9e2b9d7c5fcf1d6d052496e8a098'
  is: empty
  says: the signer has no code today
  for:
  - action
- id: tx
  tx: '0xb663310d2fc507ea73e2dd6f002c76de4481b3aa2421a64dc1511f604fd06296'
  says: a registration through the hook in the 90 days
  for:
  - evidence-1
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  is: '0'
  says: the contract holds no ETH
  args:
  - '0x7262f9d1d4d87d850273f5b8a61dfee2e6f509b1'
  for:
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-7262f9d1, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CyberID PermissionedRelayHook: signed registrations need an immutable signer with no setter (used
    in the 90 days); the CyberID gate''s live owner can point the configuration at a new hook, the route the action
    names: a migration notice. Re-rated MEDIUM to INFORMATIONAL, PQ-17. Refuter agreed.'
related: []
---

## What happens

processRelay charges the price and returns a CyberID registration only with a signature of signer, an immutable set at deployment. If the signer's account takes real code, these registrations stop; an EIP-7702 delegation keeps working.

## Evidence

- [A registration](https://etherscan.io/tx/0xb663310d2fc507ea73e2dd6f002c76de4481b3aa2421a64dc1511f604fd06296) in the 90 days before the block recovered the signer.

## Reviewer notes

### Mechanism

processRelay (lines 81-133) decodes cid, to, discount and a signature, and calls _requiresExpectedSigner with the immutable signer (line 27, set in the constructor at line 72). That function (EIP712.sol lines 45-61) checks the deadline, recovers with ecrecover and requires the result to equal the signer. It then charges the price and returns privilegedRegister call data. No function writes signer; the owner functions set prices, the fee and rescue tokens only.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: plain ecrecover only.
- Ruled out: a setter for the signer: it is immutable.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
