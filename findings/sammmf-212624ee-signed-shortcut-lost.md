---
id: sammmf-212624ee-signed-shortcut-lost
format: 2
title: Asseto AmCash permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit fails once a holder's account takes real code; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x212624ee086bf0a8393f3be84f4e21f54372f8af'
  name: SAmMMF
  project: asseto
  code: verified
  code_url: https://etherscan.io/address/0xeaa41f9d01fe04ab7489daa1b57e352531d0251f#code
  proxy_of: '0xeaa41f9d01fe04ab7489daa1b57e352531d0251f'
  copies: 5
  family: b864aa524d17d86c338150c720e0ba1c
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders that permit stops once their account takes real code, and that they can call approve directly.
evidence_level: source
checks:
- id: permit-recover
  source: '0xeaa41f9d01fe04ab7489daa1b57e352531d0251f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xeaa41f9d01fe04ab7489daa1b57e352531d0251f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 65
  - 69
  has: _approve(owner, spender, value);
  says: permit reverts unless the recovered address is the owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xeaa41f9d01fe04ab7489daa1b57e352531d0251f'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover precompile
  for:
  - what
- id: approve
  source: '0xeaa41f9d01fe04ab7489daa1b57e352531d0251f'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 143
  - 146
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0xeaa41f9d01fe04ab7489daa1b57e352531d0251f'
  file: contracts/token/sAmMMF.sol
  line: 3
  has: Copyright (c) 2025 Asseto Fintech Limited
  says: the verified source names Asseto Fintech Limited as its copyright holder
  for:
  - project
- id: name
  call: '0x212624ee086bf0a8393f3be84f4e21f54372f8af'
  fn: name()(string)
  is: AmCash
  says: the proxy is initialized and its token is named AmCash
  for:
  - what
- id: paused
  call: '0x212624ee086bf0a8393f3be84f4e21f54372f8af'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-212624ee, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-95, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AmCash (SAmMMF code) proxy: permit is ECDSA only, beside approve for the caller; the proxy is
    initialized and not paused. Re-rated from LOW to INFORMATIONAL (PQ-19), a migration notice; confirmed. The refuter
    agreed after one read; no correction by the reader.'
- who: "reader-95"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only and requires the owner (permit-recover, permit-owner, ecrecover); approve direct (approve); proxy in use as AmCash (name); team named (team)"
  claims: "34f4a2b79bb2e66513b312eec74a5be3c4fe5ca8c1f18270591b1e54464d837a"
related: []
---

## What happens

The Asseto AmCash token lets a holder approve a spender with an ECDSA-signed permit. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. That holder can still call approve directly.

## Evidence

- [permit](https://etherscan.io/address/0xeaa41f9d01fe04ab7489daa1b57e352531d0251f#code) recovers the signer with ECDSA and requires it to be the owner, then sets the allowance.
- [approve](https://etherscan.io/address/0xeaa41f9d01fe04ab7489daa1b57e352531d0251f#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy running SAmMMF (UUPS; _authorizeUpgrade is gated by UPGRADER_ROLE). permit (ERC20PermitUpgradeable, lines 47-70) builds the EIP-712 hash with the owner's nonce, calls ECDSA.recover (line 64), which calls the ecrecover precompile (ECDSA.sol line 148), reverts unless the recovered address equals owner (lines 65-67), then calls _approve (line 69). There is no ERC-1271 branch. Under EIP-8151 a holder whose account has real code recovers nothing, so its permit reverts; approve (ERC20Upgradeable lines 143-146) sets the caller's allowance directly. SAmMMF overrides neither permit nor approve; its pause and blacklist modifiers sit on transfer, transferFrom and the subscription functions, not on permit or approve. The token is not paused at the block, and a STOKEN_ADMIN can pause it.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20PermitUpgradeable lines 64-69).
- Ruled out: an unused implementation: this address is the proxy; the implementation disables its initializers in its constructor (sAmMMF.sol line 80), and name() read through the proxy shows it was initialized.
- Ruled out: a rated issue: nothing breaks with nobody migrating; ECDSA.recover forwards all gas to the precompile, and no party holds a permit that is checked later.
- Ruled out: pause or blacklist blocking the direct path: approve and permit carry no whenNotPaused or notBlacklisted modifier; only transfer, transferFrom and the fund functions do.
- Ruled out: the other four addresses running this code are not this card; each copy in use is its own row.
- Ruled out: the quantum exposure of ECDSA permits is a first-study issue and not this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
