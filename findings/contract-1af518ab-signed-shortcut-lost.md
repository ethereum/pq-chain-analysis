---
id: contract-1af518ab-signed-shortcut-lost
format: 2
title: 8biticon NFT holders whose accounts take real code lose relayed calls
status: confirmed
severity: INFORMATIONAL
justification: Only relayed calls stop, for holders who move to real code; the same calls stay open directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41'
  code: bytecode
  code_url: https://etherscan.io/address/0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41#code
  copies: 1
  admin: '0x33ac47454b2361a1fb80d0f26d56e7673252a249'
value:
  usd: 2344
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to call the NFT contract directly once their accounts take real code; relayed calls stop for
  them.
evidence_level: executed
checks:
- id: name
  call: '0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41'
  fn: name()(string)
  is: 8biticon
  says: the NFT's on-chain name is 8biticon
  for:
  - what
- id: sel-meta
  selector: '0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41'
  fn: executeMetaTransaction(address,bytes,bytes32,bytes32,uint8)
  says: the contract has the meta-transaction entry point
  for:
  - what
- id: typehash
  bytecode: '0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41'
  has: 4d6574615472616e73616374696f6e2875696e74323536206e6f6e63652c616464726573732066726f6d2c62797465732066756e6374696f6e5369676e617475726529
  says: the code hashes the EIP-712 type MetaTransaction(uint256 nonce,address from,bytes functionSignature)
  for:
  - what
- id: signed-ok
  call: '0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41'
  from: '0x0000000000000000000000000000000000000003'
  data: '0x0c53c51c0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf00000000000000000000000000000000000000000000000000000000000000a0a5f73e1c3efcdbec22760b57f8ee04ecc33b5689906a05233441e37122d5c0335e1ea7d6e78cc482a3108428f1ae184627f47f59a674250be988c10aad2b57ad000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a relayer's call of setApprovalForAll signed with ECDSA by the user named in it succeeds
  for:
  - action
  - evidence-1
  - justification
  - what
- id: wrong-user
  call: '0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41'
  from: '0x0000000000000000000000000000000000000003'
  data: '0x0c53c51c00000000000000000000000033ac47454b2361a1fb80d0f26d56e7673252a24900000000000000000000000000000000000000000000000000000000000000a0a5f73e1c3efcdbec22760b57f8ee04ecc33b5689906a05233441e37122d5c0335e1ea7d6e78cc482a3108428f1ae184627f47f59a674250be988c10aad2b57ad000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000044a22cb4650000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  reverts_with: Signer and signature do not match
  says: 'the same signature naming another user is refused: the recovered address must equal the user named'
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41'
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  data: '0xa22cb46500000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001'
  is: 0x
  says: the user can make the same call directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  bytecode: '0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41'
  has: 631626ba7e
  absent: true
  says: the code never pushes the ERC-1271 isValidSignature selector, so a user with real code is not asked another
    way
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1af518ab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-30, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 8biticon NFT (unverified): executeMetaTransaction requires the ECDSA signer to be the named user,
    no ERC-1271 path; holders can call the same functions directly: migration notice, INFORMATIONAL (PQ-19), down
    from the study''s LOW. Backed by calls with a throwaway key at the block. The refuter agreed. Reader: no correction.'
- who: "reader-30"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed-ok and wrong-user eth_calls show the meta-transaction needs the named user's ECDSA signature; direct setApprovalForAll succeeds; no 1626ba7e in code"
  claims: "e7ae3161727ed7d645f22a0e9988ac22411199e65988eb558d5d2658a77fa2da"
related: []
---

## What happens

This 8biticon NFT contract runs its own functions for a user who signs a meta-transaction with ECDSA, so a relayer pays the gas. The signer must be the user named. A user whose account takes real code loses this path; an EIP-7702 delegation keeps working. Direct calls still work.

## Evidence

- The [contract](https://etherscan.io/address/0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41#code) runs a call signed by a test key for that key, and refuses the same signature for another user.
- The [contract](https://etherscan.io/address/0x1af518ab9c883125f0d34b4f929c6c3cf3c91a41#code) takes the same setApprovalForAll call sent directly by the user, with no signature.

## Reviewer notes

### Mechanism

Unverified bytecode of an ERC-721 (name 8biticon, symbol 8BI) with the OpenSea-style NativeMetaTransaction. executeMetaTransaction(userAddress, functionSignature, r, s, v) (selector 0x0c53c51c) requires userAddress to be non-zero (INVALID_SIGNER), builds the EIP-712 hash of MetaTransaction(nonce, from, functionSignature) under getDomainSeperator(), recovers the signer through the ecrecover precompile with all remaining gas (0x1be2: GAS STATICCALL) and requires it to equal userAddress (0x1bfe-0x1c12), else reverts 'Signer and signature do not match'. It then bumps the user's nonce, emits MetaTransactionExecuted and calls address(this) with functionSignature plus userAddress appended (0x0be4: GAS CALL). _msgSender (0x19e9: CALLER ADDRESS EQ) reads the appended address when the caller is the contract itself, so the relayed call acts as the user. Every relayed function is a function the user can call directly. The eth_call checks sign setApprovalForAll with the test key 0x...01 (address 0x7e5f...5bdf, nonce 0) at the pinned block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users with real code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) appears in the code.
- Ruled out: a fixed gas amount for the recovery: the precompile call passes GAS, all remaining gas.
- Ruled out: a rated issue: the signature is used once, by the relayer, and nobody holds it for a later check; nothing is locked, because the user can call every function directly.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
