---
id: contract-a519fae4-rotate-signer-before-migrating
format: 2
title: Account binding stops if the verifier key moves to real code first
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the verifier key moves to real code; the owner Safe can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97'
  code: bytecode
  code_url: https://etherscan.io/address/0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97#code
  proxy_of: '0x85b13ce589de1fb7798a4ac4a3f03bdaf13e41e7'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3d8a4ecaa73094abfa3fb9ce5b7f8a21a1ceec86'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifier key with setVerifier from the owner Safe before the verifier account moves to real
  code.
evidence_level: bytecode
checks:
- id: badsig
  call: '0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97'
  data: '0xb19976fb000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a0000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000000b54455354414349443132330000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041997c61aa10e2330c076d6ba7abca1e71703a8f039291db103a62e085c9b2cf0d3f7e31ec9028229acc83093fbb722fa700fd6e4ea15d584df1bf384eb0051e0d1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: Invalid signature
  says: a binding request signed by a key other than the verifier is rejected with Invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: verifier
  call: '0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97'
  fn: verifier()(address)
  is: '0xa220925e585b2de1e9f9efe2b7e41d5cea3c41cf'
  says: the stored verifier key
  for:
  - evidence-1
  - justification
  - what
- id: slot2
  storage: '0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97'
  slot: '0x2'
  is: '0x000000000000000000000000a220925e585b2de1e9f9efe2b7e41d5cea3c41cf'
  says: storage slot 2, which the binding function compares with the recovered signer, holds the verifier
  for:
  - what
- id: vcode
  code: '0xa220925e585b2de1e9f9efe2b7e41d5cea3c41cf'
  is: empty
  says: the verifier account has no code at the block
  for:
  - evidence-1
  - what
- id: domain
  call: '0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - Hold Money Finance
  - '1.0'
  - 1
  - '0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the contract's EIP-712 domain is named Hold Money Finance
  for:
  - what
- id: owner
  call: '0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97'
  fn: owner()(address)
  is: '0x05cef0c6f0702b794ce2960dce3ea63315184d33'
  says: the contract's owner is a Safe
  for:
  - action
  - evidence-2
- id: threshold
  call: '0x05cef0c6f0702b794ce2960dce3ea63315184d33'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner Safe needs two signatures
  for:
  - evidence-2
- id: setver-safe
  call: '0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x05cef0c6f0702b794ce2960dce3ea63315184d33'
  is: 0x
  says: setVerifier called by the owner Safe succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: setver-other
  call: '0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97'
  data: '0x5437988d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: setVerifier from anyone else reverts with OwnableUnauthorizedAccount
  for:
  - action
  - evidence-2
- id: no1271
  selector: '0x85b13ce589de1fb7798a4ac4a3f03bdaf13e41e7'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  absent: true
  says: the implementation code has no ERC-1271 isValidSignature selector
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a519fae4, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Added row (proxy running unverified 0x85b13ce5). PQ-17 INFORMATIONAL, a candidate (bytecode evidence):
    binding a wallet to an account ID needs an ECDSA signature from the verifier in slot 2, no ERC-1271; the 2-of-3
    owner Safe can setVerifier (passes). The refuter disassembled the code and found no binding path without a signature.
    Holds no ETH or USDC.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds against the source or the disassembled code and the checks at the block: the signed path recovers with ECDSA and compares with the stated stored key or role, no ERC-1271 path exists, and the stated party can replace the key or upgrade as the calls show; candidates keep their open questions; no other card covers this address."
  claims: "e292f49f244212b44883ce3ef4f3831507e89ee2bbd26734a2d003abae304488"
related: []
---

## What happens

This Hold Money Finance contract binds a caller's wallet to an account ID when a stored verifier key signs the request with ECDSA. If the verifier account moves to real code, its signatures stop recovering and new bindings fail; an EIP-7702 delegation keeps working.

## Evidence

- The [contract](https://etherscan.io/address/0xa519fae483c51833e6ad6f6e8cb6f1fb82c29a97#code) rejects a binding signed by another key with "Invalid signature" and stores its verifier, an account without code.
- Its [owner](https://etherscan.io/address/0x05cef0c6f0702b794ce2960dce3ea63315184d33), a 2-of-3 Safe, can call setVerifier to install a new key.

## Reviewer notes

### Mechanism

The implementation (unverified, read from bytecode) has one function, selector 0xb19976fb, that reaches the ECDSA recovery. It takes an account ID string, a signature and a deadline; it requires the ID to be unbound and the caller's wallet to be unbound, hashes an EIP-712 struct of the ID's hash, msg.sender and the deadline, recovers the signer with all gas forwarded to the precompile, and compares it with the address in storage slot 2 (verifier()), reverting with "Invalid signature". It then requires deadline + 86,400 seconds (SIGNATURE_VALIDITY_PERIOD) to be in the future and records the binding. Deposits (selector 0x81190432) need a bound ID and forward USDC to the settlement hub, so an ID that cannot be bound cannot receive deposits. setVerifier (0x5437988d) is owner-only (OwnableUnauthorizedAccount 0x118cdaa7 for others); the owner is a Safe 1.4.1 with three owners and threshold 2, and an eth_call of setVerifier from it succeeds at the block. The verifier, 0xa220925e585b2de1e9f9efe2b7e41d5cea3c41cf, has no code and nonce 28; it is also the keeper and the owner of the proxy's ProxyAdmin.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier with code: the binding function compares the recovered address with the stored verifier and calls no isValidSignature (selector 0x1626ba7e is absent from the implementation).
- Ruled out: a fixed gas amount: the STATICCALL to the recovery forwards GAS, so the higher recovery price does not break it with nobody migrating.
- Ruled out: an unused implementation: the row is the proxy itself, whose own storage holds the owner, the verifier and the EIP-712 domain naming this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
