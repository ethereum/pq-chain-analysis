---
id: contract-1d2f1395-signed-shortcut-lost
format: 2
title: Catpound MOTO share holders lose permit once their accounts take real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit only by moving its own account to real code; approve stays open by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  code: bytecode
  code_url: https://etherscan.io/address/0x1d2f13959a308f0c2e0013770f9e19780e2b8450#code
  copies: 1
  upgradeable: 'no'
  admin: '0xcc4c23ede685a5576c6090e454ffb28dc87abd61'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Tell share holders to approve by a direct call once their accounts take real code; only a new vault could
  add ERC-1271 to permit.
evidence_level: bytecode
checks:
- id: name
  call: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  fn: name()(string)
  is: Catpound MOTO
  says: the vault's on-chain name is Catpound MOTO
  for:
  - what
- id: asset
  call: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  fn: asset()(address)
  is: '0xBd965230588EAA536dE6aA45E8ebbc01638535e0'
  says: the vault's asset is the MOTO token
  for:
  - what
- id: typehash
  bytecode: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  has: 7f6e71edae12b1b97f4d1f60370fef10105fa2faae0126114a169c64845d6126c9
  says: the code pushes the EIP-2612 permit typehash
  for:
  - evidence-1
  - what
- id: recover
  bytecode: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: compare
  bytecode: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  has: 14611254576040516325c00723
  says: the recovered address must equal the owner, else permit reverts with ERC2612InvalidSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  has: 1626ba7e
  absent: true
  says: the code never refers to the ERC-1271 isValidSignature selector
  for:
  - action
  - evidence-1
  - what
- id: approve
  call: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  fn: approve(address,uint256)(bool)
  args:
  - '0x6a4ea96A07a636beE9C2c9592f99E0f6AC0C6C6A'
  - '1'
  from: '0x6a4ea96A07a636beE9C2c9592f99E0f6AC0C6C6A'
  is: 'true'
  says: approve works by a direct call from the holder
  for:
  - action
  - justification
  - what
- id: supply
  call: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  fn: totalSupply()(uint256)
  is: '0'
  says: no vault shares exist at the block
  for:
  - what
- id: maxdeposit
  call: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x6a4ea96A07a636beE9C2c9592f99E0f6AC0C6C6A'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: deposits are open without limit
  for:
  - what
- id: paused
  call: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused
  for:
  - what
- id: impl
  storage: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: the address is not a proxy'
  for:
  - action
- id: beacon
  storage: '0x1d2f13959a308f0c2e0013770f9e19780e2b8450'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 beacon slot is empty
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1d2f1395, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: this contract is not upgradeable, so the team cannot add an ERC-1271 check to its permit;
    the action should only say: tell share holders to approve by a direct call before their accounts take real code
    (a new vault could accept ERC-1271) (the card was edited after this answer)'
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: Catpound MOTO vault share permit is ECDSA-only, direct approve open.
    The refuter''s objection (action asked an immutable contract to add ERC-1271) is resolved: action now tells
    holders to approve directly, with EIP-1967 slot checks.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative or action hold. A migration notice at INFORMATIONAL, a candidate with its questions."
  claims: "eef7391606510235d5324ae2cc09a861479ab536639a11f69bd999718b56fee4"
related: []
---

## What happens

Catpound MOTO is a vault for MOTO whose shares have a permit: a holder approves a spender with an ECDSA signature. A holder whose account takes real code loses permit; approve by a direct call and an EIP-7702 delegation keep working. No shares exist now, so permit is dormant; deposits are open.

## Evidence

- The [contract's bytecode](https://etherscan.io/address/0x1d2f13959a308f0c2e0013770f9e19780e2b8450#code) recovers the permit signer with ECDSA and reverts unless it equals the owner; it has no ERC-1271 call.

## Reviewer notes

### Mechanism

Unverified code (code hash 0xe2a277f6…183bd, as in the dossier). The dispatcher routes 0xd505accf (permit) to code that matches OpenZeppelin v5 ERC20Permit: it reverts with ERC2612ExpiredSignature (0x62791302) past the deadline, hashes the permit typehash with owner, spender, value and the nonce from mapping slot 7, builds the EIP-712 digest, recovers with ECDSA.tryRecover (a STATICCALL to precompile 0x01 with all gas, the code's only recovery), and reverts with ERC2612InvalidSigner (0x4b800e46) unless the recovered address equals the owner argument. No ERC-1271 path exists. approve(address,uint256) sets the allowance from the caller by a direct call.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the bytecode.
- Ruled out: a fixed gas amount: the only recovery forwards all gas (GAS before STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a signature another party holds and acts on later: a permit takes effect when submitted; nothing re-checks it.
- Ruled out: pause blocking the path: paused() is false at the block and maxDeposit is unlimited.
- Ruled out: copies: the dossier lists none; the family has one address.
- Ruled out: an upgrade path: both EIP-1967 slots are empty and the disassembled code has no DELEGATECALL, so permit cannot be changed in place.

### Questions

- The code is not verified; a second check (a review or a verified source) is needed before the card can be confirmed.
- When was permit last used here? The dossier's traces hold no recovery by this address; the latest call read (block 26,050,016) was claimRewards.
- Whose money is at stake: no shares exist at the block, and the vault holds 1,545,946 base units of MOTO whose owner is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
