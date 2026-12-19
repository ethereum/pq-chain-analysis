---
id: contract-79760fd2-signed-shortcut-lost
format: 2
title: Staked Shiba Inu holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x79760fd298807ba2cae40cda6a054f7ae54e4642'
  code: bytecode
  code_url: https://etherscan.io/address/0x79760fd298807ba2cae40cda6a054f7ae54e4642#code
  proxy_of: '0x820401e740251a1d207a2402eebef42cf2783b08'
  copies: 2
  family: fc786b9237aea7d458bdced0d0170938
  upgradeable: 'yes'
  admin: '0x66aeea2c2899009fdc8e46a254e81449fd7eb699'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell sSHIB holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: bytecode
checks:
- id: name
  call: '0x79760fd298807ba2cae40cda6a054f7ae54e4642'
  fn: name()(string)
  is: Staked Shiba Inu
  says: the token's name is Staked Shiba Inu
  for:
  - what
- id: symbol
  call: '0x79760fd298807ba2cae40cda6a054f7ae54e4642'
  fn: symbol()(string)
  is: sSHIB
  says: the token's symbol is sSHIB
  for:
  - what
- id: asset
  call: '0x79760fd298807ba2cae40cda6a054f7ae54e4642'
  fn: asset()(address)
  is: '0x95aD61b0a150d79219dCF64E1E6Cc01f0B64C4cE'
  says: the vault's asset is the SHIB token
  for:
  - evidence-3
- id: supply
  call: '0x79760fd298807ba2cae40cda6a054f7ae54e4642'
  fn: totalSupply()(uint256)
  is: '11378020000000000000000'
  says: 11,378.02 sSHIB (18 decimals) exist at the block
  for:
  - evidence-3
- id: assets
  call: '0x79760fd298807ba2cae40cda6a054f7ae54e4642'
  fn: totalAssets()(uint256)
  is: '11378020000000000000000'
  says: the vault counts 11,378.02 SHIB of assets
  for:
  - evidence-3
- id: permit-sel
  selector: '0x820401e740251a1d207a2402eebef42cf2783b08'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - what
- id: approve-sel
  selector: '0x820401e740251a1d207a2402eebef42cf2783b08'
  fn: approve(address,uint256)
  says: the implementation has approve
  for:
  - notes
- id: no-1271
  selector: '0x820401e740251a1d207a2402eebef42cf2783b08'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x820401e740251a1d207a2402eebef42cf2783b08'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: recover
  bytecode: '0x820401e740251a1d207a2402eebef42cf2783b08'
  has: 82805260015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: permit-live
  call: '0x79760fd298807ba2cae40cda6a054f7ae54e4642'
  data: '0xd505accf000000000000000000000000242ad006c805d0563138646c587aa70baa65364a000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b4aa7ab21f9a67462bc02e0b0d13e70cb8b77353da483e96f4b93c46d4e4d4e315f248a4dff366f408645819b685e433cc3c285953815e83274d7a5fc6525efcd'
  is: 0x
  says: 'a permit signed with ECDSA by the holder 0x242a...364a succeeds at the block: the signed path is open'
  for:
  - evidence-1
  - justification
  - what
- id: permit-no-1271
  call: '0x79760fd298807ba2cae40cda6a054f7ae54e4642'
  data: '0xd505accf0000000000000000000000001111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b4a1c4a51fdb4e715d8184fe3e2bb5f78cd97ffc6f2502775d1dc97de88b3277024258d08913a4647625f50d5c6e0da687c2eb8f111903af52586b7d5a84fe8c7'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x4b800e46'
  says: 'a permit for an owner whose code answers ERC-1271 reverts with ERC2612InvalidSigner: only ECDSA counts'
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-code
  call: '0x79760fd298807ba2cae40cda6a054f7ae54e4642'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x1111111111111111111111111111111111111111'
  override:
    '0x1111111111111111111111111111111111111111':
      code: '0x631626ba7e60e01b60005260206000f3'
  is: true
  says: a holder whose account has code sets its own allowance with approve, no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-slot
  storage: '0x79760fd298807ba2cae40cda6a054f7ae54e4642'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x66aeea2c2899009fdc8e46a254e81449fd7eb699'
  says: the proxy's EIP-1967 admin is 0x66ae...d699
  for:
  - notes
- id: proxyadmin-owner
  call: '0x66aeea2c2899009fdc8e46a254e81449fd7eb699'
  fn: owner()(address)
  is: '0xE6B0BF923B6978C95b9b7Ac5603FaF7a606F0773'
  says: the ProxyAdmin's owner is 0xe6b0...0773
  for:
  - notes
- id: owner-eoa
  code: '0xe6b0bf923b6978c95b9b7ac5603faf7a606f0773'
  is: empty
  says: the ProxyAdmin's owner is an account without code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-79760fd2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-106, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Staked Shiba Inu (sSHIB) vault proxy, unverified implementation judged from calls: permit accepts
    only an ECDSA-recovered holder, no ERC-1271; a holder whose account takes real code loses permit and keeps approve.
    INFORMATIONAL PQ-19 candidate; live. Refuter agreed; no corrections.'
- who: "reader-106"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-live succeeds, permit-no-1271 reverts ERC2612InvalidSigner for an owner with ERC-1271 code, approve-code returns true for a caller with code; no other card for it"
  claims: "8cb4560d64ebbf484c764cd901d2d78fc5bd35e3b0f7d258c9de541ec47d67be"
related: []
---

## What happens

The Staked Shiba Inu vault (sSHIB) sets an allowance when a holder calls approve, or when an ECDSA signature to permit recovers the holder; permit works at the block. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x820401e740251a1d207a2402eebef42cf2783b08#code) sets the allowance only when ECDSA recovers the holder; a holder with code that answers ERC-1271 is refused.
- [approve](https://etherscan.io/address/0x79760fd298807ba2cae40cda6a054f7ae54e4642#code) sets the caller's own allowance directly, with no signature, also for a caller with code.
- [The vault](https://etherscan.io/address/0x79760fd298807ba2cae40cda6a054f7ae54e4642#readProxyContract) has 11,378.02 sSHIB in supply and counts 11,378.02 SHIB of assets.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation 0x8204...3b08 has no verified source. Its runtime holds the permit and approve selectors, one call to the ecrecover precompile that forwards all remaining gas (PUSH1 1, GAS, STATICCALL), and neither ERC-1271 selector. A permit signed with ECDSA by a fresh key for a spender succeeds at the block. The same permit for an owner given code that answers the ERC-1271 magic value for any call, signed by another key, reverts with ERC2612InvalidSigner naming the recovered address and that owner: the code never asks the owner. approve from an address with code returns true. The proxy's admin slot holds 0x66ae...d699, a ProxyAdmin whose owner 0xe6b0...0773 is an account without code; it can upgrade the implementation. totalSupply is 11,378.02 sSHIB and totalAssets 11,378.02 SHIB.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: a permit for an owner with code that returns the ERC-1271 magic value reverts, and the runtime holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: the recovery forwards all remaining gas to the precompile, no fixed gas amount.
- Ruled out: a closed signed path: a fresh holder's permit succeeds at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
