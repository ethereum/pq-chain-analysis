---
id: contract-b5599f56-rotate-signer-before-migrating
format: 2
title: Orion exchange atomic-swap claims stop if its matcher's account takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the matcher key's account takes real code; the live owner can then set a new matcher.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  code: bytecode
  code_url: https://etherscan.io/address/0xb5599f568d3f3e6113b286d010d2bca40a7745aa#code
  proxy_of: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  copies: 1
  upgradeable: 'yes'
  admin: '0xee913f6f0016db2929a0b2061a38f1461ef93477'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the matcher with owner function 0xfddf1b04 (passing its other settings' current values) before the
  matcher moves to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007fbd6b0e72588751f7ffc25e8df2612c2655be77'
  says: the proxy runs implementation 0x7fbd6b0e
  for:
  - notes
- id: admin-slot
  storage: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ee913f6f0016db2929a0b2061a38f1461ef93477'
  says: the proxy's admin slot holds 0xee913f6f
  for:
  - notes
- id: admin-owner
  call: '0xee913f6f0016db2929a0b2061a38f1461ef93477'
  fn: owner()(address)
  is: '0x33459acd9ca8493c0e0163eac92a928e293b2218'
  says: the admin contract's owner is the same 0x33459acd
  for:
  - notes
- id: init-flag
  storage: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  slot: '0x3a'
  is: '0x1'
  says: storage slot 0x3a holds 1, the initialized flag
  for:
  - what
- id: init-reverts
  call: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  data: '0x8129fc1c'
  reverts_with: 'Initializable: contract is already initialized'
  says: 'the proxy''s initializer reverts: the proxy is already initialized'
  for:
  - what
- id: claim-sel
  selector: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  fn: claimAtomic(address,bytes,bytes)
  says: the implementation has claimAtomic
  for:
  - evidence-1
  - what
- id: claim-entry
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b34801561048c57600080fd5b5061024161049b36600461484f565b61106956
  says: claimAtomic's entry decodes its arguments and jumps to its body at 0x1069
  for:
  - evidence-1
  - what
- id: claim-body
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b60085460a6546040516386f2ba4b60e01b815260009273
  says: claimAtomic's body, with no caller check, loads the matcher (slot 8) and passes it to the library's claim
    function 0x86f2ba4b
  for:
  - evidence-1
  - what
- id: lib
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 4892c61505f8e7556ffdd3b660183f2679ce9601
  says: the implementation names the atomic-swap library it delegates to
  for:
  - evidence-1
  - what
- id: claim-hash
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 5b6000808a8a60405161021b929190611efb565b60405180910390209050600061024d60405180604001604052808f6001600160a01b0316815260200184815250610acc565b
  says: the library's claim hashes the secret and builds the claim message over the receiver and that hash
  for:
  - evidence-2
  - what
- id: claim-cmp
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 610b6f9050565b6001600160a01b0316146102c1
  says: the library recovers the claim signer and requires it to equal the matcher passed in, else reverts
  for:
  - evidence-2
  - justification
  - what
- id: atom-ecr
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 60019060a0016020604051602081039080840390855afa
  says: the library calls the ecrecover precompile with gas(), no fixed amount
  for:
  - evidence-2
  - what
- id: matcher
  storage: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  slot: '0x8'
  is: '0x00000000000000000000000115e030e12cd2c949181bff268cbef26f524d7929'
  says: slot 8 holds the matcher 0x15e030e1 in its low 20 bytes
  for:
  - evidence-1
  - what
- id: matcher-code
  code: '0x15e030e12cd2c949181bff268cbef26f524d7929'
  is: empty
  says: the matcher key's account has no code today
  for:
  - notes
- id: matcher-nonce
  nonce: '0x15e030e12cd2c949181bff268cbef26f524d7929'
  is: 20229
  says: the matcher has sent transactions
  for:
  - notes
- id: matcher-credit
  call: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  data: '0xd4fac45d0000000000000000000000000258f474786ddfd37abce6df6bbb1dd5dfc4434a00000000000000000000000015e030e12cd2c949181bff268cbef26f524d7929'
  is: '0x00000000000000000000000000000000000000000000000000000054473a0e94'
  says: the matcher's ORN exchange balance is 361,972,240,020 raw units, 3,619.72 ORN at 8 decimals
  for:
  - notes
- id: orn-decimals
  call: '0x0258f474786ddfd37abce6df6bbb1dd5dfc4434a'
  fn: decimals()(uint8)
  is: 8
  says: ORN has 8 decimals
  for:
  - notes
- id: setter-sel
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 63fddf1b0414610992
  says: the dispatcher routes function 0xfddf1b04 to its entry at 0x0992
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-entry
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b34801561099e57600080fd5b506102416109ad366004614ea2565b611e6756
  says: 0xfddf1b04's entry decodes its arguments and jumps to its body at 0x1e67
  for:
  - action
  - evidence-3
  - what
- id: setter
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b611e6f6126a4565b600680546001600160a01b03199081166001600160a01b03978816179091556007805482169587169590951790945560088054851693861693909317909255
  says: function 0xfddf1b04 runs the owner check, then writes slots 6, 7 and 8 (the matcher)
  for:
  - action
  - evidence-3
  - justification
  - what
- id: setter-rest
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 60a28054909316931692909217905560a680546001600160401b0319166001600160401b03909216919091179055
  says: the same function also writes slot 0xa2 (an address) and slot 0xa6 (a uint64)
  for:
  - action
  - evidence-3
  - what
- id: owner-check
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b336126ad6114df565b6001600160a01b03161461125457
  says: the owner check requires the caller to equal the owner read from slot 0x6d
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-slot
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b606d546001600160a01b031690565b
  says: the owner getter reads slot 0x6d
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  fn: owner()(address)
  is: '0x33459acd9ca8493c0e0163eac92a928e293b2218'
  says: the owner is 0x33459acd
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-nonce
  nonce: '0x33459acd9ca8493c0e0163eac92a928e293b2218'
  is: 302
  says: the owner is a live account
  for:
  - action
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0x33459acd9ca8493c0e0163eac92a928e293b2218'
  is: empty
  says: the owner has no code
  for:
  - evidence-3
  - what
- id: no-1271-impl
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector
  for:
  - evidence-2
  - what
- id: no-1271-implb
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy ERC-1271 selector
  for:
  - evidence-2
- id: no-1271-lib
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 1626ba7e
  absent: true
  says: the claim library holds no ERC-1271 selector
  for:
  - evidence-2
  - what
- id: no-1271-libb
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 20c13b0b
  absent: true
  says: the claim library holds no legacy ERC-1271 selector
  for:
  - evidence-2
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: orion
  ref: https://github.com/orionprotocol/orion-direct-swap-example/blob/bc4b880a985d084169d9b24c0a53f980d33c24e9/README.md
  says: Orion's own repository documents its exchange contract and the ORN asset
  for:
  - what
- id: sibling-impl
  storage: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007fbd6b0e72588751f7ffc25e8df2612c2655be77'
  says: the sibling proxy 0x22f485d0 runs the same implementation
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5599f56-rot, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Orion''s exchange proxy 0xb5599f56 (#3214 second issue) runs implementation 0x7fbd6b0e at block 26,438,999
    (initialized, slot 0x3a = 1; owner 0x33459acd live, nonce 302; matcher 0x15e030e1 in slot 8, nonce 20,229).
    Unverified code, read from bytecode: claimAtomic has no caller check, passes the stored matcher to library 0x4892c615,
    which recovers the claim with ECDSA (all gas, no ERC-1271) and requires it to equal the matcher; the owner-only
    function 0xfddf1b04 rewrites the matcher (and slots 6, 7, 0xa2, 0xa6), and the owner is the same account that
    owns the admin contract 0xee913f6f. PQ-17 INFORMATIONAL migration notice, candidate (bytecode): the matcher
    key can be rotated before migrating. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy runs 0x7fbd6b0e: claimAtomic compares the ECDSA recovery with the stored matcher and has no ERC-1271 path, while the live owner can replace the matcher with 0xfddf1b04."
  claims: "cf1c0e9317d9ed99a5ea92ab4bcdd91386802fdfa2f313324ab398a07ae0794f"
related: []
---

## What happens

This Orion exchange proxy is initialized, with its owner and stored matcher set. The exchange accepts an atomic-swap claim only when the stored matcher signs it. If the matcher's account takes real code, claims fail until the live owner sets a new matcher; EIP-7702 delegations keep working.

## Evidence

- The [implementation](https://etherscan.io/address/0x7fbd6b0e72588751f7ffc25e8df2612c2655be77#code) hands the stored matcher to its claim library, with no caller check; the recovered signer must equal it.
- The [claim library](https://etherscan.io/address/0x4892c61505f8e7556ffdd3b660183f2679ce9601#code) recovers the claim signer with ECDSA and requires it to equal the matcher; it has no ERC-1271 path.
- The owner-only [function 0xfddf1b04](https://etherscan.io/address/0x7fbd6b0e72588751f7ffc25e8df2612c2655be77#code) rewrites the matcher slot; the owner is a live account without code.

## Reviewer notes

### Mechanism

Unverified; read from the bytecode. Proxy 0xb5599f56 runs implementation 0x7fbd6b0e72588751f7ffc25e8df2612c2655be77 (EIP-1967 slot; admin 0xee913f6f0016db2929a0b2061a38f1461ef93477, whose owner() is the same 0x33459acd) and is initialized (slot 0x3a = 1). owner() is 0x33459acd9ca8493c0e0163eac92a928e293b2218; slot 8 holds matcher 0x15e030e12cd2c949181bff268cbef26f524d7929 in its low 20 bytes. claimAtomic (0x62a3f4dd, body 0x1069) has no caller check: it loads slot 8 and delegates to library 0x4892c61505f8e7556ffdd3b660183f2679ce9601 function 0x86f2ba4b. The library hashes the secret, builds the claim message over the receiver and the secret hash, recovers the signer with ECDSA (staticcall to 0x01, gas()) and requires the recovered address to equal the matcher passed in, else reverts. Neither 0x1626ba7e nor 0x20c13b0b (ERC-1271) exists in the implementation or the library. Under EIP-8151 a matcher account with real code recovers nothing, so claims revert. Function 0xfddf1b04 (entry 0x0992, body 0x1e67) runs the owner check (caller equals slot 0x6d) and writes slots 6, 7, 8 (the matcher), 0xa2 and 0xa6; the owner is a live account without code (nonce 302).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a matcher with real code: 0x1626ba7e and 0x20c13b0b are absent from the implementation and the claim library.
- Ruled out: fixed gas: the library's staticcall to the ecrecover precompile (0x01) forwards gas() (atom-ecr), so no fixed 3,000-gas budget fails.
- Ruled out: signature-rechecked: the dossier lists no transaction or replay for this address, and the claim signature is checked in the same call that uses it.
- Ruled out: a second claim path: only claimAtomic calls the claim library function 0x86f2ba4b; refundAtomic (0x6628b464) is the lock's other exit and does not need the matcher's signature.
- Ruled out: copies: proxy 0x22f485d0 runs the same implementation and has its own cards; this card judges 0xb5599f56's state (owner 0x33459acd, matcher 0x15e030e1).
- Ruled out: in use: the proxy is initialized (slot 0x3a = 1) with owner and matcher set; it is not an uninitialized implementation.
- Ruled out: use: added in review without study leads; the dossier records no 90-day call count, so activity is not established. The matcher holds a 3,619.72 ORN exchange balance at the block, so the exchange has past use.
- Ruled out: whose: value.usd is $0 at the block; left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
