---
id: bloxgold-4dd79f92-signed-shortcut-lost
format: 2
title: Gold Blox Islamic holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4dd79f9224dec2a5b454ea53e6e9536df7897b72'
  name: BLOXGOLD
  code: verified
  code_url: https://etherscan.io/address/0xbd96ac9b35eba2f33cbbec35aa337281909e2733#code
  proxy_of: '0xbd96ac9b35eba2f33cbbec35aa337281909e2733'
  copies: 2
  family: 44d1729a409e0d4c5bb4c1e5b3bb8104
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0xbd96ac9b35eba2f33cbbec35aa337281909e2733'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, reverts unless it is the holder, then sets the holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0xbd96ac9b35eba2f33cbbec35aa337281909e2733'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 149
  - 153
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  call: '0x4dd79f9224dec2a5b454ea53e6e9536df7897b72'
  fn: name()(string)
  is: Gold Blox Islamic
  says: the proxy is initialized as the Gold Blox Islamic token
  for:
  - what
- id: supply
  call: '0x4dd79f9224dec2a5b454ea53e6e9536df7897b72'
  fn: totalSupply()(uint256)
  is: '0'
  says: no tokens have been minted at the block
  for:
  - what
- id: init
  storage: '0x4dd79f9224dec2a5b454ea53e6e9536df7897b72'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'the proxy''s OpenZeppelin initializer slot is set: it has been initialized'
  for:
  - notes
- id: not-paused
  call: '0x4dd79f9224dec2a5b454ea53e6e9536df7897b72'
  fn: paused()(bool)
  is: 'false'
  says: token transfers are not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-4dd79f92, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Gold Blox Islamic: a proxy running BLOXGOLD 0xbd96. Its permit recovers only the holder''s ECDSA
    signature, and approve stays open with no signature. Dormant: supply 0 at the block, initialized and not paused,
    so a minter could still issue. LOW -> INFORMATIONAL PQ-19, liveness. The refuter agreed. No corrections.'
- who: "reader-60"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit and approve code establish PQ-19; pinned reads confirm the initialized proxy, unpaused state and zero supply, and no duplicate is filed."
  claims: "60fd313a04a892e5932f54c125ee015ff1a083a2c0d9e799acc45f41a037676c"
related: []
---

## What happens

The Gold Blox Islamic token lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working. No tokens exist at the block.

## Evidence

- [permit](https://etherscan.io/address/0xbd96ac9b35eba2f33cbbec35aa337281909e2733#code) recovers the signer with ECDSA and requires it to be the holder.
- [approve](https://etherscan.io/address/0xbd96ac9b35eba2f33cbbec35aa337281909e2733#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to BLOXGOLD, an OpenZeppelin upgradeable ERC-20 with ERC20Permit. permit (ERC20PermitUpgradeable, lines 49-72) builds the EIP-712 hash, recovers the signer with ECDSA.recover and reverts unless it equals owner, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so its permit reverts. approve (ERC20Upgradeable, lines 149-153) gives the caller's allowance directly with no signature, so the act stays open. The proxy is initialized (initializer slot 1), transfers are not paused, and totalSupply is 0 at the block; a MINTER_ROLE holder can mint. No other recovery is in the source.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 49-72); it only fails for them, nothing else is lost.
- Ruled out: a second signed path: the only recovery in the source is permit's ECDSA.recover; reforge and furnace are ROUTER_ROLE-only calls with no signature.
- Ruled out: a fault with nobody migrating: ECDSA.recover forwards all gas to the precompile, so the higher price does not break permit.
- Ruled out: an unused implementation: this proxy is initialized (initializer slot reads 1) and answers name() as Gold Blox Islamic.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
