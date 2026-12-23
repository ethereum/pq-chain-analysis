---
id: acrossadapter-0eec3431-entry-by-own-signature-only
format: 2
title: Across deposits stall when the ephemeral signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The Across relayer sends the message; a depositor whose ephemeral signer has real code cannot vouch.
category: migration-notice
pattern: PQ-21
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  name: AcrossAdapter
  code: verified
  code_url: https://etherscan.io/address/0x0eec3431b1a36444619d82ef64d9646dab61750b#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Tell depositors to finish bridged deposits before the ephemeral signer takes real code, or accept ERC-1271
  in handleV3AcrossMessage.
evidence_level: source
checks:
- id: user-auth
  source: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  file: contracts/asset-chain/bridge/AcrossAdapter.sol
  lines:
  - 167
  - 168
  has: if (signer != term.ephemeralAssetAddress) revert InvalidUserAuth();
  says: the recovered user signer must equal the ephemeral asset address in the message
  for:
  - action
  - evidence-1
  - justification
  - what
- id: optimex-auth
  source: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  file: contracts/asset-chain/bridge/AcrossAdapter.sol
  lines:
  - 172
  - 173
  has: if (!_isAuthorized(AUTHORIZER, signer)) revert Unauthorized();
  says: the recovered Optimex signer must hold the AUTHORIZER role
  for:
  - action
- id: deposit
  source: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  file: contracts/asset-chain/bridge/AcrossAdapter.sol
  line: 204
  has: INonpayableVault(vault).deposit(
  says: passing both checks deposits the bridged amount into the vault
  for:
  - what
- id: relayer-doc
  source: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  file: contracts/asset-chain/bridge/AcrossAdapter.sol
  line: 132
  has: '@param relayer The address of the Across relayer that submitted the transaction.'
  says: the source says the Across relayer submitted the transaction
  for:
  - evidence-2
  - justification
  - what
- id: user-recover
  source: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  file: contracts/asset-chain/bridge/extensions/AcrossAdapterSigner.sol
  lines:
  - 42
  - 44
  has: ).recover(signature);
  says: the user authorization signer is recovered with ECDSA
  for:
  - evidence-1
  - evidence-2
  - what
- id: optimex-recover
  source: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  file: contracts/asset-chain/bridge/extensions/AcrossAdapterSigner.sol
  lines:
  - 33
  - 35
  has: ).recover(signature);
  says: the Optimex authorization signer is recovered with ECDSA
  for:
  - evidence-2
- id: ecdsa
  source: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile with no gas cap
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  has: 1626ba7e
  says: the runtime code holds no ERC-1271 isValidSignature selector
  absent: true
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0eec3431b1a36444619d82ef64d9646dab61750b'
  has: 20c13b0b
  says: the runtime code holds no legacy isValidSignature selector
  absent: true
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns nothing for an account with real code and still recovers an EIP-7702 delegation
  for:
  - evidence-3
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0eec3431, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-173, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: AcrossAdapter handleV3AcrossMessage (verified source): checks the user authorization signature against
    term.ephemeralAssetAddress and the Optimex signer against AUTHORIZER, then deposits into the vault. The Across
    relayer sends the transaction, so the ephemeral signer cannot vouch and the depositor loses. PQ-21 INFORMATIONAL,
    liveness, unfixed third-party. Author and refuter agreed; no reader correction.'
- who: "reader-173"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All cited checks re-ran on the node and the source supports every claim; no other card covers this contract."
  claims: "6faff20b931521795c5df50e65590ba856719465419a49d56179b26e11864f43"
related: []
---

## What happens

AcrossAdapter's handleV3AcrossMessage checks the user signature against the ephemeral asset address, then deposits into the vault. The Across relayer sends it, so a signer whose account takes real code cannot vouch and the depositor loses the deposit. An EIP-7702 delegation still works.

## Evidence

- [handleV3AcrossMessage](https://etherscan.io/address/0x0eec3431b1a36444619d82ef64d9646dab61750b#code) requires the recovered user signer to equal the message's ephemeral asset address.
- [AcrossAdapterSigner](https://etherscan.io/address/0x0eec3431b1a36444619d82ef64d9646dab61750b#code) recovers both signatures with ECDSA; the relayer submits the call.
- The [EIP-8151 text](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns nothing for real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

handleV3AcrossMessage (AcrossAdapter.sol 138-228) decodes metadata, userAuthSig and optimexAuthSig. It checks the token and amount, recovers the user auth signer with EIP-712 ECDSA (AcrossAdapterSigner.sol 42-44; ECDSA.sol 148 ecrecover) and requires it to equal term.ephemeralAssetAddress (167-168), recovers the Optimex signer (172-173) and requires AUTHORIZER, then deposits into the vault (204). The relayer submits the transaction (source doc line 132); the ephemeral signer is not the sender and cannot vouch. No ERC-1271 selector is in the runtime code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither isValidSignature selector is in the runtime code
- Ruled out: Direct path: the deposit into the vault needs the user authorization signature
- Ruled out: Re-checked signature (PQ-15): the signature is checked in the same call that deposits
- Ruled out: Unused implementation: this is the contract in use, verified source, not a proxy
- Ruled out: Fixed gas (PQ-14): ECDSA.recover uses the ecrecover builtin with all gas

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
