---
id: vaulttoken-5ec1b9ec-rotate-signer-before-migrating
format: 2
title: Fee-approval signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures from the stored signer stop counting if its account takes real code; an admin-role account
  can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5ec1b9ec5d002df61eb84c4c00100ad2280b4887'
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
action: Replace the stored signer with setFeeSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/vault/vault/VaultToken.sol
  line: 31
  has: contract VaultToken is
  says: the contract is named VaultToken
  for:
  - name
- id: gate
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/vault/vault/VaultToken.sol
  lines:
  - 246
  - 259
  has: _sendParam.to == $.vaultComposer &&
  says: the signature is validated when the destination is the configured composer
  for:
  - what
- id: use
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/vault/vault/VaultToken.sol
  line: 326
  has: ECDSA.validateSigner(hash, _signature, $.feeSigner);
  says: the stored signer is passed to the signature check
  for:
  - justification
  - what
- id: sigfn
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/common/ECDSA.sol
  lines:
  - 7
  - 24
  has: if (signer == tryRecover(hash, v, r, s)) return;
  says: validateSigner returns only when the recovered address equals the given signer, else reverts
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/common/ECDSA.sol
  line: 36
  has: signer = ecrecover(hash, v, r, s);
  says: the address is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/vault/vault/VaultToken.sol
  lines:
  - 331
  - 333
  has: onlyRole(DEFAULT_ADMIN_ROLE)
  says: setFeeSigner is restricted to the admin role
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0x5ec1b9ec5d002df61eb84c4c00100ad2280b4887'
  slot: '0xe0913ae125bb6bd87bc7d157a02ebd350d4fb7b6de4f250370254c3648545404'
  is: '0x000000000000000000000000c68846375250b2969efbe1d82193feb97f1bc511'
  says: the stored signer slot holds 0xc68846375250b2969efbe1d82193feb97f1bc511
  for:
  - action
  - what
- id: signercode
  code: '0xc68846375250b2969efbe1d82193feb97f1bc511'
  is: empty
  says: the stored signer's account holds no code
  for:
  - justification
  - what
- id: signernonce
  nonce: '0xc68846375250b2969efbe1d82193feb97f1bc511'
  is: 0
  says: the stored signer's account has sent no transaction
  for:
  - what
- id: twin
  source: '0x0c2a7196fec36b6df6dc398fe60db46677f4b37c'
  file: contracts/vault/vault/VaultToken.sol
  lines:
  - 154
  - 177
  has: _sendInternal(
  says: the send without a signature calls the same internal function
  for:
  - what
- id: factory
  storage: '0x5ec1b9ec5d002df61eb84c4c00100ad2280b4887'
  slot: '0x8966bd06582120daaa799b40d38db4a297fbd3a3fa513ac4922e8ed389049e00'
  is: '0x000000000000000000000000867e74961ef92b08704d8932a0be12410c34574c'
  says: the factory slot holds 0x867e74961ef92b08704d8932a0be12410c34574c
  for:
  - what
- id: paused
  call: '0x867e74961ef92b08704d8932a0be12410c34574c'
  fn: paused()(bool)
  is: false
  says: the factory is not paused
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
- who: r-0x5ec1b9ec, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Signatures from the stored signer stop counting if its account takes real
    code; an admin-role account can replace it.; the refuter was agree, with no objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateSigner (ECDSA.sol 7-24) reverts unless ecrecover equals feeSigner; setFeeSigner is onlyRole(DEFAULT_ADMIN_ROLE); signer has no code and nonce 0; factory not paused."
  claims: "f87442b7981578719b5cff320acafdd185259ea2d84ed8d06158673dec3b9d02"
related: []
---

## What happens

A send to the configured composer with a fee signature is accepted only if ecrecover returns the stored signer. The stored signer's account holds no code and has sent no transaction. A send without a signature takes the same internal path. The factory reads not paused.

## Evidence

- [validateSigner](https://etherscan.io/address/0x0c2a7196fec36b6df6dc398fe60db46677f4b37c#code) compares the recovered address with the stored signer.
- [setFeeSigner](https://etherscan.io/address/0x0c2a7196fec36b6df6dc398fe60db46677f4b37c#code) replaces the stored signer for the admin role.

## Reviewer notes

### Mechanism

gate shows the signed send is taken when the destination is the configured composer; use passes the stored signer to sigfn, whose line recover shows ecrecover compared with it; setter shows the admin-role guard; signer, signercode and signernonce read the stored signer; twin shows the unsigned send; factory and paused read the pause state.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: twin: the send without a signature calls the same internal function; sigfn: validateSigner returns only on the recovered-address compare, else reverts (lines 7-24).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
