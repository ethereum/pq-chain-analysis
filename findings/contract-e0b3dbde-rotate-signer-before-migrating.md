---
id: contract-e0b3dbde-rotate-signer-before-migrating
format: 2
title: Mint authorizer key must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Claims stop if the authorizer key's account takes real code; the owner can install a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  code: bytecode
  code_url: https://etherscan.io/address/0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4eac96046ce708272224fd904e9bc5e0d7b3c433'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Install a new authorizer with setAuthorizer before the current authorizer's account takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  is: contract
  bytes: 8436
  says: the address runs 8,436 bytes of its own code at the block, not a proxy or delegation
  for:
  - notes
- id: recover
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the recovery precompile at address 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: authslot
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 61108a565b600b54
  says: after hashing the typed order the claim loads the stored authorizer from slot 11
  for:
  - what
- id: authcmp
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 5b6001600160a01b031614610a3d5760405162461bcd60e51b815260206004820152601560248201527424b73b30b634b21030baba3437b934bd30ba34b7b7
  says: the claim reverts with Invalid authorization unless the recovered address equals the stored authorizer
  for:
  - evidence-1
  - justification
  - what
- id: claimsel
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 806331562716146102e457
  says: selector 0x31562716 dispatches to the claim function that checks the signature
  for:
  - what
- id: cap
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 5b60018510158015610832575060378511155b8015610844575061084285610adc565b155b
  says: a claim accepts only token ids 1 to 55 that are not in the reserved list
  for:
  - what
- id: paused
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 5b600e5460ff16156107d65760405162461bcd60e51b815260206004820152600e60248201526d135a5b9d1a5b99c81c185d5cd959
  says: a claim reverts with Minting paused while the paused flag is set
  for:
  - notes
- id: setpaused
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 5b6106ba610efc565b600e805460ff1916821515908117909155
  says: setPaused checks the owner and then writes the paused flag
  for:
  - notes
- id: supply
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 5b6102c3600d548156
  says: totalSupply() returns the mint counter in slot 13
  for:
  - notes
- id: setter
  selector: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  fn: setAuthorizer(address)
  says: the code has a setAuthorizer(address) entry point
  for:
  - notes
- id: setguard
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 5b61055a610efc56
  says: setAuthorizer first runs the owner check
  for:
  - action
  - evidence-2
  - what
- id: onlyowner
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 5b6006546001600160a01b03163314
  says: the owner check compares the caller with the owner stored in slot 6
  for:
  - action
  - evidence-2
  - what
- id: setstore
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 5b600b80546001600160a01b0319166001600160a01b038316908117909155
  says: setAuthorizer writes the new key into slot 11, the slot the claim compares with
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nozero
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 6b5a65726f2061646472657373
  says: setAuthorizer reverts with Zero address for the zero address
  for:
  - action
- id: getter
  call: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  fn: authorizer()(address)
  is: '0xcf4e7b8686e2b522499fbe034cd6e92aa060e18e'
  says: authorizer() names the stored key at the block
  for:
  - what
- id: authcode
  code: '0xcf4e7b8686e2b522499fbe034cd6e92aa060e18e'
  is: empty
  says: the authorizer's account has no code at the block
  for:
  - what
- id: owner
  call: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  fn: owner()(address)
  is: '0x4eac96046ce708272224fd904e9bc5e0d7b3c433'
  says: owner() names who can call setAuthorizer and setPaused at the block
  for:
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x4eac96046ce708272224fd904e9bc5e0d7b3c433'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - what
- id: nofallback
  bytecode: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector does not appear, so a key with real code is not asked through ERC-1271
  for:
  - evidence-1
  - what
- id: minted
  call: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  fn: totalSupply()(uint256)
  is: 8
  says: eight tokens are minted at the block
  for:
  - what
- id: reserves
  call: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  fn: reservesMinted()(bool)
  is: true
  says: the eight reserved tokens are minted at the block
  for:
  - what
- id: pausedflag
  call: '0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496'
  fn: paused()(bool)
  is: false
  says: claims are not paused at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e0b3dbde, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified code, read from its bytes: the claim function mints an id only on an ECDSA signature
    from the stored authorizer, which the owner replaces with setAuthorizer; not paused, and 47 ids remain to claim
    at the block. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice; a candidate at bytecode level.
    The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim compares ECDSA with the stored authorizer (recover, authcmp); owner-only setAuthorizer (setguard, setstore); 8 minted, reserves done, not paused (minted, pausedflag)"
  claims: "aa5f3ae31d0abcdbc6196384af409316418d4630a0c7ce48ba232ecacfed4a9d"
related: []
---

## What happens

This NFT contract mints ids 1 to 55 to a caller holding an order signed by its stored authorizer key. Claims are open: only the 8 reserved tokens exist, so 47 ids remain. If the authorizer's account takes real code, claims fail; an EIP-7702 delegation keeps working. The owner can install a new key.

## Evidence

- [The contract's code](https://etherscan.io/address/0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496#code) rejects an order unless its recovered signer is the stored authorizer, and has no ERC-1271 path.
- [setAuthorizer](https://etherscan.io/address/0xe0b3dbde77ab1b5b88d0192c287d0e5381d18496#code) is owner-only and writes the key the claim compares with; the owner is an account without code.

## Reviewer notes

### Mechanism

Unverified code, read from the bytecode. Selector 0x31562716 is the claim: nonReentrant, reverts if the paused flag (slot 14, byte 0) is set, requires the caller to be the recipient, accepts token ids 1 to 55 outside eight reserved ids, checks the deadline against the block time and that the order id is neither used (slot 15) nor cancelled (slot 16). It hashes the typed order (EIP-712, recipient, token id, order id, deadline), recovers it through the precompile at address 1 with all remaining gas, and reverts with Invalid authorization unless the result equals the authorizer in slot 11. It then marks the order used, counts the mint in slot 13 and safe-mints the token. setAuthorizer (owner-only, owner in slot 6) writes slot 11 and refuses the zero address; setPaused (owner-only) writes the flag; mintReserved (owner-only, once) mints the eight reserved ids to a fixed address. At the block the authorizer and the owner are accounts without code, claims are not paused, and totalSupply is 8 with the reserves minted, so no claim has minted yet and 47 ids remain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a gas amount fixed in the code: the recovery forwards all remaining gas.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent.
- Ruled out: a closed path: claims are not paused, only the 8 reserved ids are minted, and the authorizer has no code at the block.
- Ruled out: a proxy: the address runs its own 8,436 bytes.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
