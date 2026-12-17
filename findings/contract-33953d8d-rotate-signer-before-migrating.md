---
id: contract-33953d8d-rotate-signer-before-migrating
format: 2
title: Sparkwave mints stop if the owner's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner moves to real code; the owner can hand the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  code: bytecode
  code_url: https://etherscan.io/address/0x33953d8d61178318ca56e870b3a40d79dc8c9ba2#code
  copies: 2
  family: 5757fc589c1f39df6dc278344a7002dd
  admin: '0x9d1e606d1cb37ccf16b17643c3394a8a4c84c3b9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: name
  call: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  fn: name()(string)
  is: Sparkwave
  says: the contract's on-chain name is Sparkwave
  for:
  - what
- id: ecrec
  bytecode: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  has: 60019060a0016020604051602081039080840390855afa
  says: a STATICCALL to address 1 (ecrecover) with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  has: 6000546001600160a01b031690565b6001600160a01b0316816001600160a01b031614610d065760405162461bcd60e51b815260206004820152600e60248201526d24a72b20a624a22fa9a4a3a722a960911b
  says: the recovered address is compared with storage slot 0 (the owner), else the call reverts with INVALID_SIGNER
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  call: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  data: '0x68c31a5c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000162000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNER
  says: the mint signed by a key that is not the owner reverts with INVALID_SIGNER at the block
  for:
  - evidence-1
  - what
- id: counter-code
  bytecode: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  has: 600f80546001019055
  says: the signed mint increments the token counter in slot 15
  for:
  - what
- id: counter
  storage: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  slot: '0xf'
  is: 0
  says: 'the token counter is 0: no token has been minted at this address'
  for:
  - what
- id: owner
  call: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  fn: owner()(address)
  is: '0x9d1e606d1cb37ccf16b17643c3394a8a4c84c3b9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  code: '0x9d1e606d1cb37ccf16b17643c3394a8a4c84c3b9'
  is: empty
  says: the owner is a plain key account with no code
  for:
  - evidence-2
  - what
- id: owner-live
  nonce: '0x9d1e606d1cb37ccf16b17643c3394a8a4c84c3b9'
  is: 10
  says: the owner key has sent transactions
  for:
  - justification
- id: sel-transfer
  selector: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  fn: transferOwnership(address)
  says: the owner can start an ownership transfer
  for:
  - action
  - evidence-2
  - justification
- id: sel-accept
  selector: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  fn: acceptOwnership()
  says: the new owner accepts the role
  for:
  - evidence-2
- id: accept
  bytecode: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  has: 60015433906001600160a01b0316811461102c57
  says: acceptOwnership requires the caller to be the pending owner in slot 1 before moving the role
  for:
  - action
  - evidence-2
  - justification
- id: no-1271
  selector: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract never asks a signer through ERC-1271
  for:
  - what
- id: proxy
  storage: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  says: a proxy names this address as its implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-33953d8d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (bytecode only): Sparkwave NFT mint needs the stored owner''s ECDSA
    signature; owner can transfer ownership. Proxy 0x39f9ce63 also runs this code; a row is added for it. LOW ->
    INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "edb401fd1fcbf119a39605024cf8507d0f25af40f52f549d9f365bbc19a27719"
related: []
---

## What happens

This Sparkwave NFT contract mints a token when a signature recovers to its owner, a plain key account. If the owner moves its account to real code, minting stops; an EIP-7702 delegation keeps working. No token has been minted here yet.

## Evidence

- [The signed mint](https://etherscan.io/address/0x33953d8d61178318ca56e870b3a40d79dc8c9ba2#code) recovers the signer with ecrecover and reverts with INVALID_SIGNER unless it is the stored owner.
- [The owner](https://etherscan.io/address/0x9d1e606d1cb37ccf16b17643c3394a8a4c84c3b9) is a plain key account; a two-step ownership transfer hands the role to a new key.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. Selector 0x68c31a5c (a struct of string, address, string, bool, and a signature) takes the reentrancy lock, hashes the struct with an EIP-712 domain, recovers the signer (STATICCALL to precompile 1 with all gas), and requires it to equal storage slot 0, the owner, else INVALID_SIGNER. It then refuses a reused digest (DUPLICATE_USE), pays the fee in slot 10 to the owner, mints token id slot 15 to the struct's address (or the caller), stores the URI and soulbound flag, and increments slot 15. _mint is reached only from this function, so every mint needs the owner's signature. Ownership is Ownable2Step: transferOwnership (owner only) sets slot 1, acceptOwnership requires the caller to be slot 1 and moves it to slot 0. The owner at the block is an EOA with nonce 10, no pending owner. Slot 15 is 0: nothing minted at this address. A random key's signature on this calldata reverts INVALID_SIGNER at the block. After the owner's account takes real code, its own transferOwnership call still works (msg.sender check), so the role can also be moved afterwards.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: ERC-1271 for an owner with code: the selector 0x1626ba7e is absent from the code, and the comparison is a plain equality with slot 0.
- Ruled out: Unused implementation: proxy 0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3 names this address in its EIP-1967 slot and runs the code with its own storage (its own row). This address was set up by its own constructor (owner, name Sparkwave, symbol in storage) and its live owner can sign mints here, so it is judged as a dormant contract, not as uninitialized code.
- Ruled out: Gas: the recovery forwards all gas (GAS before STATICCALL), so no fixed gas amount breaks under the change.
- Ruled out: A direct mint without a signature: _mint (0x1904) has one call site, inside the signed mint; the owner-only functions set fees and per-address data, not tokens.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
