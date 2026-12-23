---
id: svsx888-bb7a981f-rotate-signer-before-migrating
format: 2
title: 'SVSx888: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Claims are off. If the owner turns them on, a signer with real code breaks it; it can be replaced first.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbb7a981f5f14b82ac3d3866304c8996d1d82be46'
  name: SVSx888
  code: verified
  code_url: https://etherscan.io/address/0xbb7a981f5f14b82ac3d3866304c8996d1d82be46#code
  copies: 1
  admin: '0x2c65908d37bf90eaa95506b42758613f6c1b9299'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 44
impact: liveness
action: Replace the signer with setSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xbb7a981f5f14b82ac3d3866304c8996d1d82be46'
  file: contracts/888.sol
  line: 34
  has: return _signerAddress == hash.recover(signature);
  says: verifyTransaction recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xbb7a981f5f14b82ac3d3866304c8996d1d82be46'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xbb7a981f5f14b82ac3d3866304c8996d1d82be46'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xbb7a981f5f14b82ac3d3866304c8996d1d82be46'
  file: contracts/888.sol
  line: 66
  has: function setSignerAddress
  says: setSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x801fd7eb0b813f0eb0e20409e23b63d3c3adb39c'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: live-condition
  source: '0xbb7a981f5f14b82ac3d3866304c8996d1d82be46'
  file: contracts/888.sol
  line: 38
  has: 'require(live, "NOT_RELEASED");'
  says: claim needs live before the signature is checked
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: live-off
  call: '0xbb7a981f5f14b82ac3d3866304c8996d1d82be46'
  fn: live()(bool)
  is: 'false'
  says: live is off at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: live-setter
  source: '0xbb7a981f5f14b82ac3d3866304c8996d1d82be46'
  file: contracts/888.sol
  lines:
  - 58
  - 59
  has: 'function toggle() external onlyOwner { live = !live;'
  says: The owner can turn claims on
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0xbb7a981f5f14b82ac3d3866304c8996d1d82be46'
  fn: owner()(address)
  is: '0x2c65908d37bf90eaa95506b42758613f6c1b9299'
  says: The owner can reopen the path and replace the signer
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x2c65908d37bf90eaa95506b42758613f6c1b9299'
  is: contract
  says: The owner is a 1-of-1 Safe
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x2c65908d37bf90eaa95506b42758613f6c1b9299'
  min: 1
  says: The owner's transaction count at the block
  for:
  - notes
- id: safe-threshold
  call: '0x2c65908d37bf90eaa95506b42758613f6c1b9299'
  fn: getThreshold()(uint256)
  is: '1'
  says: The owner Safe needs one signature
  for:
  - evidence-3
  - notes
- id: safe-owners
  call: '0x2c65908d37bf90eaa95506b42758613f6c1b9299'
  fn: getOwners()(address[])
  is:
  - '0x2772a2b7b37108fc80afb864084b7897e8f232ef'
  says: The Safe's one owner
  for:
  - evidence-3
  - notes
- id: safe-owner-code
  code: '0x2772a2b7b37108fc80afb864084b7897e8f232ef'
  is: empty
  says: The Safe's owner has no code
  for:
  - evidence-3
  - notes
- id: safe-owner-nonce
  nonce: '0x2772a2b7b37108fc80afb864084b7897e8f232ef'
  min: 1
  says: The Safe's owner has sent transactions
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim needs live (off, 888.sol:38) then signer ECDSA (34); owner 1-of-1 Safe with codeless active owner can toggle and setSignerAddress"
  claims: "b93f825d2722927ca562cca65950377df20f81783293ae0a72bfc36b915e0adc"
related: []
---

## What happens

SVSx888's signed claim is dormant: claims are off. The owner can reopen it; then the stored signer's ECDSA signature is needed and fails if that account takes real code. EIP-7702 delegations still work. setSignerAddress can replace the signer first.

## Evidence

- [claim](https://etherscan.io/address/0xbb7a981f5f14b82ac3d3866304c8996d1d82be46#code) needs live on before its ECDSA signature against the stored signer is accepted.
- [toggle](https://etherscan.io/address/0xbb7a981f5f14b82ac3d3866304c8996d1d82be46#code) reopens the path; only the owner can call it. setSignerAddress replaces the signer.
- live is off; the owner is [0x2c65…9299](https://etherscan.io/address/0x2c65908d37bf90eaa95506b42758613f6c1b9299), a 1-of-1 Safe.

## Reviewer notes

### Mechanism

verifyTransaction (contracts/888.sol, line 32) recovers a signer on line 34 and tests it on line 34 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. setSignerAddress (contracts/888.sol, line 66) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: live is off and claim (line 38) needs it before the signature is checked. The owner, a 1-of-1 Safe whose owner has no code and has sent transactions, can reopen it with toggle (line 58); the path is not closed for good.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the live flag that is off and the owner's toggle that reopens it; migration notice and rating stand.
