---
id: contract-ef04aced-rotate-signer-before-migrating
format: 2
title: Dormant input verifier would refuse a signer key that takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the owner sets a verifier key whose account takes real code; the owner can
  replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef04aced00632983563d802ab12143a6e0f30dab'
  code: bytecode
  code_url: https://etherscan.io/address/0xef04aced00632983563d802ab12143a6e0f30dab#code
  proxy_of: '0x3428ca0c49393a34fabbdf61088b68acff55b14e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x6578d0e3a6d902896415c51cf4188ffbebe753db'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before reopening verification, set a verifier key whose account has no real code; replace it with setVerifierSigner
  before that changes.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xef04aced00632983563d802ab12143a6e0f30dab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000003428ca0c49393a34fabbdf61088b68acff55b14e'
  says: the proxy's EIP-1967 slot names implementation 0x3428ca0c
  for:
  - evidence-1
  - what
- id: verify-sel
  selector: '0x3428ca0c49393a34fabbdf61088b68acff55b14e'
  fn: verifyInput((uint256,uint8,uint8,bytes),address)
  says: the implementation has verifyInput for encrypted inputs
  for:
  - what
- id: guard
  bytecode: '0x3428ca0c49393a34fabbdf61088b68acff55b14e'
  has: 6002546001600160a01b039081169485908161191957
  says: verifyInput loads the verifier key from slot 2 and branches to the signature check at 0x1919
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x3428ca0c49393a34fabbdf61088b68acff55b14e'
  has: 82805260015afa
  says: the code calls precompile 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: setter
  bytecode: '0x3428ca0c49393a34fabbdf61088b68acff55b14e'
  has: 6001600160a01b031960025416176002555f80f3
  says: setVerifierSigner writes the new key into the low 160 bits of slot 2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: acl-zero
  call: '0xef04aced00632983563d802ab12143a6e0f30dab'
  fn: acl()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no access-list contract is set at the block
  for:
  - action
  - evidence-2
  - what
- id: verify-reverts
  call: '0xef04aced00632983563d802ab12143a6e0f30dab'
  data: '0x27f9c7620000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000000'
  reverts: true
  says: verifyInput reverts at the block
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xef04aced00632983563d802ab12143a6e0f30dab'
  fn: owner()(address)
  is: '0x6578d0e3a6d902896415c51cf4188ffbebe753db'
  says: the proxy's owner is 0x6578d0e3
  for:
  - evidence-3
  - what
- id: owner-code
  code: '0x6578d0e3a6d902896415c51cf4188ffbebe753db'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x6578d0e3a6d902896415c51cf4188ffbebe753db'
  min: 1
  says: the owner has sent transactions
  for:
  - evidence-3
- id: set-signer-owner
  call: '0xef04aced00632983563d802ab12143a6e0f30dab'
  data: '0x8db39c8d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6578d0e3a6d902896415c51cf4188ffbebe753db'
  is: 0x
  says: the owner can call setVerifierSigner at the block
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: set-signer-other
  call: '0xef04aced00632983563d802ab12143a6e0f30dab'
  data: '0x8db39c8d000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x118cdaa7'
  says: any other caller of setVerifierSigner is refused (OwnableUnauthorizedAccount)
  for:
  - action
  - evidence-3
- id: set-acl-owner
  call: '0xef04aced00632983563d802ab12143a6e0f30dab'
  data: '0x92bd6c95000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x6578d0e3a6d902896415c51cf4188ffbebe753db'
  is: 0x
  says: the owner can set the access-list contract with setACLContract at the block
  for:
  - evidence-2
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
- who: r-ef04aced, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: key-state: no verifier key is set at the block (slot 2 is zero) and verifyInput skips the signature
    check when it is zero; the card should say no key is set, nothing is recovered, and the contract is dormant
    (acl also unset), or be removed as not affected until the owner sets a key; what-1, what-3, title, justification,
    action: they speak of a stored verifier key that does not exist at the block (the card was edited after this
    answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (bytecode only): dormant input verifier checks a key the owner sets
    with setVerifierSigner. Corrected after a refuter: the card is framed around the key the owner sets. LOW ->
    INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "fda5b8e4b26157dfa4d65115a1f105aa8c14453884f59cc9447b76d3806a2b9b"
related: []
---

## What happens

This proxy checks encrypted inputs in verifyInput against a verifier key its owner sets with setVerifierSigner. It is dormant: no access list is set and verifyInput reverts; the owner can set both. A key whose account has real code would be refused; an EIP-7702 delegation would still work.

## Evidence

- The [runtime code](https://etherscan.io/address/0x3428ca0c49393a34fabbdf61088b68acff55b14e#code) recovers the input's signer with all remaining gas and compares it with the verifier key the owner sets.
- The [proxy](https://etherscan.io/address/0xef04aced00632983563d802ab12143a6e0f30dab#readProxyContract) has no access list set at the block, so verifyInput reverts; its owner can set it and the verifier key.
- Only the [owner](https://etherscan.io/address/0x6578d0e3a6d902896415c51cf4188ffbebe753db), an account without code that has sent transactions, can call setVerifierSigner.

## Reviewer notes

### Mechanism

The proxy delegates to 0x3428ca0c (EIP-1967 slot), whose source is not verified; read from its disassembly. verifyInput((uint256,uint8,uint8,bytes),address) (selector 0x27f9c762) loads the verifier key from slot 2 (low 160 bits) at 0x186d and branches to the signature check at 0x1919: a security-zone check (0x2993), a hash of the handle, type, zone, sender and chain id (0x29bb), and a recovery (0x2e63) through the one call to precompile 1 in the code (PUSH1 1, GAS, STATICCALL: all remaining gas); the recovered address is compared with the key in slot 2. The input's handle then gets metadata appended and allowTransient is called on the access-list contract (slot 1). setVerifierSigner(address) (0x8db39c8d) passes the owner check at 0x2960 (OpenZeppelin Ownable, ERC-7201 slot 0x9016…9300) and rewrites the low 160 bits of slot 2; setACLContract(address) (0x92bd6c95) sets the access list. The Initializable slot holds version 1. At the block acl() and aggregator() return the zero address and verifyInput reverts. The owner is an account without code with nonce 4; an eth_call from it to setVerifierSigner and setACLContract returns without error, and from any other address setVerifierSigner reverts with OwnableUnauthorizedAccount.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a verifier key with code: the only signer check compares the recovered address with slot 2, and the code has one call to precompile 1.
- Ruled out: the address not being in use: it is a proxy initialized with its own owner (the Initializable slot holds 1), not implementation code.
- Ruled out: a fixed gas amount at the recovery: the call to precompile 1 passes GAS, so there is no gas card here.
- Ruled out: a second signature path (handleDecryptResult, the permission view 0xae79f04a): the code has one call to precompile 1, reached from verifyInput's signer check (0x1919 to 0x2e63).

### Questions

- The implementation's source is not verified; the signer check was read from its bytecode only, so the card stays a candidate until a second check (a review or a simulation with a stored key).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
