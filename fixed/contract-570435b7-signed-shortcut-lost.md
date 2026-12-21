---
id: contract-570435b7-signed-shortcut-lost
format: 2
title: SuperEarn vault share holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only the signed approval breaks, and only for a holder who moves to real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x570435b7abcc8241cfdbcbf05ba960218accd190'
  project: superearn
  code: bytecode
  code_url: https://etherscan.io/address/0x570435b7abcc8241cfdbcbf05ba960218accd190#code
  proxy_of: '0xca4a5ae0a1e87c3b9685dee0be8c4b204b05ec4e'
  copies: 3
  family: 13299053ac155ce2b397822556a3b2f1
  upgradeable: 'yes'
  admin: '0xcd85408e3ba9eb859b790055ca9e1a86cd017f50'
value:
  usd: 6
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve spenders with a direct approve call, not a permit signature, once a holder's account takes real
  code.
evidence_level: bytecode
checks:
- id: name
  call: '0x570435b7abcc8241cfdbcbf05ba960218accd190'
  fn: name()(string)
  is: SuperEarn Cooldown Vault USDT
  says: the vault names itself SuperEarn Cooldown Vault USDT on chain
  for:
  - project
  - what
- id: sel-permit
  selector: '0xca4a5ae0a1e87c3b9685dee0be8c4b204b05ec4e'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has the ERC-2612 permit function
  for:
  - evidence-1
  - what
- id: typehash
  bytecode: '0xca4a5ae0a1e87c3b9685dee0be8c4b204b05ec4e'
  has: 6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the implementation holds the ERC-2612 Permit typehash
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0xca4a5ae0a1e87c3b9685dee0be8c4b204b05ec4e'
  has: 60015afa
  says: the implementation calls the ecrecover precompile (address 1) forwarding all gas
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0xca4a5ae0a1e87c3b9685dee0be8c4b204b05ec4e'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks an owner through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: permit-ok
  call: '0x570435b7abcc8241cfdbcbf05ba960218accd190'
  data: '0xd505accf000000000000000000000000cb15088068fd914764e992200b2fc3f3f30e706e000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bba2238e0ab7fbb5888008413fc1f9dd827ee042bd4731338bd161cc8e73238422c3df70982cc4d646eb879863e409c171074a15ee9d6cf652b787efa54e6031b'
  is: ''
  says: a permit signed with ECDSA by an EOA owner is accepted
  for:
  - action
  - what
- id: permit-bad
  call: '0x570435b7abcc8241cfdbcbf05ba960218accd190'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000174876e7ff000000000000000000000000000000000000000000000000000000000000001bba2238e0ab7fbb5888008413fc1f9dd827ee042bd4731338bd161cc8e73238422c3df70982cc4d646eb879863e409c171074a15ee9d6cf652b787efa54e6031b'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'the same signature for another owner is refused: the recovered signer must equal the owner'
  for:
  - what
- id: approve
  call: '0x570435b7abcc8241cfdbcbf05ba960218accd190'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0xcB15088068fd914764e992200B2fC3F3F30e706e'
  is: true
  says: a holder can set the same allowance by calling approve directly
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-570435b7, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SuperEarn Cooldown Vault USDT (unverified implementation): ERC-2612 permit checked only with
    ECDSA, no ERC-1271 path; holders can still call approve, so a holder moving to real code loses only permit:
    migration notice, INFORMATIONAL (PQ-19), down from the study''s LOW. Bytecode evidence with two read-only permit
    calls; a candidate. The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Implementation has the permit selector, Permit typehash and one ecrecover call, no ERC-1271; permit-ok/permit-bad show owner comparison and a direct approve returns true"
  claims: "4dbdef6d6fd06ad10a7b1f5d63d09d7ab657ced1beaecfbd99e1abee118ebb6d"
related: []
---

## What happens

This SuperEarn USDT vault lets a share holder approve a spender with a permit signature, which it recovers with ECDSA and compares with the owner. A holder whose account takes real code can no longer use permit, but can still call approve itself; an EIP-7702 delegation keeps working.

## Evidence

- The vault's [code](https://etherscan.io/address/0x570435b7abcc8241cfdbcbf05ba960218accd190#code) has an ERC-2612 permit that recovers the signer with ECDSA and has no ERC-1271 check.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose implementation (unverified, 19,980 bytes) is an OpenZeppelin v4 ERC-4626 vault over USDT with ERC20Permit: it holds the ERC-2612 Permit typehash, the permit selector, the revert texts 'ERC20Permit: invalid signature' and 'ECDSA: invalid signature', and one call to the ecrecover precompile forwarding all gas (PUSH1 0x01 GAS STATICCALL). A permit signed by a fresh EOA for owner 0xcB15...706e succeeds in an eth_call at the block; the same signature with another owner reverts 'ERC20Permit: invalid signature', so the recovered signer is compared with the owner argument. Under EIP-8151 ecrecover returns nothing for an owner with real code, the OpenZeppelin ECDSA library reverts, and permit fails for that holder. approve(address,uint256) is a direct path for the same allowance.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the ERC-1271 selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount: the only recovery forwards all gas (GAS before STATICCALL), so no recovery fails for everyone under EIP-8151.
- Ruled out: an unused address: name() answers 'SuperEarn Cooldown Vault USDT', paused() is false and totalSupply() equals totalAssets() at 6,323,420 units, so the vault is initialized and holds deposits.
- Ruled out: a second signed path: the only typed-data typehash recognised in the code is ERC-2612 Permit; other 32-byte constants were not identified, and the scanner counts one recovery site.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
