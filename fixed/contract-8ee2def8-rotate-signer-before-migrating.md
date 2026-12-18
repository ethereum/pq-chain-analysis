---
id: contract-8ee2def8-rotate-signer-before-migrating
format: 2
title: Escrow refuses new escrows if its signer key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code, and the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  code: bytecode
  code_url: https://etherscan.io/address/0x8ee2def81c4937683ba0848a68be25e35573ad2e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 13
  whose: users
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Call setSigner with a new key before the signer key's account moves to real code.
evidence_level: bytecode
checks:
- id: signer
  call: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  fn: signer()(address)
  is: '0xd454f98c9a0fec19d653492a7a140054ff03a250'
  says: the stored signer key at the block
  for:
  - what
- id: slot
  storage: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  slot: '0x2'
  is: '0x000000000000000000000000d454f98c9a0fec19d653492a7a140054ff03a250'
  says: storage slot 2 holds the signer
  for:
  - notes
- id: load
  bytecode: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  has: 60025f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff16611bfe56
  says: the escrow creation loads the signer from slot 2 and passes it to the signature check at 0x1bfe
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  has: 8173ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614611c81576040517f8baa579f
  says: the recovered address must equal the signer, else the call reverts with InvalidSignature
  for:
  - evidence-1
  - justification
  - what
- id: fullgas
  bytecode: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  has: 80840390855afa15
  says: the recovery is a STATICCALL that forwards all gas
  for:
  - evidence-1
- id: no1271
  bytecode: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: signer-eoa
  code: '0xd454f98c9a0fec19d653492a7a140054ff03a250'
  is: empty
  says: the signer is an account without code at the block
  for:
  - what
- id: signer-live
  nonce: '0xd454f98c9a0fec19d653492a7a140054ff03a250'
  min: 82
  says: the signer key sends transactions
  for:
  - notes
- id: setter
  selector: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  fn: setSigner(address)
  says: setSigner(address) is in the code
  for:
  - action
- id: admin
  call: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd9402def97bedd3daae1e2a51c444ce5dbc52459'
  is: true
  says: 0xd9402 holds the admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-ok
  call: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd9402def97bedd3daae1e2a51c444ce5dbc52459'
  is: 0x
  says: a setSigner call from the admin succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-denied
  call: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0xd454f98c9a0fec19d653492a7a140054ff03a250'
  reverts_with: '0xe2517d3f000000000000000000000000d454f98c9a0fec19d653492a7a140054ff03a2500000000000000000000000000000000000000000000000000000000000000000'
  says: setSigner from an account without the admin role reverts, the signer included
  for:
  - evidence-2
  - what
- id: pull
  bytecode: '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  has: 6323b872dd
  says: the contract pulls deposited tokens from payers with transferFrom
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8ee2def81c4937683ba0848a68be25e35573ad2e'
  is: 13062501
  says: the contract holds 13.06 USDT of deposits
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-8ee2def8, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-47, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified escrow contract, read from bytecode: creating an escrow (0x98b9c1dc) recovers an ECDSA
    signature with all gas and reverts unless it equals the signer kept in slot 2; no ERC-1271 path. The signer
    is a codeless account with 82 transactions, and the admin role (passed from 0xa356... to 0xd9402... at block
    26,360,256, nonce 0, presumed live; simulated setSigner succeeds) can replace it. It breaks only if the signer''s
    holder moves that account to real code, so it is a migration notice: LOW to INFORMATIONAL, same pattern. Fix:
    setSigner to a new key first. Refuter agreed; no corrections. Stays candidate: bytecode evidence only.'
- who: "reader-47"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode loads slot 2 (the signer) and reverts InvalidSignature unless the recovered address equals it (load, cmp); the admin's setSigner succeeds and the signer's reverts (set-ok, set-denied)"
  claims: "a5416fadede34522fd322a0a0f120c1b2aa5f4d2bde535cb590fc5c5473ae2bb"
related: []
---

## What happens

This escrow contract opens a new escrow only with an ECDSA signature from one stored signer key. If that key's account takes real code, new escrows are refused until the admin sets a new key; an EIP-7702 delegation keeps working.

## Evidence

- The [contract code](https://etherscan.io/address/0x8ee2def81c4937683ba0848a68be25e35573ad2e#code) compares the recovered address with the stored signer and reverts when they differ.
- Its [admin](https://etherscan.io/address/0xd9402def97bedd3daae1e2a51c444ce5dbc52459) can replace the signer with setSigner; other accounts cannot.

## Reviewer notes

### Mechanism

Selector 0x98b9c1dc (an escrow creation taking a signature) reads storage slot 2, the signer (signer() returns it), and jumps to 0x1bfe, which hashes the message, recovers it through a STATICCALL to the precompile with all gas (OpenZeppelin ECDSA shape, at 0x232a), compares the result with the signer and reverts with 0x8baa579f (InvalidSignature) when they differ. It then pulls the payer's tokens with transferFrom, or takes ETH. This is the only STATICCALL in the code and the only call to 0x1bfe, so release, cancel and resolveDispute (relayer and arbitrator roles) need no signature. setSigner (0x6c19e783) requires DEFAULT_ADMIN_ROLE (OpenZeppelin AccessControl, error 0xe2517d3f). At the block the signer 0xd454 is an EOA with no code that has sent 82 transactions and also holds RELAYER_ROLE; DEFAULT_ADMIN_ROLE is held by 0xd9402, an EOA that has sent no transaction (granted in 0x77fde1d5, the old admin 0xa356 then revoked itself in 0x0cb9ef88); it is presumed live, and a simulated setSigner from it succeeds.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the code.
- Ruled out: a fixed gas amount: the precompile call forwards all gas (GAS STATICCALL), so EIP-8151's higher price breaks nothing by itself.
- Ruled out: a closed path: no pause selector exists, the signer is set and the admin role is held; recoveries of the signer were seen up to block 24,682,230.
- Ruled out: the old admin 0xa356 can no longer rotate: hasRole for it is false and a simulated setSigner from it reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
