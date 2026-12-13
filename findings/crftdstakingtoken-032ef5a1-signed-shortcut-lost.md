---
id: crftdstakingtoken-032ef5a1-signed-shortcut-lost
format: 2
title: Bao Token holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; the direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x032ef5a11563a8a2b62277e9315135019eff655e'
  name: CRFTDStakingToken
  code: verified
  code_url: https://etherscan.io/address/0x178dec1e0219e3e09b1e2838982612b508c373d3#code
  proxy_of: '0x178dec1e0219e3e09b1e2838982612b508c373d3'
  copies: 16
  family: 7eea69f1a3273bafa4ba85c2c08ef307
  upgradeable: 'yes'
  admin: '0x75aca769c4a4479174b0679b1d95aa4d97662a23'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: permit-body
  source: '0x178dec1e0219e3e09b1e2838982612b508c373d3'
  file: lib/UDS/src/tokens/ERC20UDS.sol
  line: 116
  has: function permit(
  says: permit is defined here and calls _usePermit
  for:
  - evidence-1
  - what
- id: recover
  source: '0x178dec1e0219e3e09b1e2838982612b508c373d3'
  file: lib/UDS/src/auth/EIP712PermitUDS.sol
  line: 65
  has: address recovered = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x178dec1e0219e3e09b1e2838982612b508c373d3'
  file: lib/UDS/src/auth/EIP712PermitUDS.sol
  line: 89
  has: if (recovered == address(0) || recovered != owner) revert InvalidSigner();
  says: the recovered address must be the holder
  for:
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0x178dec1e0219e3e09b1e2838982612b508c373d3'
  file: lib/UDS/src/tokens/ERC20UDS.sol
  lines:
  - 75
  - 76
  has: s().allowance[_msgSender()][operator] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x178dec1e0219e3e09b1e2838982612b508c373d3'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x178dec1e0219e3e09b1e2838982612b508c373d3'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: symbol
  call: '0x032ef5a11563a8a2b62277e9315135019eff655e'
  fn: symbol()(string)
  is: BAO
  says: the token at this address has the symbol BAO
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-032ef5a1, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with bare ecrecover and requires owner (EIP712PermitUDS.sol:65,89); no ERC-1271; direct approve (ERC20UDS.sol:75) remains."
  claims: "9d545195dcbb868e61d465f826a1a5d37b32b408322df940b1ad124012692218"
related: []
---

## What happens

The Bao token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x178dec1e0219e3e09b1e2838982612b508c373d3#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x178dec1e0219e3e09b1e2838982612b508c373d3#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

The proxy runs the implementation 0x178dec1e0219e3e09b1e2838982612b508c373d3 (EIP-1967 slot). permit (ERC20UDS.sol line 116) calls _usePermit, which recovers with ecrecover (EIP712PermitUDS.sol line 65) and requires the result to equal owner (line 89) before the allowance is set. approve (ERC20UDS.sol line 75) sets the caller's own allowance. No isValidSignature selector is in the implementation. Under EIP-8151 the recovery returns nothing for an account with real code; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 16 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for holders with code: neither isValidSignature selector is in the implementation and _usePermit has no such branch (lines 51-91).
- Ruled out: an unused token: totalSupply() is read at this address at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
