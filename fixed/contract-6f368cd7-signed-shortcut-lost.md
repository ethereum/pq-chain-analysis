---
id: contract-6f368cd7-signed-shortcut-lost
format: 2
title: WTAO holders whose accounts take real code lose gasless permit approvals
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval is lost; a holder can still call approve directly, so nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6f368cd7c0054c92a7d7530b236d9c006e718625'
  code: bytecode
  code_url: https://etherscan.io/address/0x6f368cd7c0054c92a7d7530b236d9c006e718625#code
  proxy_of: '0x9280bb4ae2d8390c4f8550def68250dd2f950fe8'
  copies: 4
  family: 20f2dba6afe05d7f3ba11c461a0e20f9
  upgradeable: 'yes'
  admin: '0x201b88408a94bfbe3aeb5504c148f9bd64771a3e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 11
impact: liveness
action: 'Holders: give allowances with approve instead of permit signatures before moving an account to real code.'
evidence_level: bytecode
checks:
- id: name
  call: '0x6f368cd7c0054c92a7d7530b236d9c006e718625'
  fn: name()(string)
  is: Subnet Bridge Wrapped TAO
  says: the proxy's token is named Subnet Bridge Wrapped TAO
  for:
  - what
  - whose
- id: supply
  call: '0x6f368cd7c0054c92a7d7530b236d9c006e718625'
  fn: totalSupply()(uint256)
  is: '24000000'
  says: 'the token has holders: 0.024 WTAO (9 decimals) is in circulation'
  for:
  - whose
- id: impl
  storage: '0x6f368cd7c0054c92a7d7530b236d9c006e718625'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000009280bb4ae2d8390c4f8550def68250dd2f950fe8'
  says: the proxy runs the code at 0x9280bb4a…0fe8
  for:
  - what
- id: permit-sel
  selector: '0x9280bb4ae2d8390c4f8550def68250dd2f950fe8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has permit
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-hash
  bytecode: '0x9280bb4ae2d8390c4f8550def68250dd2f950fe8'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code holds the EIP-2612 Permit type hash
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x9280bb4ae2d8390c4f8550def68250dd2f950fe8'
  has: 82805260015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: approve-sel
  selector: '0x9280bb4ae2d8390c4f8550def68250dd2f950fe8'
  fn: approve(address,uint256)
  says: the implementation has approve, the direct call for the same allowance
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x9280bb4ae2d8390c4f8550def68250dd2f950fe8'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the code
  for:
  - evidence-1
  - what
- id: no-1271-shifted
  bytecode: '0x9280bb4ae2d8390c4f8550def68250dd2f950fe8'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector is not in the code either
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6f368cd7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-74, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: UUPS proxy for the Subnet Bridge Wrapped TAO token, whose unverified implementation 0x9280bb4a
    (bytecode evidence, candidate) checks permit by ECDSA against the holder only, with all gas forwarded and no
    ERC-1271 selector in either form, beside a direct approve. A holder whose account takes real code loses only
    permit: a migration notice under PQ-19, INFORMATIONAL (re-rated from the study''s LOW). Supply is about 0.024
    WTAO and the proxy holds nothing. Three other addresses run this code. The refuter agreed on every part; no
    corrections.'
- who: "reader-74"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: impl permit hashes EIP-2612 and calls ecrecover; 1626ba7e, 0b135d3f, 20c13b0b absent; via proxy, wrong-sig permit reverts ERC2612InvalidSigner and approve returns true"
  claims: "f1f9bd8d2f30f3a54c09836e91ecfb0f5e92ce19633d0ffbeb650e3c398f9fe3"
related: []
---

## What happens

Subnet Bridge Wrapped TAO (WTAO) is an upgradeable token with a permit that accepts a holder's ECDSA signature as an approval. A holder whose account takes real code loses permit and has no ERC-1271 path; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- The [implementation's bytecode](https://etherscan.io/address/0x9280bb4ae2d8390c4f8550def68250dd2f950fe8#code) has permit with the EIP-2612 type hash, one ecrecover call and no ERC-1271 selector.

## Reviewer notes

### Mechanism

The proxy's EIP-1967 slot points to 0x9280bb4a…0fe8 (UUPS, upgradeToAndCall present). The unverified implementation is an OpenZeppelin-style ERC20 with ERC20Permit, AccessControlDefaultAdminRules and a freeze role (strings 'WTAO: …'). permit (0xd505accf) builds the EIP-2612 struct hash (type hash 0x6e71edae…) and calls the ecrecover precompile with all remaining gas (STATICCALL with GAS to 0x01), with OZ ECDSA errors ECDSAInvalidSignature and ECDSAInvalidSignatureLength nearby. It is the only call to address 1 in the code. No ERC-1271 selector appears, plain or shifted. approve (0x095ea7b3) sets the same allowance by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor the shifted 0x0b135d3f nor the legacy 0x20c13b0b is in the implementation's code.
- Ruled out: fixed gas: the only ecrecover call forwards GAS, not a constant, so nothing breaks with nobody migrating; the dossier lists no replays.
- Ruled out: unused address: the proxy has a supply of 0.024 WTAO and 11 transactions in the 90 days to the block (dossier lead); the implementation is reached through this proxy's slot.
- Ruled out: three other addresses run the same implementation code (dossier); they are not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
