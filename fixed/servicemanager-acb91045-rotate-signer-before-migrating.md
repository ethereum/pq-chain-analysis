---
id: servicemanager-acb91045-rotate-signer-before-migrating
format: 2
title: Predicate operators must rotate signing keys before moving them to real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a signing key moves to real code; its operator can then replace that key by a direct
  call.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacb91045b8bba06f9026e1a30855b6c4a1c5bac6'
  name: ServiceManager
  project: predicate
  code: verified
  code_url: https://etherscan.io/address/0x37330103411033e2a4543bd412f5f37eb5059607#code
  proxy_of: '0x37330103411033e2a4543bd412f5f37eb5059607'
  copies: 1
  upgradeable: 'yes'
  admin: '0x95199f7890887408e50e3ba704f04fbce10a66c9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask each operator to replace its signing key with rotatePredicateSigningKey before moving that key's account
  to real code.
evidence_level: source
checks:
- id: impl
  storage: '0xacb91045b8bba06f9026e1a30855b6c4a1c5bac6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000037330103411033e2a4543bd412f5f37eb5059607'
  says: the proxy runs the ServiceManager implementation 0x37330103
  for:
  - what
- id: recover
  source: '0x37330103411033e2a4543bd412f5f37eb5059607'
  file: src/ServiceManager.sol
  line: 337
  has: address recoveredSigner = ECDSA.recover(messageHash, signatures[i]);
  says: validateSignatures recovers each signature with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x37330103411033e2a4543bd412f5f37eb5059607'
  file: src/ServiceManager.sol
  lines:
  - 338
  - 340
  has: require(operators[operator].status == OperatorStatus.REGISTERED, "Signer is not a registered operator");
  says: the recovered key must equal the listed signer and belong to a registered operator
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x37330103411033e2a4543bd412f5f37eb5059607'
  file: src/ServiceManager.sol
  lines:
  - 326
  - 333
  has: for (uint256 i = 0; i < _task.quorumThresholdCount;) {
  says: the number of signatures checked is the policy's quorum threshold
  for:
  - what
- id: ecrec
  source: '0x37330103411033e2a4543bd412f5f37eb5059607'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 171
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and asks the signer nothing else
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x37330103411033e2a4543bd412f5f37eb5059607'
  file: src/ServiceManager.sol
  lines:
  - 181
  - 192
  has: signingKeyToOperator[_newSigningKey] = msg.sender;
  says: a registered operator replaces its own signing key by a direct call
  for:
  - action
  - evidence-2
  - justification
- id: regtx
  tx: '0x0c2cfb6bbc2c83b495a6a5f49f0f181a88052f5ef7fc07ac40657df496689e89'
  to: '0xacb91045b8bba06f9026e1a30855b6c4a1c5bac6'
  ok: true
  says: operator 0x6bd4b34e registered signing key 0xdac74b6f through registerOperatorToAVS
  for:
  - action
  - evidence-3
- id: key
  call: '0xacb91045b8bba06f9026e1a30855b6c4a1c5bac6'
  fn: signingKeyToOperator(address)(address)
  args:
  - '0xdac74b6f9b3609e914c924eb87adff87a30fcdf6'
  is: '0x6bd4b34e9ed84c8178e995628bf1b14caf47a529'
  says: the signing key 0xdac74b6f still maps to operator 0x6bd4b34e
  for:
  - action
  - evidence-3
- id: opreg
  call: '0xacb91045b8bba06f9026e1a30855b6c4a1c5bac6'
  fn: operators(address)(uint256,uint8)
  args:
  - '0x6bd4b34e9ed84c8178e995628bf1b14caf47a529'
  is:
  - 0
  - 1
  says: operator 0x6bd4b34e is REGISTERED
  for:
  - evidence-3
- id: keycode
  code: '0xdac74b6f9b3609e914c924eb87adff87a30fcdf6'
  is: empty
  says: the signing key 0xdac74b6f has no code
  for:
  - evidence-3
- id: team
  source: '0x37330103411033e2a4543bd412f5f37eb5059607'
  file: src/ServiceManager.sol
  line: 177
  has: Enables the rotation of Predicate Signing Key for an operator
  says: the verified source names the Predicate signing key
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-acb91045, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Predicate ServiceManager proxy task signatures come from operators'' signing keys;
    each operator can rotatePredicateSigningKey. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "3056b7f07b3d48d791230388e359c38f80f770675e343ee5b1dcb44dc6d101c7"
related: []
---

## What happens

Predicate's service manager approves a task when the policy's quorum of operator signing keys sign it, each recovered with ECDSA. A key whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [validateSignatures](https://etherscan.io/address/0x37330103411033e2a4543bd412f5f37eb5059607#code) recovers each signature with ECDSA and requires a key of a registered operator.
- [rotatePredicateSigningKey](https://etherscan.io/address/0x37330103411033e2a4543bd412f5f37eb5059607#code) lets a registered operator replace its own signing key.
- An operator [registered](https://etherscan.io/tx/0x0c2cfb6bbc2c83b495a6a5f49f0f181a88052f5ef7fc07ac40657df496689e89) a signing key that still maps to it, and that operator is registered.

## Reviewer notes

### Mechanism

The proxy runs ServiceManager through its EIP-1967 slot. validateSignatures (ServiceManager.sol, lines 314-359) requires a nonzero quorum count equal to the policy's stored threshold, an unexpired task and an unspent task id, then for each of the quorum's signatures recovers the signer with OpenZeppelin ECDSA.recover (ecrecover, ECDSA.sol line 171), requires it to equal the listed signer, maps it to an operator through signingKeyToOperator and requires that operator to be REGISTERED. Signing keys are set by the operator itself in registerOperatorToAVS (line 217) and replaced by the operator with rotatePredicateSigningKey (lines 181-192), a direct call from the operator's address that takes no signature. Under EIP-8151 a signing key whose account has real code recovers nothing, so its signatures fail until the operator rotates to a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signing keys with code: validateSignatures has none (lines 314-359), and ECDSA.recover only calls ecrecover.
- Ruled out: a breakage with nobody migrating: the recovery goes through ecrecover with all gas forwarded by the compiler, no fixed gas amount.
- Ruled out: a signature another party holds and relies on later: each task signature carries an expiry block and is checked once, then the task id is spent (lines 323-324, 357).
- Ruled out: the address not in use: operators registered here and one checked operator is REGISTERED with its key still mapped at the block; the key has no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
