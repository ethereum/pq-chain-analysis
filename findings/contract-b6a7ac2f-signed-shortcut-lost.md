---
id: contract-b6a7ac2f-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose the signed permit
status: candidate
severity: INFORMATIONAL
justification: A holder loses only the signed permit path, and only by moving its account to real code; direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727'
  code: bytecode
  code_url: https://etherscan.io/address/0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727#code
  proxy_of: '0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d'
  copies: 287
  family: 62bfc2944d44f368094087e8cd6eddd0
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: bytecode
checks:
- id: clone
  code: '0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727'
  is: contract
  bytes: 45
  says: the address runs 45 bytes of its own runtime code
  for:
  - evidence-3
- id: clone-code
  bytecode: '0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727'
  has: 363d3d373d3d3d363d739a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d
  says: the code is an EIP-1167 minimal proxy whose target, fixed in the code, is 0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d
  for:
  - evidence-3
  - upgradeable
- id: impl-slot
  storage: '0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is zero, so no admin can point the address at other code
  for:
  - upgradeable
- id: permit-sel
  selector: '0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code that runs has the EIP-2612 permit entry
  for:
  - evidence-3
  - what
- id: approve-sel
  selector: '0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d'
  fn: approve(address,uint256)
  says: the code that runs has a direct approve entry
  for:
  - evidence-2
  - evidence-3
  - what
- id: permit-ok
  call: '0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 1894969479
  - 28
  - '0xc2d4586bc04018d2840034a2a4ca3f2476de19b3a205853b86bee40d43067d36'
  - '0x5e32a9e6b7a050e8f5c7a475ec47da5a22a1b6850c895b69447724b6ee04325e'
  from: '0x00000000000000000000000000000000000000a1'
  is: 0x
  says: a valid permit signature for its holder passes at the block, through the clone
  for:
  - evidence-1
  - what
- id: permit-bad
  call: '0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 1894969479
  - 28
  - '0xc2d4586bc04018d2840034a2a4ca3f2476de19b3a205853b86bee40d43067d36'
  - '0x5e32a9e6b7a050e8f5c7a475ec47da5a22a1b6850c895b69447724b6ee04325e'
  from: '0x00000000000000000000000000000000000000a1'
  reverts_with: '0x4b800e46'
  says: the same signature under another holder is refused with the contract's own invalid-signer error
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 5
  from: '0x7E5F4552091A69125d5DfCb7b8C2659029395Bdf'
  is: true
  says: an account approves a spender by calling directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  bytecode: '0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d'
  has: 60015afa
  says: the one ecrecover call is given all remaining gas, not a fixed amount
  for:
  - evidence-1
  - what
- id: no-1271
  bytecode: '0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - action
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: supply
  call: '0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727'
  fn: totalSupply()(uint256)
  is: '0'
  says: the token has issued no supply at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b6a7ac2f, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-1167 clone 0xb6a7ac2f: a PQ-19 migration notice, kept as a candidate. The 45-byte clone runs
    0x9a61f666 and carries a standard EIP-2612 permit: ecrecover is given all gas and the recovered address is compared
    with the holder, so a valid signature passes and the same signature under another holder reverts ERC2612InvalidSigner,
    while a direct approve call works, including from a contract. Neither ERC-1271 selector is in the code. The
    token has issued no supply at the block and nothing called it in 90 days, which the card states; it is filed
    under the owner''s "file everything we find" rule. The name field is empty because the token''s own name is
    not a valid identifier, so the address identifies it. INFORMATIONAL, PQ-19. The refuter agreed with no objection.'
- who: "reader-70"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-runs: the 45-byte clone and constant target, zero EIP-1967 slot, permit and approve selectors on the implementation, a passing permit and a refused mismatched one, a passing direct approve, all-remaining-gas ecrecover, both ERC-1271 selectors absent, and zero supply. The rating matches the migration-notice rubric: only the signed path is lost, and only by a holder moving its account to real code."
  claims: "df8459f44cc3a241c10407dea6f3197b16be0ce1a17c6864619e30d678f45a87"
related: []
---

## What happens

The token lets a holder approve a spender with an off-chain ECDSA signature (permit) or by calling approve itself. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve still works. The token has issued no supply at the block.

## Evidence

- [permit](https://etherscan.io/address/0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727#code) recovers the signer and requires it to equal the holder; a signature for another holder reverts.
- [approve](https://etherscan.io/address/0xb6a7ac2f0982a58a4cae6285a5fbb558470fd727#code) sets the caller's own allowance with no signature; a direct approve call succeeds at the block.
- The address is a 45-byte clone of [0x9a61f666](https://etherscan.io/address/0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d#code), whose code carries permit and approve.

## Reviewer notes

### Mechanism

The address runs a 45-byte EIP-1167 clone whose target, 0x9a61f6668c6a7efd2ef1d44ca1ee59d1b3a7eb8d, is a constant in the code; the implementation is unverified and its dispatcher has 34 entries. permit (0xd505accf) requires deadline >= block.timestamp, reads and increments nonces[owner] (mapping slot 0x5ab42ced...), builds the EIP-2612 struct hash with the standard Permit typehash 0x6e71edae..., hashes it with the contract's domain separator (0x68013f1c..., which matches eip712Domain) and calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL at code offset 0x21c9). It reverts ERC2612InvalidSigner unless the recovered address equals the owner argument, and on success writes allowance[owner][spender]. approve (0x095ea7b3) writes allowance[msg.sender][spender] with no signature. Neither ERC-1271 selector is present. The runtime code holds one precompile call, that ecrecover, and permit is the only entry whose body jumps to the recovery helper at 0x2182.

### Checks

- Header facts: this address alone, at block 26,438,999; 287 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for holders with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit compares only the recovered address with the owner argument.
- Ruled out: a fixed or capped gas amount on the recovery: the single ecrecover call is given all remaining gas (PUSH1 1, GAS, STATICCALL), so the higher recovery price cannot make it fail and this is not a gas finding.
- Ruled out: another signed function: the runtime code has one ecrecover call and one STATICCALL, and only permit's body jumps to the recovery helper.
- Ruled out: a signature another party already acted on and this contract re-checks: permit uses the recovered address in the same call to set the allowance, so this is a notice, not a check of a stored or forwarded signature.
- Ruled out: an upgrade path: the clone's target is a constant in its 45-byte code and the EIP-1967 implementation slot is zero; the implementation has no upgrade, owner or admin selector, and the DELEGATECALL-looking bytes in its runtime code sit in the constant area after the last executed instruction.
- Ruled out: a token in use: totalSupply() is zero at the block and no transaction called the address in the 90 days before it, so the permit path has no holder today; the code stays reachable and a role-gated mint exists, but whether anyone holds that role needs logs and is not claimed.
- Ruled out: a sender's gas limit under the change: the study's record holds no replay of a transaction of this token, so no transaction is shown to fail on its sender's limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
