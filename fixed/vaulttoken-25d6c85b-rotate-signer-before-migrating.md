---
id: vaulttoken-25d6c85b-rotate-signer-before-migrating
format: 2
title: Fee signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Fee signatures stop counting if the signer takes real code; a default admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x25d6c85bd5ee1844cd5996566989007b6eaf7040'
  name: VaultToken
  code: verified
  code_url: https://etherscan.io/address/0x0c2a7196fec36b6df6dc398fe60db46677f4b37c#code
  proxy_of: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x367c5c23aa992c758e57959f3270dac25fd27c47'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored fee signer with setFeeSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/common/ECDSA.sol
  lines:
  - 7
  - 24
  has: if (signer == tryRecover(hash, v, r, s)) return;
  says: the whole function recovers a 65-byte signature with ECDSA, compares it with the signer and otherwise reverts
  for:
  - evidence-1
  - justification
  - what
- id: use
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/vault/vault/VaultToken.sol
  line: 326
  has: ECDSA.validateSigner(hash, _signature, $.feeSigner);
  says: the signed send validates against the stored fee signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/vault/vault/VaultToken.sol
  lines:
  - 331
  - 336
  has: function setFeeSigner(
  says: setFeeSigner replaces the stored fee signer
  for:
  - action
  - evidence-2
  - justification
- id: guard
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/vault/vault/VaultToken.sol
  line: 333
  has: ) external onlyRole(DEFAULT_ADMIN_ROLE) {
  says: setFeeSigner is restricted to the default admin role
  for:
  - action
  - evidence-2
- id: twin
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/vault/vault/VaultToken.sol
  line: 261
  has: '} else _validateFees(_sendParam, _fee);'
  says: the unsigned send path validates fees instead of a signature
  for:
  - notes
- id: signer
  storage: '0x25d6c85bd5ee1844cd5996566989007b6eaf7040'
  slot: '0xe0913ae125bb6bd87bc7d157a02ebd350d4fb7b6de4f250370254c3648545404'
  is: '0x000000000000000000000000c68846375250b2969efbe1d82193feb97f1bc511'
  says: the stored fee signer slot of this proxy
  for:
  - what
- id: scode
  code: '0xc68846375250b2969efbe1d82193feb97f1bc511'
  is: empty
  says: the stored signer's account holds no code
  for:
  - what
- id: snonce
  nonce: '0xc68846375250b2969efbe1d82193feb97f1bc511'
  is: 0
  says: the stored signer's account has sent no transaction
  for:
  - what
- id: fguard
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/factory/FactoryClient.sol
  line: 53
  has: if ($.factory.paused()) revert Errors.Paused();
  says: the send path reverts while the stored factory reports paused
  for:
  - what
- id: faddr
  storage: '0x25d6c85bd5ee1844cd5996566989007b6eaf7040'
  slot: '0x8966bd06582120daaa799b40d38db4a297fbd3a3fa513ac4922e8ed389049e00'
  is: '0x000000000000000000000000867e74961ef92b08704d8932a0be12410c34574c'
  says: the factory address this proxy stores
  for:
  - what
- id: fpaused
  call: '0x867e74961ef92b08704d8932a0be12410c34574c'
  fn: paused()(bool)
  is: false
  says: the factory reports not paused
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
- who: r-0x25d6c85b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Fee signatures stop counting if the signer takes real code; a default admin
    can replace the key first.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSigner (ECDSA.sol:7-24) is ECDSA only against $.feeSigner (VaultToken.sol:326); setFeeSigner (331-336) is onlyRole(DEFAULT_ADMIN_ROLE); signer EOA has no code, nonce 0."
  claims: "f79ddf268b4eddc14521e1c6f57ccbf8da7a8f6f59f5d5c6a3e35b345b1a8523"
related: []
---

## What happens

The signed send checks a fee signature against the stored fee signer with ECDSA. That signer's account holds no code and has sent no transaction. A signer whose account takes real code stops counting. The factory reads not paused.

## Evidence

- [validateSigner](https://etherscan.io/address/0x0c2a7196fec36b6df6dc398fe60db46677f4b37c#code) recovers the signature with ECDSA and compares it with the stored signer.
- [setFeeSigner](https://etherscan.io/address/0x0c2a7196fec36b6df6dc398fe60db46677f4b37c#code) lets a default admin replace that signer.

## Reviewer notes

### Mechanism

use shows the signature checked against the stored fee signer; ecdsa shows the whole check: a 65-byte signature recovered and compared. setter and guard show the replacement and its role guard. signer, scode and snonce show the stored signer and its account state. faddr, fguard and fpaused show the factory pause state that the send path reads.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: ecdsa covers the whole validateSigner function and has none.
- Ruled out: a direct twin: the unsigned send path (twin) takes no signature.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
