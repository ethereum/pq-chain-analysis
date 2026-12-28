---
id: contract-82b6c9fd-signature-rechecked
format: 2
title: Bridge routers go unpaid if a user's account takes real code mid-transfer
status: confirmed
severity: HIGH
justification: A router that already paid the user is refused its claim; the owner can upgrade the bridge to fix it.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-12-18
block: 26660000
contract:
  address: '0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0'
  name: null
  project: null
  label: null
  code: decompiled
  code_url: code/e0e04b1ac0bd95e1c6e6abdccd5af0d72bb809db1bbedd839d1eb9a3a4f2b6e5.sol
  proxy_of: '0x900bb964f229edaeb6f0144d7b7a74ff13c29ed4'
  copies: 1
  family: null
  upgradeable: 'yes'
  admin: '0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb'
value:
  usd: 112
  whose: operator
  basis: held
activity:
  txs_90d: null
  last: null
impact: funds-loss
action: Upgrade the bridge so a router's claim does not need the user's key again, before users' accounts take real code.
evidence_level: bytecode
sources:
- study: ecrecover-caller-census
  who: parithosh:01a257b2-46d3, Claude
  date: 2026-12-23
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a16b-635e-72fc-9f9d-0e33f6d13ac8, DeepSeek"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The router's real claim passes one block before it was sent and fails with one digit changed; the owner can upgrade and take the ETH, the bridge is not paused, and the deposit returns to the user."
  claims: "e3452f78ae3c526e006e563c8192a4a270b9079907b6a43e461f1fbd496626d7"
- who: "skylenet:T-01a2acf2-dc05-7404-b5dc-b5f2dac32128, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at the block; the card's claims hold."
  claims: "01286c8b2e9908249035955bddc9abea7a3482715ab81a494b2ecbdd8306c019"
related: []
checks:
- id: claimed
  tx: '0xc8a68ab8a77250e111298482750249b2f9f10f666dff09878770328d8a7a9c72'
  to: '0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0'
  ok: true
  says: a router claimed a user's deposit with the user's signature
  for:
  - what
  - evidence-2
  - notes
- id: real
  call: '0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0'
  data: '0xbe320a11000000000000000000000000b5fb1e32aabe03eecac0a17c22ad6e0fc1e0250c000000000000000000000000bc6c648530d28feed721bb097bff00dc012081b600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000b5fb1e32aabe03eecac0a17c22ad6e0fc1e0250c000000000000000000000000b5fb1e32aabe03eecac0a17c22ad6e0fc1e0250c88ae0cb708d66fd7db966e32f67fa55d4ce9308fd90d52ce6a771a7d5d5091de0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000003800000000000000000000000000000000000000000000000000000000125add290000000000000000000000000000000000000000000000000429d069189e00000000000000000000000000000000000000000000000000000000000062be1ed70000000000000000000000000000000000000000000000000000000000e5abce00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004157bd89323f09a40daf644484d12ffe2beb1831fa843c6b27e3c3ec34485771eb3dc037ca3f57c5f2e9b36fc1dd62d3a5e82d09f1113e0bc179f571f2707e1a621c00000000000000000000000000000000000000000000000000000000000000'
  at: 15051742
  is: '0x000000000000000000000000b5fb1e32aabe03eecac0a17c22ad6e0fc1e0250c000000000000000000000000bc6c648530d28feed721bb097bff00dc012081b600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000b5fb1e32aabe03eecac0a17c22ad6e0fc1e0250c000000000000000000000000b5fb1e32aabe03eecac0a17c22ad6e0fc1e0250c88ae0cb708d66fd7db966e32f67fa55d4ce9308fd90d52ce6a771a7d5d5091de0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000003800000000000000000000000000000000000000000000000000000000125add290000000000000000000000000000000000000000000000000429d069189e00000000000000000000000000000000000000000000000000000000000062be1ed70000000000000000000000000000000000000000000000000000000000e5abce'
  from: '0xbc6c648530d28feed721bb097bff00dc012081b6'
  says: the router's real claim passes in the block before it was sent
  for:
  - what
  - notes
  - evidence-1
- id: changed
  call: '0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0'
  data: '0xbe320a11000000000000000000000000b5fb1e32aabe03eecac0a17c22ad6e0fc1e0250c000000000000000000000000bc6c648530d28feed721bb097bff00dc012081b600000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000b5fb1e32aabe03eecac0a17c22ad6e0fc1e0250c000000000000000000000000b5fb1e32aabe03eecac0a17c22ad6e0fc1e0250c88ae0cb708d66fd7db966e32f67fa55d4ce9308fd90d52ce6a771a7d5d5091de0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000003800000000000000000000000000000000000000000000000000000000125add290000000000000000000000000000000000000000000000000429d069189e00000000000000000000000000000000000000000000000000000000000062be1ed70000000000000000000000000000000000000000000000000000000000e5abce00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004157bd89323f09a40daf641484d12ffe2beb1831fa843c6b27e3c3ec34485771eb3dc037ca3f57c5f2e9b36fc1dd62d3a5e82d09f1113e0bc179f571f2707e1a621c00000000000000000000000000000000000000000000000000000000000000'
  at: 15051742
  reverts_with: '#F:022'
  from: '0xbc6c648530d28feed721bb097bff00dc012081b6'
  says: the same claim with one digit of the user's signature changed is refused
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: upgrade
  call: '0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0'
  data: '0x3659cfe6000000000000000000000000900bb964f229edaeb6f0144d7b7a74ff13c29ed4'
  is: 0x
  from: '0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb'
  says: the owner can upgrade the bridge by a direct call
  for:
  - justification
  - action
  - evidence-3
  - notes
- id: upgrade-other
  call: '0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0'
  data: '0x3659cfe6000000000000000000000000900bb964f229edaeb6f0144d7b7a74ff13c29ed4'
  reverts_with: '#OO:029'
  from: '0x1111111111111111111111111111111111111122'
  says: nobody else can
  for:
  - notes
- id: router
  call: '0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0'
  fn: approvedRouters(address)(bool)
  args:
  - '0xbc6c648530d28feed721bb097bff00dc012081b6'
  is: 'true'
  says: the router is still approved at the block
  for:
  - what
  - notes
- id: no-1271
  bytecode: '0x900bb964f229edaeb6f0144d7b7a74ff13c29ed4'
  has: 1626ba7e
  absent: true
  says: the code never asks a user for an ERC-1271 answer
  for:
  - notes
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch for its signature
  for:
  - what
  - justification
- id: take
  call: '0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0'
  data: '0xd826f88f'
  from: '0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb'
  is: 0x
  says: the owner takes the ETH and tokens out by a direct call
  for:
  - whose
  - action
  - notes
- id: take-other
  call: '0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0'
  data: '0xd826f88f'
  from: '0x1111111111111111111111111111111111111122'
  reverts_with: '#OO:029'
  says: nobody else can
  for:
  - whose
  - notes
- id: open
  call: '0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0'
  fn: paused()(bool)
  is: 'false'
  says: the bridge is not paused at the block
  for:
  - what
  - notes
---

## What happens

On this bridge a router pays the user on the other chain, and gets the user's signature in return. It then claims the user's deposit here with that signature. If the user's account takes real code in between, the claim is refused, and the deposit returns to the user after expiry. The path is open.

## Evidence

- The [bridge](https://etherscan.io/address/0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0#code) refuses a router's real claim once one digit of the user's signature is changed ("#F:022"); run one block before the claim.
- [A router](https://etherscan.io/tx/0xc8a68ab8a77250e111298482750249b2f9f10f666dff09878770328d8a7a9c72) claimed a user's deposit this way.
- The [owner](https://etherscan.io/address/0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb) can upgrade the contract by a direct call; run at the block.

## Reviewer notes

### Mechanism

The address is a UUPS proxy to 0x900bb964f229edaeb6f0144d7b7a74ff13c29ed4, a fork of Connext's NXTP TransactionManager. fulfill (0xbe320a11): on the sending chain the caller must be the router of the transfer, and the recovered signer of the fulfil message must be the user before the router's balance is credited. The receiving side runs first, on another chain, with the same signature, so the router has paid before it claims here. cancel (0xabe04673) returns the deposit to the user's fallback address after the expiry. The other case, where this chain is the receiving side, takes the user's own call or a relayer's.

Rated HIGH (R4, the owner, 2026-12-25): the router loses its claim without the update.

### Checks

- eth_getCode at block 26,660,000: 680 bytes
- EIP-1967 implementation slot at block 26,660,000: 0x900bb964f229edaeb6f0144d7b7a74ff13c29ed4
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,660,000: 0x55f28f10f0c734e5fb5e15cdb5628ea2391b90eb
- Sourcify for 0x82b6c9fddafc4562ddc50470b39ad8b24cb55bc0: verified, name ERC1967Proxy
- Sourcify and Routescan for 0x900bb964f229edaeb6f0144d7b7a74ff13c29ed4: not verified
- value at block 26,660,000: 0.07 ETH + 0 priced tokens = $112
- Verified sibling: transactionmanager-31efc4ae, MEDIUM because nobody can change it. Here the owner can upgrade, but the router loses its claim without it, so HIGH under R4.
- The owner can take the ETH and tokens out by a direct call (check take); the router is still approved and the bridge is not paused (checks router, open).
- Ruled out: an ERC-1271 path.

### History

- 2026-12-23: scaffolded by tools/new_finding.py at block 26660000.
- 2026-12-23: read for #4709: the decompiled code, every branch of the signed functions, and calls at the block. Filed as the PQ-15 of Connext's own contracts.
- 2026-12-23: answered the open question: the implementation has upgradeTo and the owner can call it (check upgrade); the owner can take the ETH and tokens out by reset (check take); the bridge is not paused (check open).
- 2026-12-25: re-rated LOW to HIGH (R4, the owner, 2026-12-25): the router loses its claim without the update.

