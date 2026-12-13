---
id: defiidregistrar-c0d524f9-rotate-signer-before-migrating
format: 2
title: Short-name registrations stop if the backend key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the backend key moves to real code, and the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0d524f983e8621b59123578645735dcec4a1663'
  name: DefiIdRegistrar
  code: verified
  code_url: https://etherscan.io/address/0xc0d524f983e8621b59123578645735dcec4a1663#code
  copies: 4
  family: 4dda6dabe97069a4bbefe70c097e9785
  upgradeable: 'no'
  admin: '0x954f051f32247dc31679cd3ecba330725b118995'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 270
impact: liveness
action: Replace the backend key with setBackendKey before moving that key's account to real code.
evidence_level: source
checks:
- id: tier
  source: '0xc0d524f983e8621b59123578645735dcec4a1663'
  file: src/contracts/defi-id/DefiIdRegistrar.sol
  lines:
  - 331
  - 335
  has: _verifyRegistration(label, owner, deadline, signature);
  says: register asks for a backend signature when the label is shorter than the threshold
  for:
  - what
- id: threshold
  call: '0xc0d524f983e8621b59123578645735dcec4a1663'
  fn: signatureRequiredBelowLength()(uint256)
  is: '5'
  says: labels shorter than 5 characters need the backend signature
  for:
  - what
- id: recover
  source: '0xc0d524f983e8621b59123578645735dcec4a1663'
  file: src/contracts/defi-id/DefiIdRegistrar.sol
  line: 841
  has: address recovered = ECDSA.recoverCalldata(digest, signature);
  says: the signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xc0d524f983e8621b59123578645735dcec4a1663'
  file: src/contracts/defi-id/DefiIdRegistrar.sol
  line: 844
  has: require(recovered == backendKey, InvalidSignature());
  says: the recovered address must equal the stored backend key
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xc0d524f983e8621b59123578645735dcec4a1663'
  file: src/contracts/defi-id/DefiIdRegistrar.sol
  lines:
  - 517
  - 523
  has: backendKey = key;
  says: setBackendKey, owner only, replaces the backend key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xc0d524f983e8621b59123578645735dcec4a1663'
  fn: owner()(address)
  is: '0x954f051f32247dc31679cd3ecba330725b118995'
  says: the owner that can call setBackendKey
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x954f051f32247dc31679cd3ecba330725b118995'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a multisig that needs 2 signatures
  for:
  - evidence-2
  - what
- id: key
  call: '0xc0d524f983e8621b59123578645735dcec4a1663'
  fn: backendKey()(address)
  is: '0x10d035bb06713455fcf5172d7d5f96f4826ec5d3'
  says: the backend key at the block
  for:
  - notes
- id: keycode
  code: '0x10d035bb06713455fcf5172d7d5f96f4826ec5d3'
  is: empty
  says: the backend key has no code at the block
  for:
  - notes
- id: unpaused
  call: '0xc0d524f983e8621b59123578645735dcec4a1663'
  fn: paused()(bool)
  is: 'false'
  says: registrations are open at the block
  for:
  - notes
- id: admin
  source: '0xc0d524f983e8621b59123578645735dcec4a1663'
  file: src/contracts/defi-id/DefiIdRegistrar.sol
  lines:
  - 367
  - 370
  has: external onlyBackend nonReentrant whenNotPaused
  says: adminIssue issues a name on the backend key's direct call
  for:
  - evidence-2
- id: onlybackend
  source: '0xc0d524f983e8621b59123578645735dcec4a1663'
  file: src/contracts/defi-id/DefiIdRegistrar.sol
  line: 220
  has: require(msg.sender == backendKey, NotBackend());
  says: the backend's direct calls are checked by caller address, not by signature
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0d524f9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DefiIDRegistrar lets users register 3- and 4-byte labels only with an ECDSA signature from one stored
    backend key (codeless, never sent a tx). If that key moves to real code, signed short-label registration stops
    until the owner, a live 2-of-3 Safe, calls setBackendKey; the key can still issue names via adminIssue. Migration
    notice, INFORMATIONAL PQ-17: rotate the backend key before migrating. Refuter agreed on every part; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: register's short-label tier needs ecrecover == backendKey (lines 331-335, 841-844); setBackendKey (517-523, onlyOwner) rotates it; owner is a 2-of-3 Safe, threshold 5 at the block"
  claims: "868567df7c7f48599a3c5b198f41c69fbac91e74858eab029b8dc7fb23906f35"
related: []
---

## What happens

This registrar issues subnames; a label shorter than 5 characters needs an ECDSA signature from one stored backend key. If that key's account moves to real code, those registrations stop until the owner multisig sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyRegistration](https://etherscan.io/address/0xc0d524f983e8621b59123578645735dcec4a1663#code) recovers the signature with ECDSA and requires it to match backendKey.
- setBackendKey lets the [owner](https://etherscan.io/address/0x954f051f32247dc31679cd3ecba330725b118995), a 2-of-3 multisig, replace the key; the backend key can also issue names directly with adminIssue.

## Reviewer notes

### Mechanism

register (lines 322-345) sets signatureRequired when the label is shorter than signatureRequiredBelowLength (5 at the block; labels are 3 to 12 bytes) and then calls _verifyRegistration (lines 830-845), which hashes (label, owner, deadline) with EIP-712, recovers the signer with OpenZeppelin ECDSA.recoverCalldata (ecrecover) and requires it to equal the stored backendKey. setBackendKey (lines 517-523, onlyOwner) replaces the key. The owner is a 2-of-3 Safe; renounceOwnership is disabled. The backend key also operates adminIssue and revoke by direct call (onlyBackend, msg.sender), which keep working from an account with real code. Labels of 5 characters or more take the free tier (an exclusion proof, no signature).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for a backend key with code: _verifyRegistration has none (lines 830-845).
- Ruled out: a proxy or unused implementation: the address is not a proxy, is unpaused and has a stored owner, key and guardian at the block.
- Ruled out: an unset key: backendKey is 0x10d035bb06713455fcf5172d7d5f96f4826ec5d3, an account with no code at the block (nonce 0).
- Ruled out: a break with nobody migrating: the recovery is Solidity ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: a direct path that replaces the signed tier: adminIssue lets the backend key issue any label by direct call, but users can no longer register short labels themselves.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
