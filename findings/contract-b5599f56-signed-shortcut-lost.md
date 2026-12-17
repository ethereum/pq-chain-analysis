---
id: contract-b5599f56-signed-shortcut-lost
format: 2
title: Exchange brokers and traders with real code lose signed redeems and order fills
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a broker or trader moves to real code; each keeps a direct call (lock, deposit, swap).
category: migration-notice
pattern: PQ-19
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
action: Have brokers let pending redeem orders settle and traders use swap instead of signed orders before moving
  accounts to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007fbd6b0e72588751f7ffc25e8df2612c2655be77'
  says: the proxy runs implementation 0x7fbd6b0e
  for:
  - what
- id: admin-slot
  storage: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ee913f6f0016db2929a0b2061a38f1461ef93477'
  says: the proxy's admin slot holds 0xee913f6f
  for:
  - notes
- id: init-flag
  storage: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  slot: '0x3a'
  is: '0x1'
  says: storage slot 0x3a holds 1, the initialized flag
  for:
  - notes
- id: init-sel
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 638129fc1c1461050257
  says: the dispatcher routes the initializer (0x8129fc1c) to its entry
  for:
  - notes
- id: init-read
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b603a54610100900460ff1615808015611276
  says: the initializer reads the initialized flag in slot 0x3a
  for:
  - notes
- id: sel-redeem
  selector: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  fn: redeemAtomic((address,address,address,address,uint64,uint64,bytes32,bytes),bytes)
  says: the implementation has redeemAtomic
  for:
  - what
- id: sel-redeem2
  selector: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  fn: redeem2Atomics((address,address,address,address,uint64,uint64,bytes32,bytes),bytes,(address,address,address,address,uint64,uint64,bytes32,bytes),bytes)
  says: the implementation has redeem2Atomics
  for:
  - what
- id: atom-const
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 4892c61505f8e7556ffdd3b660183f2679ce9601
  says: the implementation names the atomic-swap library it delegates to
  for:
  - what
- id: atom-ecr
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 60019060a0016020604051602081039080840390855afa
  says: the atomic-swap library calls the ecrecover precompile with all available gas
  for:
  - evidence-1
  - what
- id: atom-no1271
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 1626ba7e
  absent: true
  says: the atomic-swap library holds no ERC-1271 selector
  for:
  - evidence-1
  - justification
  - what
- id: atom-no1271b
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 20c13b0b
  absent: true
  says: the atomic-swap library holds no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: not-broker
  call: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  data: '0x18044e80000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000002222222222222222222222222222222222222222000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000f424000000000000000000000000000000000000000000000000080000000000000001111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000004101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000202222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: '0x9a5f201f'
  says: redeemAtomic with a sender that is not a registered broker reverts NotBroker (0x9a5f201f) before any signature
    is read
  for:
  - evidence-2
  - what
- id: broker-gate
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b6001600160a01b038116600090815260a560205260408120549003610d0157604051639a5f201f60
  says: the implementation requires the broker registry (mapping at slot 0xa5) to hold a nonzero entry for the address,
    else NotBroker
  for:
  - action
  - evidence-2
  - what
- id: redeem-pre
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b610b296120bd565b610b396107ee602085018561483256
  says: redeemAtomic takes the reentrancy lock, then checks the order's sender is a broker before calling the atomic
    library
  for:
  - evidence-2
  - what
- id: broker-setter
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 63ab3065cf
  says: the selector 0xab3065cf of the owner-only function that writes the broker registry is in the dispatcher
  for:
  - evidence-2
  - what
- id: broker-entry
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b34801561072757600080fd5b50610241610736366004614c44565b61197f56
  says: the entry for 0xab3065cf decodes its arguments and jumps to its body at 0x197f
  for:
  - evidence-2
- id: broker-body
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b6119876126a4565b6001600160a01b03909116600090815260a5602052604090205556
  says: the body of 0xab3065cf runs the owner check, then writes the broker registry at slot 0xa5
  for:
  - action
  - evidence-2
  - what
- id: owner-check
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b336126ad6114df565b6001600160a01b03161461125457
  says: the owner check requires the caller to equal the owner read at 0x14df, else it reverts
  for:
  - action
  - evidence-2
  - what
- id: owner-getter
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b606d546001600160a01b031690565b
  says: the owner getter reads slot 0x6d
  for:
  - evidence-2
- id: owner
  call: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  fn: owner()(address)
  is: '0x33459acd9ca8493c0e0163eac92a928e293b2218'
  says: the owner who registers brokers and sets the matcher
  for:
  - action
  - evidence-2
  - what
- id: owner-nonce
  nonce: '0x33459acd9ca8493c0e0163eac92a928e293b2218'
  is: 302
  says: the owner is a live account
  for:
  - action
  - evidence-2
- id: owner-code
  code: '0x33459acd9ca8493c0e0163eac92a928e293b2218'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: matcher
  storage: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  slot: '0x8'
  is: '0x00000000000000000000000115e030e12cd2c949181bff268cbef26f524d7929'
  says: slot 8 holds the matcher 0x15e030e1 in its low 20 bytes
  for:
  - evidence-3
  - what
- id: matcher-code
  code: '0x15e030e12cd2c949181bff268cbef26f524d7929'
  is: empty
  says: the matcher key's account has no code
  for:
  - notes
- id: matcher-nonce
  nonce: '0x15e030e12cd2c949181bff268cbef26f524d7929'
  is: 20229
  says: the matcher has sent transactions
  for:
  - evidence-3
- id: matcher-not-broker
  call: '0xb5599f568d3f3e6113b286d010d2bca40a7745aa'
  data: '0x66874cc500000000000000000000000015e030e12cd2c949181bff268cbef26f524d7929'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the matcher is not a registered broker, so it cannot be a redeem order's sender
  for:
  - notes
- id: only-matcher
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b6008546001600160a01b0316331461
  says: slot 8 (the matcher) is compared with the caller
  for:
  - notes
- id: redeem-cmp
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 8b9150610b959050565b90610b6f565b6001600160a01b0316146104f457
  says: the library hashes the redeem order with the chain id, recovers it and compares the result with the order's
    sender, else E2
  for:
  - action
  - evidence-1
  - justification
  - what
- id: redeem-sender
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 5b61046f6020870187611f9c56
  says: the address compared is read from the order's first word (sender)
  for:
  - evidence-1
  - justification
  - what
- id: lock-direct
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b80516001600160a01b031633146117485760405163a1e6d05d
  says: 'function 0x9caedf7e locks the caller''s own balance under a hash: its order''s sender must be the caller
    (else 0xa1e6d05d)'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-to
  selector: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  fn: depositAssetTo(address,uint112,address)
  says: a direct deposit credited to another account exists
  for:
  - action
  - justification
  - what
- id: r-lib-in-impl
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b6008546001600160a01b031633146118d8576040516387ece76560e01b815260040160405180910390fd5b60085460405163c956a3b760e01b8152600091829173bbcb7c3f683063c6e46858bfcd8558990e9f28e991
  says: fillOrders requires the matcher (slot 8) as caller, then calls the order library 0xbbcb7c3f
  for:
  - evidence-3
  - what
- id: r-lib-cmp
  bytecode: '0xbbcb7c3f683063c6e46858bfcd8558990e9f28e9'
  has: 84600001516001600160a01b031661041c8661016001518361098b90919063ffffffff1656
  says: the order library recovers with the order's signature field and takes the order's sender for comparison
  for:
  - evidence-3
  - what
- id: r-lib-ecr
  bytecode: '0xbbcb7c3f683063c6e46858bfcd8558990e9f28e9'
  has: 60019060a0016020604051602081039080840390855afa
  says: the order library calls the ecrecover precompile with gas()
  for:
  - evidence-3
  - what
- id: r-lib-no1271
  bytecode: '0xbbcb7c3f683063c6e46858bfcd8558990e9f28e9'
  has: 1626ba7e
  absent: true
  says: the order library holds no ERC-1271 selector
  for:
  - justification
  - what
- id: r-lib-no1271b
  bytecode: '0xbbcb7c3f683063c6e46858bfcd8558990e9f28e9'
  has: 20c13b0b
  absent: true
  says: the order library holds no legacy ERC-1271 selector
  for:
  - what
- id: r-impl-ecr
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation's own recovery (used by fillThroughPools) calls the ecrecover precompile with gas()
  for:
  - evidence-3
  - what
- id: r-ftp-disp
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 63253d73a81461031a57
  says: the dispatcher routes fillThroughPools (0x253d73a8) to its entry
  for:
  - evidence-3
  - what
- id: r-ftp-body
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b6008546001600160a01b03163314610d2f576040516387ece76560e01b815260040160405180910390fd5b610d376120bd565b
  says: fillThroughPools requires the matcher (slot 8) as caller, else 0x87ece765
  for:
  - evidence-3
  - what
- id: r-ftp-cmp
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 85516101608701519192506001600160a01b031690612e7c908390613831565b6001600160a01b031614
  says: on the fillThroughPools path the order's ECDSA recovery must equal the order's sender
  for:
  - evidence-3
  - justification
  - what
- id: r-ftp-swaplib
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 7334e2c3d7f89bcc7d565f1ee057b0b871518f9142632c1affb9
  says: the implementation calls swap library 0x34e2c3d7 function 0x2c1affb9 (on the fillThroughPools path, and
    in swap)
  for:
  - evidence-3
  - what
- id: r-swap-sel
  selector: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  fn: swap(address,(address,address,address,address,uint256,uint256,uint256),bytes,bytes)
  says: the implementation has swap
  for:
  - action
  - evidence-3
  - justification
  - what
- id: r-swap-disp
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 6312aa3caf146102ac57
  says: the dispatcher routes swap (0x12aa3caf) to its entry, with no callvalue check
  for:
  - action
  - evidence-3
  - justification
  - what
- id: r-swap-body
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b60008060006109ec6120bd565b8760a00151600003610a11576040516328ebf24760e01b815260040160405180910390fd5b604051632c1affb960e01b81527334e2c3d7f89bcc7d565f1ee057b0b871518f914290632c1affb990610a549033908c908c908c90600190600290600401614fef56
  says: swap takes the lock, needs a nonzero minimum return and passes the caller to swap library 0x34e2c3d7, with
    no caller check
  for:
  - action
  - evidence-3
  - justification
  - what
- id: r-direct-swap-doc
  ref: https://github.com/orionprotocol/orion-direct-swap-example/blob/bc4b880a985d084169d9b24c0a53f980d33c24e9/README.md
  says: 'Orion''s direct swap: the trader approves the exchange and calls exchange.swap from its own wallet, with
    no order signature'
  for:
  - action
  - justification
  - what
- id: r-no1271-impl
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector
  for:
  - justification
  - what
- id: r-no1271-implb
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy ERC-1271 selector
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: claim-sel
  selector: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  fn: claimAtomic(address,bytes,bytes)
  says: the implementation has claimAtomic
  for:
  - notes
- id: claim-matcher
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b60085460a6546040516386f2ba4b60e01b815260009273
  says: claimAtomic passes slot 8 (the matcher) into the library's claim function 0x86f2ba4b
  for:
  - notes
- id: claim-cmp
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 610b6f9050565b6001600160a01b0316146102c1
  says: claimAtomic's recovery is compared with the matcher the exchange passes in
  for:
  - notes
- id: setter-sel
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 63fddf1b0414610992
  says: the dispatcher routes 0xfddf1b04 to its entry at 0x0992
  for:
  - notes
- id: setter-entry
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b34801561099e57600080fd5b506102416109ad366004614ea2565b611e6756
  says: the entry for 0xfddf1b04 decodes its arguments and jumps to its body at 0x1e67
  for:
  - notes
- id: setter-body
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b611e6f6126a4565b600680546001600160a01b03199081166001600160a01b03978816179091556007805482169587169590951790945560088054851693861693909317909255
  says: function 0xfddf1b04 runs the owner check, then writes slots 6, 7 and 8 (the matcher)
  for:
  - notes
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
- who: r-b5599f56, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-121, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Orion''s exchange proxy 0xb5599f56 (#3214) runs implementation 0x7fbd6b0e at block 26,438,999 (EIP-1967
    slot; admin 0xee913f6f; initialized, slot 0x3a = 1; owner 0x33459acd, live nonce 302; matcher 0x15e030e1). Unverified
    code, read from bytecode: redeemAtomic/redeem2Atomics require the order''s sender to be a registered broker
    and compare ECDSA.recover with that sender (no ERC-1271), while a broker can lock its own balance directly;
    fillOrders/fillThroughPools run for the matcher and compare each order''s recovery with its sender, while swap
    has no caller gate so a trader can swap directly. PQ-19 INFORMATIONAL migration notice, candidate (bytecode),
    $0 held. claimAtomic needs the matcher''s signature and the owner can replace the matcher (0xfddf1b04): a separate
    rotate-signer-before-migrating row was added for this address. Refuter agreed; no correction made.'
- who: "reader-121"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The proxy's slot names 0x7fbd6b0e, whose redeem, order-fill and swap paths recover ECDSA directly with no ERC-1271 branch; the card matches the sibling proxy's filed card."
  claims: "9fcb448e4547235cc1d3d09607ca4929342c546729f14c494ac48419b0a93b93"
related: []
---

## What happens

This exchange moves a registered broker's balance to the receiver of its ECDSA-signed redeem order, and its matcher fills traders' signed orders. An account with real code loses both, but a broker can still lock its balance and a trader swap directly; EIP-7702 delegations work.

## Evidence

- The [atomic-swap library](https://etherscan.io/address/0x4892c61505f8e7556ffdd3b660183f2679ce9601#code) recovers the redeem order and compares the signer with the order's sender.
- The [implementation](https://etherscan.io/address/0x7fbd6b0e72588751f7ffc25e8df2612c2655be77#code) requires that sender to be a broker the owner registered, and lets a broker lock its own balance by direct call.
- The [implementation](https://etherscan.io/address/0x7fbd6b0e72588751f7ffc25e8df2612c2655be77#code) fills a trader's signed order only when the matcher sends it, and runs swap on the trader's own call.

## Reviewer notes

### Mechanism

Unverified; read from the bytecode. Proxy 0xb5599f56 runs implementation 0x7fbd6b0e (EIP-1967 slot; admin 0xee913f6f) and is initialized (slot 0x3a = 1); owner() is 0x33459acd and slot 8 holds matcher 0x15e030e1 (nonce 20,229). redeemAtomic (0x18044e80) and redeem2Atomics (0x2b3a5441) take the lock, require the order's sender in the broker registry (slot 0xa5, written by owner-only 0xab3065cf; else NotBroker 0x9a5f201f), and delegate to library 0x4892c615, which hashes the order with the chain id, recovers it with ECDSA (staticcall to 0x01, all gas) and requires the result to equal the order's sender (E2), then moves the sender's exchange balance to the receiver. No ERC-1271 branch exists. A broker can still lock its own balance by 0x9caedf7e (the lock order's sender must be the caller) or credit another account by depositAssetTo. The owner is live (nonce 302). fillOrders (order library 0xbbcb7c3f) and fillThroughPools (0x253d73a8, its own inline recovery) run only for the matcher (slot 8, else 0x87ece765) and require each order's ECDSA recovery to equal the order's sender, with no ERC-1271 branch. swap (0x12aa3caf) has no caller gate and passes the caller to pool-swap library 0x34e2c3d7 (0x2c1affb9), so a trader with real code still trades by its own call. claimAtomic (0x62a3f4dd) passes slot 8 (the matcher) to the library's claim (0x86f2ba4b) and requires the matcher's ECDSA signature; the owner can replace it with 0xfddf1b04, a separate rotate-signer issue.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: in use: the proxy is initialized (slot 0x3a = 1), with owner 0x33459acd and matcher 0x15e030e1 set; it is not an uninitialized implementation.
- Ruled out: claimAtomic (0x62a3f4dd): its recovery is compared with the stored matcher 0x15e030e1 (slot 8), which the live owner can replace with 0xfddf1b04; that is a separate rotate-signer issue, not this card.
- Ruled out: an ERC-1271 route for a broker or trader with real code: the atomic library, order library and implementation compare the ECDSA result directly with the sender and hold neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: breaks-by-itself: no fixed gas on the way to ecrecover; all three recovery sites forward gas().
- Ruled out: signature-rechecked: the dossier lists no transaction or replay for this address, and the redeem signature is checked in the same call that uses it.
- Ruled out: copies: proxy 0x22f485d0 runs the same implementation and has its own cards; this card judges 0xb5599f56's state (owner 0x33459acd, matcher 0x15e030e1).
- Ruled out: use: added in review without study leads; the dossier records no 90-day call count, so activity is not established.
- Ruled out: whose: value.usd is $0 at the block (10 priced tokens held, total rounds to 0); left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
