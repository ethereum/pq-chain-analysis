---
id: kerosine-74ea082d-signed-shortcut-lost
format: 2
title: Kerosine permit stops for holders whose accounts take real code
status: candidate
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd'
  name: Kerosine
  code: bytecode
  code_url: https://etherscan.io/address/0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd#code
  copies: 2
  family: 157cc111f91957717615c0a83db51826
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell Kerosine holders whose accounts will take real code to call approve directly; permit signatures stop
  counting for them.
evidence_level: bytecode
checks:
- id: name
  call: '0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd'
  fn: name()(string)
  is: Kerosine
  says: the token's name on chain is Kerosine
  for:
  - name
  - what
- id: supply
  call: '0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the token has a supply at the block, so it is in use as a token, not an empty implementation
  for:
  - notes
- id: permit-sel
  selector: '0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit function
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd'
  has: 60015afa
  says: the code calls the ecrecover precompile (0x01) with STATICCALL and all remaining gas
  for:
  - evidence-1
  - what
- id: invalid-signer
  call: '0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - '0x2222222222222222222222222222222222222222'
  - '1'
  - '99999999999'
  - '27'
  - '0x1c8aff950685c2ed4bc3174f3472287b56d9517b9c948127319a09a7a36deac8'
  - '0x1c8aff950685c2ed4bc3174f3472287b56d9517b9c948127319a09a7a36deac8'
  reverts_with: INVALID_SIGNER
  says: permit rejects a signature whose recovered address is not the named owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-call
  call: '0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: 'true'
  says: a holder can approve a spender by a direct call, with no signature
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd'
  has: 1626ba7e
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-proxy
  storage: '0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-2
- id: no-upgrade
  selector: '0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-74ea082d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-19; Kerosine permit is ECDSA only (INVALID_SIGNER, live), approve direct;
    fixed supply, not upgradeable. Bytecode, candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode permit ecrecover, INVALID_SIGNER on a made-up permit (live); approve returns true; no 1271; not upgradeable"
  claims: "50bbd0b564242478c1ef2e7edcbd6ecbbc1488309cc803776d9f32f4f34a51ef"
related: []
---

## What happens

The Kerosine token lets a holder approve a spender with an ECDSA permit signature or by calling approve directly. A holder whose account moves to real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- The [code](https://etherscan.io/address/0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd#code) has permit, which recovers the signer with ecrecover and rejects a signature not from the named owner.
- The [code](https://etherscan.io/address/0x74ea082da1b64cdc805a51e0ff55a045f3bc8ccd#code) has no upgrade function and an empty EIP-1967 slot, so it cannot change.

## Reviewer notes

### Mechanism

Unverified code with the shape of a solmate ERC20: permit (selector 0xd505accf) checks the deadline (reverts PERMIT_DEADLINE_EXPIRED), builds the EIP-712 digest, calls the ecrecover precompile (address 0x01) by STATICCALL with all remaining gas, and requires the recovered address to be non-zero and equal to the owner argument (reverts INVALID_SIGNER otherwise). approve (0x095ea7b3) sets the caller's allowance with no signature. A permit call with a made-up signature reverts INVALID_SIGNER at the block, and approve from a plain address returns true. Total supply is 1,000,000,000 KEROSINE with 18 decimals; the address holds no priced value.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: neither the final (0x1626ba7e) nor the legacy (0x20c13b0b) selector appears in the code.
- Ruled out: a fixed gas amount: the precompile call passes GAS (all remaining gas), so nothing fails with nobody migrating.
- Ruled out: an implementation used only by proxies: the address has its own token state (name, supply) and its EIP-1967 slot is empty.
- Ruled out: a signature checked later by another party: permit uses the signature in the same call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
