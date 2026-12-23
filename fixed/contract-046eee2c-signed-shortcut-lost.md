---
id: contract-046eee2c-signed-shortcut-lost
format: 2
title: RLB holders whose accounts take real code lose permit, keep approve
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a holder's account takes real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  label: 'Rollbit: RLB Token'
  code: decompiled
  code_url: code/0x90f378d36df4e029f97a65ace84e3702b0b2bf88f45daf99f06fe7a3fc60dbdd.sol
  proxy_of: '0x0d9bdd2d61a37bc074e59b2801f32deee01307e5'
  copies: 2
  family: 7591fc212c628c044f9873bc0c4eb0a3
  upgradeable: 'yes'
  admin: '0x61772739d588c2e047013a329aa208848550ee5e'
value:
  usd: 11177
  whose: users
  basis: held
activity:
  txs_90d: 20730
impact: liveness
action: Tell RLB holders whose accounts will take real code to approve spenders by a direct call instead of a signed
  permit.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000d9bdd2d61a37bc074e59b2801f32deee01307e5'
  says: the proxy runs implementation 0x0d9bdd2d...07e5
  for:
  - evidence-1
- id: rec
  bytecode: '0x0d9bdd2d61a37bc074e59b2801f32deee01307e5'
  has: 855afa15801561273a57
  says: the recovery is a STATICCALL to the precompile given all gas but 1/64
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x0d9bdd2d61a37bc074e59b2801f32deee01307e5'
  has: 8973ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff161461111a57
  says: permit goes on only if the recovered address equals the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-revert
  call: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  data: '0xd505accf000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000000000000000000000000000000000000000000001ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff000000000000000000000000000000000000000000000000000000000000001b79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f817980000000000000000000000000000000000000000000000000000000000000001'
  from: '0x3333333333333333333333333333333333333333'
  reverts_with: 'ERC20Permit: invalid signature'
  says: 'a permit whose signature recovers to another address reverts with ERC20Permit: invalid signature'
  for:
  - evidence-1
  - what
- id: approve
  call: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  fn: approve(address,uint256)(bool)
  args:
  - '0x2222222222222222222222222222222222222222'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: true
  says: any holder can approve a spender by a direct call with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x0d9bdd2d61a37bc074e59b2801f32deee01307e5'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x0d9bdd2d61a37bc074e59b2801f32deee01307e5'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - what
- id: name
  call: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  fn: name()(string)
  args: []
  is: Rollbit Coin
  says: the token's name is Rollbit Coin
  for:
  - what
- id: symbol
  call: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  fn: symbol()(string)
  args: []
  is: RLB
  says: the token's symbol is RLB
  for:
  - what
- id: supply
  call: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  fn: totalSupply()(uint256)
  args: []
  is: '1534425752000000000000000000'
  says: 1,534,425,752 RLB are in supply
  for:
  - whose
- id: self-rlb
  call: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  fn: balanceOf(address)(uint256)
  args:
  - '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  is: '275894468396349582736741'
  says: the token contract holds about 275,894 RLB of the supply itself
  for:
  - whose
- id: paused
  call: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused
  for:
  - notes
- id: admin
  storage: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x00000000000000000000000061772739d588c2e047013a329aa208848550ee5e'
  says: the proxy admin is 0x61772739...ee5e
  for:
  - notes
- id: admin-owner
  call: '0x61772739d588c2e047013a329aa208848550ee5e'
  fn: owner()(address)
  args: []
  is: '0x3bc7ff113afe1b34eedb96f01d4b4b865f5b901b'
  says: the proxy admin is owned by 0x3bc7ff11...901b
  for:
  - notes
- id: owner
  call: '0x046eee2cc3188071c02bfc1745a6b17c656e3f3d'
  fn: owner()(address)
  args: []
  is: '0x3bc7ff113afe1b34eedb96f01d4b4b865f5b901b'
  says: the token's owner is 0x3bc7ff11...901b
  for:
  - notes
- id: impl-supply
  call: '0x0d9bdd2d61a37bc074e59b2801f32deee01307e5'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: the implementation address itself has no token supply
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
- who: r-046eee2c, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Rollbit Coin (RLB) proxy of unverified 0x0d9b...07e5: permit compares an ECDSA recovery with
    the named owner (no ERC-1271) beside a direct approve; 1,534,425,752 RLB supply, not paused. LOW -> INFORMATIONAL
    PQ-19, liveness, candidate (unverified). Refuter agreed with no objection.'
related: []
---

## What happens

Rollbit Coin (RLB) accepts a permit only when an ECDSA signature recovers to the owner named in the call. A holder whose account takes real code (not an EIP-7702 delegation) loses permit but can still call approve.

## Evidence

- [Implementation runtime code](https://etherscan.io/address/0x0d9bdd2d61a37bc074e59b2801f32deee01307e5#code): permit requires the recovered address to equal the owner; approve needs no signature.

## Reviewer notes

### Mechanism

The proxy (verified TransparentUpgradeableProxy) runs unverified implementation 0x0d9bdd2d61a37bc074e59b2801f32deee01307e5, read from the bytecode with the decompiler as a lead. Its selectors and revert strings match OpenZeppelin's ERC20Permit. permit (0xd505accf) builds the EIP-712 digest, recovers with ECDSA through a STATICCALL to the precompile given all gas but 1/64, and requires the recovered address to equal the owner argument, else 'ERC20Permit: invalid signature'. approve (0x095ea7b3) sets the caller's own allowance without a signature. No ERC-1271 path. The token is not paused. The proxy admin 0x61772739d588c2e047013a329aa208848550ee5e is owned by 0x3bc7ff113afe1b34eedb96f01d4b4b865f5b901b, which is also the token's owner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An unused address: 1,534,425,752 RLB are in supply and the dossier counts 20,730 transactions to it in the 90 days to the block.
- Ruled out: An ERC-1271 route for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: A stored-key or own-funds reading: the recovered address must equal the owner named in the call, and that owner can approve directly, so this is the signed-shortcut notice.
- Ruled out: A failure with nobody migrating: the recovery gets all gas but 1/64, not a fixed amount.
- Ruled out: The replay of 0xfe318b829150cb337a95e6fa7198b0df105c9fa75fcfb9c7ab850bdff955095e is not cited: its outer call (selector 0x6d7b7040) was not read, so other steps checking the same signer are not ruled out.
- Ruled out: The implementation address itself: its totalSupply is 0, so it is used only behind this proxy.
- Ruled out: The old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: Verified source of the implementation: none in the dossier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
