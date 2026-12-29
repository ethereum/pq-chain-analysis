---
id: contract-39f9ce63-rotate-signer-before-migrating
format: 2
title: Sparkwave NFT proxy mints stop if its owner's account moves to real code
status: candidate
severity: INFORMATIONAL
justification: Works until the owner moves to real code; the owner can hand the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  code: bytecode
  code_url: https://etherscan.io/address/0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3#code
  proxy_of: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9d1e606d1cb37ccf16b17643c3394a8a4c84c3b9'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Transfer ownership to a new key with transferOwnership before moving the owner's account to real code.
evidence_level: bytecode
checks:
- id: proxy
  storage: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  says: the proxy's EIP-1967 slot names the Sparkwave implementation
  for:
  - what
- id: impl-name
  call: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  fn: name()(string)
  is: Sparkwave
  says: the implementation's on-chain name is Sparkwave
  for:
  - what
- id: proxy-name
  call: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  data: '0x06fdde03'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: 'name() through the proxy returns an empty string: its own name is unset'
  for:
  - what
- id: delegate
  bytecode: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  has: 3660008037600080366000845af4
  says: the proxy's fallback delegate-calls the implementation with the full calldata
  for:
  - evidence-1
  - what
- id: ecrec
  bytecode: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  has: 60019060a0016020604051602081039080840390855afa
  says: a STATICCALL to address 1 (ecrecover) with all remaining gas
  for:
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
  call: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  data: '0x68c31a5c000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000162000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: INVALID_SIGNER
  says: a mint through the proxy signed by a key that is not the owner reverts with INVALID_SIGNER at the block
  for:
  - evidence-1
  - justification
  - what
- id: counter
  storage: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  slot: '0xf'
  is: '0'
  says: 'the proxy''s token counter is 0: no token has been minted here'
  for:
  - what
- id: owner
  call: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  fn: owner()(address)
  is: '0x9d1e606d1cb37ccf16b17643c3394a8a4c84c3b9'
  says: the proxy's owner (slot 0) at the block
  for:
  - action
  - admin
  - evidence-2
  - justification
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
- id: no-1271
  selector: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-proxy
  selector: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the proxy has no ERC-1271 path either
  for:
  - what
- id: transfer
  call: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x9d1e606d1cb37ccf16b17643c3394a8a4c84c3b9'
  is: 0x
  says: the owner's transferOwnership call succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: accept
  bytecode: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  has: 60015433906001600160a01b03168114610359
  says: acceptOwnership requires the caller to be the pending owner in slot 1
  for:
  - action
  - evidence-2
- id: onlyowner
  bytecode: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  has: 6000546001600160a01b0316331461017957
  says: the proxy's owner-only guard compares the caller with slot 0
  for:
  - admin
  - evidence-2
  - upgradeable
- id: stage
  call: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  data: '0x31bd679f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x9d1e606d1cb37ccf16b17643c3394a8a4c84c3b9'
  is: 0x
  says: the owner can stage a new implementation at the block
  for:
  - admin
  - evidence-2
  - upgradeable
- id: stage-other
  call: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  data: '0x31bd679f000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: 'Ownable: caller is not the owner'
  says: anyone else is refused
  for:
  - evidence-2
  - upgradeable
- id: upgrade
  bytecode: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  has: 7229a0a6a2afa4a6a82622a6a2a72a20aa24a7a7
  says: the upgrade function refuses the same implementation (SAME_IMPLEMENTATION) before switching to the staged
    one
  for:
  - upgradeable
- id: fee-call
  bytecode: '0x33953d8d61178318ca56e870b3a40d79dc8c9ba2'
  has: 6000546001600160a01b031690565b6001600160a01b03166108fc600a549081150290604051600060405180830381858888f19350505050158015610e1c573d6000803e3d6000fd5b
  says: every signed mint pays the slot-10 fee to the owner with a 2,300-gas call, even at fee 0, and reverts if
    it fails
  for:
  - what
- id: fee
  storage: '0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3'
  slot: '0xa'
  is: '0'
  says: the proxy's mint fee (slot 10) is 0 at the block
  for:
  - what
- id: impl-unused
  ref: https://github.com/ethereum/pq-chain-analysis/blob/e13c0e712e7b282b858fc88857f0820f9adae34c/implementation-removals/README.md#L42
  says: 'the search of storage and calls over all blocks: only this proxy runs the implementation, and nobody called it directly'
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
- who: r-39f9ce63, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: an EIP-7702 delegation keeps the signature valid, but each mint also makes a 2,300-gas
    call to the owner that must succeed; the card should say a delegation keeps working only if its code accepts
    a plain 2,300-gas call (the card was edited after this answer)'
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (bytecode only): Sparkwave proxy mint needs the owner''s ECDSA signature;
    owner can transfer ownership. Corrected after a refuter: a delegated owner must also accept the 2,300-gas fee
    call. LOW -> INFORMATIONAL.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "ee8947304deaf37ec0e8a585547f362951312edcdc27a47d77440f31e1baba0d"
related: []
---

## What happens

This proxy runs the Sparkwave NFT code and mints a token when a signature recovers to its owner, a plain key account. If the owner moves its account to real code, minting stops; an EIP-7702 delegation keeps working only if its code accepts a plain 2,300-gas call. Nothing is minted here yet.

## Evidence

- [The signed mint](https://etherscan.io/address/0x39f9ce6318c87790c4b6201e8d61b09f8d6dc7d3#code) runs through the proxy and reverts with INVALID_SIGNER unless the signature recovers to the stored owner.
- [The owner](https://etherscan.io/address/0x9d1e606d1cb37ccf16b17643c3394a8a4c84c3b9) is a plain key account; it alone can upgrade this proxy or hand the role to a new key in two steps.

## Reviewer notes

### Mechanism

Unverified code read from the disassembly. The proxy handles owner, pendingOwner, transferOwnership, acceptOwnership and renounceOwnership itself (Ownable2Step, owner in slot 0, pending owner in slot 1), plus two owner-only upgrade functions: 0x31bd679f stages a new implementation in slot 3 and 0x246fadb8 switches the EIP-1967 slot to it and delegate-calls it with init data (SAME_IMPLEMENTATION, FAILED_INIT). Every other call is delegated to 0x33953d8d. That code's signed mint (0x68c31a5c) recovers the signer with all gas and requires it to equal slot 0, else INVALID_SIGNER; the proxy's slot 0 holds the same owner as the implementation, an EOA with nonce 10. After the signer check and a reused-digest check (DUPLICATE_USE), every mint pays the fee in slot 10 (0 here) to the owner with a 2,300-gas call, made even when the fee is 0, and reverts if that call fails; only then does it mint. An owner holding an EIP-7702 delegation therefore keeps minting only if the delegated code accepts a plain 2,300-gas call. A random key's signature on that calldata reverts INVALID_SIGNER through the proxy at the block. The proxy's own storage has no name or symbol (slots 3 and 4 are zero) and its token counter (slot 15) is 0. After the owner's account takes real code it can still call transferOwnership and the upgrade functions directly (msg.sender checks), so the role can also move afterwards.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for an owner with code: selector 0x1626ba7e is absent from the proxy and the implementation, and the comparison is a plain equality with slot 0.
- Ruled out: Unused implementation: this address is a proxy with its own storage and a live owner, not implementation code; nobody uses the implementation 0x33953d8d on its own.
- Ruled out: Gas: the recovery in the implementation forwards all gas, so no fixed gas amount breaks under the change.
- Ruled out: Path closed: the owner is a live key (nonce 10) and an eth_call of the mint reaches the signer check, so the signed path is open at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-29: the note on the implementation is corrected, because its own card is removed: its address is not used on its own (#6053).
