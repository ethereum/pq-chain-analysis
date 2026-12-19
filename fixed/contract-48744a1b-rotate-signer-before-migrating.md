---
id: contract-48744a1b-rotate-signer-before-migrating
format: 2
title: Relayer permit key must be rotated before its account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Permits verify with ECDSA against one stored key; the owner can replace that key before it takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48744a1b2fd7280ebe4fd2203dc079dfdbea8b5b'
  code: bytecode
  code_url: https://etherscan.io/address/0x48744a1b2fd7280ebe4fd2203dc079dfdbea8b5b#code
  copies: 2
  family: 6bee0af567d21880c77e8c9217c51a6b
  upgradeable: 'no'
  admin: '0x43c2a3469d64da4695920eb78d62581811b0d14a'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 32
impact: liveness
action: Replace the relayer authority key with setRelayerAuthority before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: perm
  selector: '0x48744a1b2fd7280ebe4fd2203dc079dfdbea8b5b'
  fn: verifyRelayerPermit(address,uint256,bytes)
  says: the code has the relayer permit check
  for:
  - evidence-1
  - justification
  - what
- id: setter
  selector: '0x48744a1b2fd7280ebe4fd2203dc079dfdbea8b5b'
  fn: setRelayerAuthority(address)
  says: a function replaces the stored key
  for:
  - action
  - justification
  - what
- id: typehash
  bytecode: '0x48744a1b2fd7280ebe4fd2203dc079dfdbea8b5b'
  has: 82db98339662b4bfcfed396f93e2b0a1a492f8544bf2b2865a785d80850b5c06
  says: the permit hash is built in the code
  for:
  - what
- id: nofinal
  selector: '0x48744a1b2fd7280ebe4fd2203dc079dfdbea8b5b'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature function
  for:
  - evidence-1
  - justification
  - what
- id: auth
  call: '0x48744a1b2fd7280ebe4fd2203dc079dfdbea8b5b'
  fn: relayerAuthority()(address)
  is: '0x9c7785a0BFAc6485bB924744B39679F3Be33e4DC'
  says: the stored key is this address
  for:
  - what
- id: owner
  call: '0x48744a1b2fd7280ebe4fd2203dc079dfdbea8b5b'
  fn: owner()(address)
  is: '0x43C2A3469D64dA4695920eb78D62581811B0d14a'
  says: the owner who can replace the key
  for:
  - action
  - justification
  - what
- id: keynonce
  nonce: '0x9c7785a0bfac6485bb924744b39679f3be33e4dc'
  is: 0
  says: the key's account has sent no transaction and has no code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-48744a1b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-72, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Author and refuter agree (no objection); the card checked with the node and accepted by a separate
    reviewer model (verify_card).'
- who: "reader-72"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show verifyRelayerPermit, onlyOwner-style setRelayerAuthority, no 1271 selector, stored key set (nonce 0) and owner; PQ-17 notice fits and no other card exists."
  claims: "4c370a8782abce5cc8669816973e12a2a21752b513884f03b16b9f7b71e43928"
related: []
---

## What happens

This contract verifies relayer permits against one stored key, relayerAuthority, with ECDSA only. If that key's account takes real code, its permits stop verifying; an EIP-7702 delegation keeps working. The owner can replace the key with setRelayerAuthority.

## Evidence

- [Runtime code](https://etherscan.io/address/0x48744a1b2fd7280ebe4fd2203dc079dfdbea8b5b#code) has verifyRelayerPermit and no ERC-1271 selector.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. verifyRelayerPermit(address,uint256,bytes) loads storage slot 4 (relayerAuthority), returns false when it is zero, past the deadline or when the signature is not 65 bytes, then hashes the RelayerPermit typehash and recovers through the one STATICCALL in the code (precompile 1). No ERC-1271 call exists, so a key that takes real code is never asked. setRelayerAuthority(address) is onlyOwner; the owner and the key are accounts that have sent no transaction.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the only STATICCALL in the code is the ecrecover precompile and the selector 0x1626ba7e is absent.
- Ruled out: user-signed transfer, swap and spray checks (verify*Signature) are a separate question and are not part of this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
