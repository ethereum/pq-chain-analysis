---
id: contract-d3f11f70-rotate-signer-before-migrating
format: 2
title: Bounty claims stop if the backend verifier key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier key moves to real code; the owner can install a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd3f11f703e6f61b076a5e4aee25818ffc7fa849a'
  code: bytecode
  code_url: https://etherscan.io/address/0xd3f11f703e6f61b076a5e4aee25818ffc7fa849a#code
  proxy_of: '0x2f3d75791aaddf611b0b9a7f2370ed8a4885be04'
  copies: 1
  upgradeable: 'yes'
  admin: '0xe01a8f8d4829c5c73fc6ddb618c1ebc66dc36336'
value:
  usd: 1
  basis: held
activity: {}
impact: liveness
action: Install a new backend verifier with setBackendVerifier before moving the current verifier's account to real
  code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: '0x2f3d75791aaddf611b0b9a7f2370ed8a4885be04'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x2f3d75791aaddf611b0b9a7f2370ed8a4885be04'
  has: 5b6002549091506001600160a01b0380831691161461264d57
  says: after the recovery the code loads storage slot 2 and jumps on, past a revert, only if the recovered address
    equals it
  for:
  - evidence-1
  - justification
  - what
- id: verifier
  storage: '0xd3f11f703e6f61b076a5e4aee25818ffc7fa849a'
  slot: '0x2'
  is: '0x000000000000000000000000f6c63758bed2d77ae834ead92656f2e07a3ab8a3'
  says: slot 2 of the proxy holds the backend verifier
  for:
  - evidence-1
  - justification
  - what
- id: verifier-call
  call: '0xd3f11f703e6f61b076a5e4aee25818ffc7fa849a'
  fn: backendVerifier()(address)
  is: '0xF6c63758Bed2d77Ae834EAd92656F2E07A3ab8a3'
  says: backendVerifier() returns the address in slot 2
  for:
  - notes
- id: verifier-code
  code: '0xf6c63758bed2d77ae834ead92656f2e07a3ab8a3'
  is: empty
  says: the backend verifier is an account with no code
  for:
  - notes
- id: no1271
  selector: '0x2f3d75791aaddf611b0b9a7f2370ed8a4885be04'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 call for a signer with code
  for:
  - what
- id: owner
  call: '0xd3f11f703e6f61b076a5e4aee25818ffc7fa849a'
  fn: owner()(address)
  is: '0xE01a8f8d4829c5c73FC6DDB618C1eBc66dc36336'
  says: the proxy's owner
  for:
  - action
  - evidence-2
- id: owner-eoa
  code: '0xe01a8f8d4829c5c73fc6ddb618c1ebc66dc36336'
  is: empty
  says: the owner is an account with no code that can send a call
  for:
  - action
- id: setter-owner
  call: '0xd3f11f703e6f61b076a5e4aee25818ffc7fa849a'
  data: '0x9e9207f20000000000000000000000000000000000000000000000000000000000001234'
  from: '0xe01a8f8d4829c5c73fc6ddb618c1ebc66dc36336'
  is: 0x
  says: the owner can call setBackendVerifier with a new address
  for:
  - action
  - evidence-2
  - justification
- id: setter-other
  call: '0xd3f11f703e6f61b076a5e4aee25818ffc7fa849a'
  data: '0x9e9207f20000000000000000000000000000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000004321'
  reverts_with: '0x118cdaa70000000000000000000000000000000000000000000000000000000000004321'
  says: anyone else calling setBackendVerifier is refused as an unauthorized account
  for:
  - evidence-2
  - justification
- id: paused
  call: '0xd3f11f703e6f61b076a5e4aee25818ffc7fa849a'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-d3f11f70, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17 candidate: ECDSA recovery checked against the stored backend verifier
    (no code), owner-only setBackendVerifier; read from bytecode, so it stays a candidate with its question on the
    claim path. Refuter agreed'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: Node checks settle every claim: ecrecover+compare gate on slot-2 verifier, 0x1626ba7e absent, setBackendVerifier owner-only (setter-owner/other), owner is a live EOA, not paused; PQ-17 fits."
  claims: "48e934c50df01cdf221b26c4476152a5d699e2c5813274f6564d699ebb47fd17"
related: []
---

## What happens

This bounty contract accepts a signed claim only when the ECDSA signer equals its stored backend verifier. If that key's account moves to real code, signatures stop matching and claims revert; an EIP-7702 delegation keeps working. The contract is not paused.

## Evidence

- The [implementation's code](https://etherscan.io/address/0x2f3d75791aaddf611b0b9a7f2370ed8a4885be04#code) recovers a signer and reverts with UnauthorizedBackend unless it equals the stored verifier.
- On the [proxy](https://etherscan.io/address/0xd3f11f703e6f61b076a5e4aee25818ffc7fa849a#readProxyContract), only the owner can call setBackendVerifier.

## Reviewer notes

### Mechanism

Unverified UUPS implementation behind this EIP-1967 proxy; names come from selector matches. At 0x2601 the code calls an ECDSA recover routine (staticcall to precompile 1 with all gas, at 0x29a3) on an eth_signed_message hash, loads slot 2 (backendVerifier, 0xf6c63758..., an account with no code) and compares; a mismatch reverts with UnauthorizedBackend(recovered, verifier) (0x80b3429e). setBackendVerifier (0x9e9207f2) writes slot 2 and is owner-only: from the owner, an EOA, the call succeeds; from another address it reverts with OwnableUnauthorizedAccount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the selector 0x1626ba7e is absent from the implementation's code.
- Ruled out: a fixed gas amount: the recovery staticcall forwards GAS, so nothing breaks with nobody migrating.
- Ruled out: the implementation 0x2f3d7579 itself: removed earlier as not in use; this proxy has its own owner and verifier set.

### Questions

- Is the verifier comparison on the path of claimBounty and batchClaimBounty? The bytecode suggests it, but a simulated claim needs an existing bounty id, which only the contract's logs show.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
