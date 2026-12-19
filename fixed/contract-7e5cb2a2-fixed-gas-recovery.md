---
id: contract-7e5cb2a2-fixed-gas-recovery
format: 2
title: 'Provable betting game stops resolving bets at EIP-8151: fixed 3,000 gas'
status: confirmed
severity: CRITICAL
justification: 'The 3,000 gas is a constant in the bytecode: the address is no proxy and has no upgrade selector.'
category: breaks-at-activation
pattern: PQ-14
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1'
  label: unnamed Provable betting game
  code: decompiled
  code_url: code/0xcbbea62843fa1e15266f7559408db4372759cf6812135faa9f0b8dde4362bec4.sol
  copies: 1
  upgradeable: 'no'
  admin: '0x764fd851f5ee7e7a5bc02d5c4ec3fa5738aa59ef'
value:
  usd: 1708
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Withdraw the ETH balance with withdraw (selector 0xf3fef3a3) before EIP-8151 activates; the fixed gas cannot
  be changed.
evidence_level: bytecode
checks:
- id: fixed-gas
  bytecode: '0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1'
  has: 60006001610bb8f1
  says: the deployed code calls address 0x01 with a constant 0x0bb8 (3,000) gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - justification
- id: no-upgrade
  selector: '0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgrade function
  for:
  - justification
- id: oar-decompiled
  storage: '0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1'
  slot: '0x2'
  is: '0x0000000000000000000000001d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  says: slot 2 caches the mainnet Provable resolver, the same shape as the verified Oraclize games
  for:
  - what
- id: decompiled-callback
  storage: '0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1'
  slot: '0x3'
  is: '0x0000000000000000000000003dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: slot 3 caches the connector address that the decompiled callback functions compare msg.sender with
  for:
  - evidence-2
- id: withdraw-src
  bytecode: '0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1'
  has: f3fef3a3
  says: the runtime code exposes the owner-only withdraw selector 0xf3fef3a3
  for:
  - action
- id: owner
  call: '0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1'
  fn: owner()(address)
  is: '0x764fd851f5ee7e7a5bc02d5c4ec3fa5738aa59ef'
  says: the tool's admin facts name the owner as 0x764f...a59ef
  for:
  - action
  - whose
- id: ownercode
  code: '0x764fd851f5ee7e7a5bc02d5c4ec3fa5738aa59ef'
  is: empty
  says: the owner is an account with no code that can call withdraw
  for:
  - action
- id: withdraw-works
  call: '0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1'
  data: '0xf3fef3a3000000000000000000000000764fd851f5ee7e7a5bc02d5c4ec3fa5738aa59ef0000000000000000000000000000000000000000000000000d234b5c43f76000'
  from: '0x764fd851f5ee7e7a5bc02d5c4ec3fa5738aa59ef'
  is: 0x
  says: a simulated call to withdraw the full ETH balance (946683206327296000 wei) to the owner succeeds
  for:
  - action
  - whose
- id: n1a
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  at: 12000000
  is: 584553
  says: Provable's first sender had sent 584,553 transactions by block 12,000,000
  for:
  - what
- id: n1b
  nonce: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: 584553
  says: and none since
  for:
  - what
- id: n2a
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 13000000
  is: 63418
  says: the second sender was at 63,418 at block 13,000,000
  for:
  - what
- id: n2b
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  at: 14000000
  is: 63426
  says: it was at 63,426 at block 14,000,000 (January 2022)
  for:
  - what
- id: n2c
  nonce: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: 63426
  says: and has sent nothing since
  for:
  - what
- id: resolver
  call: '0x1d3b2638a7cc9f2cb3d298a3da7a90b67e5506ed'
  fn: getAddress()(address)
  is: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  says: the mainnet Provable resolver names connector 0x3dbd...fcf6
  for:
  - what
- id: unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x26588a9301b0428d95e6fc3a5024fce8bec12d51'
  is: '0x0000000000000000000000000000000000000000'
  says: Provable's historical callback sender is not a registered callback address at the block
  for:
  - what
- id: s2unreg
  call: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: cbAddress()(address)
  from: '0x000042425e06b0b1e8e20a811c91d6864608324b'
  is: '0x0000000000000000000000000000000000000000'
  says: the second known sender is not registered either
  for:
  - what
- id: connadmin
  storage: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  slot: '0x3'
  is: '0x000000000000000000000000a35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  says: the connector's admin is 0xa35f...61cb
  for:
  - what
- id: admincode
  code: '0xa35fe1bcfde297a328dd4ef0bc902fb1ca7661cb'
  is: empty
  says: the admin is an account with no code, which can still register a callback sender
  for:
  - what
- id: addcb
  selector: '0x3dbdc81a6edc94c720b0b88fb65dbd7e395fdcf6'
  fn: addCbAddress(address,bytes1)
  says: the connector has addCbAddress, the admin's way to register a callback sender
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-7e5cb2a2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
  note: 're-rated: Unverified Provable betting game: the proof''s recovery gets a fixed 3,000 gas (bytecode), no
    proxy or upgrade, so no bet resolves under EIP-8151; Provable''s known senders are silent since early 2022 and
    unregistered (dormant); the live owner withdraws the ETH directly. Re-rated MEDIUM to CRITICAL by the PQ-14
    rule. Refuter agreed.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-08
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: runtime 0x51f9: CALL(3000, 0x01) in the safer_ecrecover idiom; no DELEGATECALL or SELFDESTRUCT; node checks hold for the owner's withdraw"
  claims: "dfd82cdc456dbabb398256fa2e245608533044da9516ad5a5c5ef261cc821141"
related: []
---

## What happens

This Provable betting game resolves each bet only after checking a Ledger proof, giving the signature check a fixed 3,000 gas; under EIP-8151 every check fails and no bet resolves. Provable's two known callback senders, silent since early 2022, are not registered today; its admin can register one.

## Evidence

- [bytecode](https://etherscan.io/address/0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1) calls address 0x01 with a constant 0x0bb8 (3,000) gas, the same idiom as Provable's safer_ecrecover.
- The [decompiled callback](https://etherscan.io/address/0x7e5cb2a2b9c64872d64320bf5bcb8de8c16773a1) requires the sender to match the resolved Provable connector before paying out.

## Reviewer notes

### Mechanism

The contract is unverified; decompiled.sol shows a bet() function and two callback-shaped functions (selectors 0x27dc297e and 0x38bbfa50) that read a cached Provable connector (store_i) and require msg.sender to match it, the same shape as Oraclize's randomDS callback. Storage slots 2 and 3 hold the same mainnet resolver (0x1d3b...06ed) and connector (0x3dbd...fcf6) addresses as the verified RNG/RNGOracle contracts. The runtime bytecode contains the exact byte sequence PUSH1 0 PUSH1 1 PUSH2 0x0bb8 CALL (60006001610bb8f1), the compiled form of Provable's safer_ecrecover giving the ecrecover precompile a constant 3,000 gas, used by every proof signature in randomDS verification. Under EIP-8151 a successful recovery costs 3,200 or 6,100 gas, so the proof never verifies again and no bet resolves. The owner (unresolved_8da5cb5b, live, no code, nonce 9) can still pull the whole ETH balance out with the owner-only withdraw function (selector 0xf3fef3a3), which needs no signature; a simulated call for the full balance succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an update path for the gas: the address is not a proxy (empty EIP-1967 slot) and the runtime code has no upgradeTo selector.
- Ruled out: funds locked: the owner can take the whole ETH balance with the owner-only withdraw function (selector 0xf3fef3a3) without any signature; confirmed by a simulated call for the full balance.
- Ruled out: a direct path past the proof: both decompiled callback functions require msg.sender to equal the resolved connector address before any payout branch runs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-08: confirmed by a second check of the runtime and every check.
