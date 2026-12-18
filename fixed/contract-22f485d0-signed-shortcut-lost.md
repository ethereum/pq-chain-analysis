---
id: contract-22f485d0-signed-shortcut-lost
format: 2
title: Orion brokers and traders with real code lose signed redeems and order fills
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a broker or trader moves to real code; each keeps a direct call (lock, deposit, swap).
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  code: bytecode
  code_url: https://etherscan.io/address/0x22f485d0e314e9e38b16da4f2992ad4cbf7585be#code
  proxy_of: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  copies: 4
  family: 3f65a6286e6e745d48fcd1339554b8a3
  upgradeable: 'yes'
  admin: '0xfcf5257b3174be3ba1f756b8febae134ff63caba'
value:
  usd: 613
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Have brokers let pending redeem orders settle, and traders use swap instead of signed orders, before moving
  to real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000007fbd6b0e72588751f7ffc25e8df2612c2655be77'
  says: the proxy runs implementation 0x7fbd6b0e
  for:
  - what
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
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: not-broker
  call: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  data: '0x18044e80000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000111111111111111111111111111111111111111100000000000000000000000022222222222222222222222222222222222222220000000000000000000000002222222222222222222222222222222222222222000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000f4240000000000000000000000000000000000000000000000000800000000000000011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000004101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010101010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000202222222222222222222222222222222222222222222222222222222222222222'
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
  says: the selector 0xab3065cf of the owner-only function that writes the broker registry is in the dispatcher
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 63ab3065cf
  for:
  - evidence-2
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
- id: claim-cmp
  bytecode: '0x4892c61505f8e7556ffdd3b660183f2679ce9601'
  has: 610b6f9050565b6001600160a01b0316146102c1
  says: claimAtomic's recovery is compared with an address the exchange passes in
  for:
  - notes
- id: claim-matcher
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b60085460a6546040516386f2ba4b60e01b815260009273
  says: the exchange passes storage slot 8 (the matcher) into the library's claim function
  for:
  - notes
- id: matcher
  storage: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000008'
  is: '0x000000000000000000000001798e811c96ffe470e1fbdfa221e5391016eb014a'
  says: slot 8 holds the matcher 0x798e811c (also the onlyMatcher caller key)
  for:
  - notes
- id: only-matcher
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b6008546001600160a01b0316331461
  says: slot 8 is compared with the caller (onlyMatcher)
  for:
  - notes
- id: matcher-setter
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b611e6f6126a456
  says: the function that rewrites slots 6 to 8 (selector 0xfddf1b04) starts with the owner check
  for:
  - notes
- id: matcher-not-broker
  call: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  data: '0x66874cc5000000000000000000000000798e811c96ffe470e1fbdfa221e5391016eb014a'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the matcher is not a registered broker, so it cannot be a redeem order's sender
  for:
  - notes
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
- id: owner
  call: '0x22f485d0e314e9e38b16da4f2992ad4cbf7585be'
  fn: owner()(address)
  is: '0x857851ee6e398651cb7c72462cc7ce2a94d8f1c6'
  says: the owner who registers brokers and sets the matcher
  for:
  - evidence-2
- id: owner-nonce
  nonce: '0x857851ee6e398651cb7c72462cc7ce2a94d8f1c6'
  is: 182
  says: the owner is a live account
  for:
  - evidence-2
- id: matcher-nonce
  nonce: '0x798e811c96ffe470e1fbdfa221e5391016eb014a'
  is: 51
  says: the matcher has sent transactions
  for:
  - notes
- id: r-lib-in-impl
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b6008546001600160a01b031633146118d8576040516387ece76560e01b815260040160405180910390fd5b60085460405163c956a3b760e01b8152600091829173bbcb7c3f683063c6e46858bfcd8558990e9f28e991
  says: fillOrders requires the matcher (slot 8) as caller, then calls the order library 0xbbcb7c3f
  for:
  - what
  - notes
- id: r-lib-cmp
  bytecode: '0xbbcb7c3f683063c6e46858bfcd8558990e9f28e9'
  has: 84600001516001600160a01b031661041c8661016001518361098b90919063ffffffff1656
  says: the order library recovers with the order's signature field and takes the order's sender for comparison
  for:
  - what
  - notes
- id: r-lib-ecr
  bytecode: '0xbbcb7c3f683063c6e46858bfcd8558990e9f28e9'
  has: 60019060a0016020604051602081039080840390855afa
  says: the order library calls the ecrecover precompile with gas()
  for:
  - notes
- id: r-impl-ecr
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 60019060a0016020604051602081039080840390855afa
  says: the implementation's own recovery (used by fillThroughPools) calls the ecrecover precompile with gas()
  for:
  - what
  - evidence-3
- id: r-ftp-disp
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 63253d73a81461031a57
  says: the dispatcher routes fillThroughPools (0x253d73a8) to its entry
  for:
  - evidence-3
  - notes
- id: r-ftp-body
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b6008546001600160a01b03163314610d2f576040516387ece76560e01b815260040160405180910390fd5b610d376120bd565b
  says: fillThroughPools requires the matcher (slot 8) as caller, else 0x87ece765
  for:
  - what
  - evidence-3
- id: r-ftp-cmp
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 85516101608701519192506001600160a01b031690612e7c908390613831565b6001600160a01b031614
  says: on the fillThroughPools path the order's ECDSA recovery must equal the order's sender
  for:
  - what
  - evidence-3
  - justification
- id: r-ftp-swaplib
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 7334e2c3d7f89bcc7d565f1ee057b0b871518f9142632c1affb9
  says: the implementation calls swap library 0x34e2c3d7 function 0x2c1affb9 (on the fillThroughPools path, and in swap)
  for:
  - evidence-3
  - notes
- id: r-swap-sel
  selector: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  fn: swap(address,(address,address,address,address,uint256,uint256,uint256),bytes,bytes)
  says: the implementation has swap
  for:
  - what
  - evidence-3
  - action
  - justification
- id: r-swap-disp
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 6312aa3caf146102ac57
  says: the dispatcher routes swap (0x12aa3caf) to its entry, with no callvalue check
  for:
  - what
  - evidence-3
  - action
  - justification
- id: r-swap-body
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 5b60008060006109ec6120bd565b8760a00151600003610a11576040516328ebf24760e01b815260040160405180910390fd5b604051632c1affb960e01b81527334e2c3d7f89bcc7d565f1ee057b0b871518f914290632c1affb990610a549033908c908c908c90600190600290600401614fef56
  says: swap takes the lock, needs a nonzero minimum return and passes the caller to swap library 0x34e2c3d7, with no caller check
  for:
  - what
  - evidence-3
  - action
  - justification
- id: r-direct-swap-doc
  ref: https://github.com/orionprotocol/orion-direct-swap-example/blob/bc4b880a985d084169d9b24c0a53f980d33c24e9/README.md
  says: 'Orion''s direct swap: the trader approves the exchange and calls exchange.swap from its own wallet, with no order signature'
  for:
  - action
  - justification
- id: r-no1271-lib
  bytecode: '0xbbcb7c3f683063c6e46858bfcd8558990e9f28e9'
  has: 1626ba7e
  absent: true
  says: the order library holds no ERC-1271 selector
  for:
  - notes
- id: r-no1271-impl
  bytecode: '0x7fbd6b0e72588751f7ffc25e8df2612c2655be77'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-22f485d0-2, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the exchange does not pay ''whoever brings'' the order; it pays the receiver named in
    the broker''s signed order (anyone may submit it with the secret). Say: ''This Orion exchange moves a broker''s
    balance to the receiver named in the broker''s ECDSA-signed redeem order when anyone brings that order and its
    secret; no call reached it in the 90 days to the block.''; action: brokers cannot ''redeem pending signed orders''
    (the receiver holds the secret and is the one paid). Say: ''Have brokers stop  (the card was edited after this
    answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified Orion exchange proxy (4 addresses): redeemAtomic/redeem2Atomics need an owner-registered
    broker as order sender and recover the broker''s ECDSA signature (no ERC-1271), moving its balance to the order''s
    receiver; the broker keeps a direct lock (0x9caedf7e); no call in 90 days; the order checks are on the filed
    LibValidator card and claimAtomic''s matcher check is added as its own rotate-signer row. LOW -> INFORMATIONAL
    PQ-19, liveness, candidate. The author''s question was settled by the refuter; its last wording fixes (receiver,
    action) applied by the reader; resubmitted ACCEPTED.'
- who: "CPerezz:01a257f1, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass: the broker's redeem order and traders' orders are ECDSA-only, compared with the order's sender (no 1271 in impl or libs), and direct lock 0x9caedf7e and swap remain"
  claims: "108ccb7b42f22e47fdee7075dbfb2fdf2e11debe1c23975b70114c6544d09717"
related: []
---

## What happens

This Orion exchange pays a broker's balance to the receiver of its ECDSA-signed redeem order, and its matcher fills traders' signed orders. An account with real code loses both, but a broker can still lock its balance and a trader swap directly; EIP-7702 delegations work.

## Evidence

- The [atomic-swap library](https://etherscan.io/address/0x4892c61505f8e7556ffdd3b660183f2679ce9601#code) recovers the redeem order and compares the signer with the order's sender.
- The [implementation](https://etherscan.io/address/0x7fbd6b0e72588751f7ffc25e8df2612c2655be77#code) requires that sender to be a broker the owner registered, and lets a broker lock its own balance by direct call.
- The [implementation](https://etherscan.io/address/0x7fbd6b0e72588751f7ffc25e8df2612c2655be77#code) fills a trader's signed order only when the matcher sends it, and runs swap on the trader's own call.

## Reviewer notes

### Mechanism

Unverified; read from the bytecode. Proxy 0x22f485d0 runs implementation 0x7fbd6b0e. redeemAtomic (0x18044e80) and redeem2Atomics (0x2b3a5441) take the reentrancy lock, require the order's sender to be in the broker registry (slot 0xa5 mapping, written by the owner-only 0xab3065cf; otherwise NotBroker 0x9a5f201f), and delegate to library 0x4892c615. The library hashes the order with the chain id, recovers it with OpenZeppelin ECDSA (staticcall to 0x01 with all gas) and requires the result to equal the order's sender (E2), then moves the sender's exchange balance to the receiver; the exchange checks the sender's position afterwards. No ERC-1271 or code-size branch exists. A broker can still lock its own balance for a counterparty by 0x9caedf7e (the lock order's sender must be the caller) or credit another account by depositAssetTo. The owner 0x857851ee is a live account. The dossier counts no call to the proxy in the 90 days to the block; the last recovery found here (tx 0x8bbd80cf, block 20,642,711) called another function of the previous implementation and does not date this path.

Orders: fillOrders (through order library 0xbbcb7c3f) and fillThroughPools (0x253d73a8, its own inline recovery) run only for the matcher (slot 8, else 0x87ece765) and require each order's ECDSA recovery to equal the order's sender, with no ERC-1271 branch. swap (0x12aa3caf) has no caller gate and passes the caller to the same pool-swap library 0x34e2c3d7 (0x2c1affb9), so a trader with real code still trades by its own call, as Orion's direct-swap flow documents.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: claimAtomic (0x62a3f4dd): its recovery is compared with the stored matcher 0x798e811c (slot 8), which the owner can replace with 0xfddf1b04; that is a separate rotate-signer row, not this card.
- Ruled out: signature-rechecked: a receiver may lock on another chain before redeeming, but the broker can already void a pending order without migrating (by moving its balance out, after which the position check decides) and the owner can deregister it; the receiver's lock refunds after expiry.
- Ruled out: an ERC-1271 route for a broker with code: the library compares the ECDSA result directly with the sender.
- Ruled out: breaks-by-itself: no fixed gas on the way to ecrecover; no replay of a redeem exists in the dossier.
- Ruled out: whose: the proxy's 388.46 USDT and 0.048 ETH back users' internal balances; reading every holder needs the exchange's logs, so it is left unset.
- Ruled out: copies: the dossier names no other address running this implementation.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
- 2026-12-10: adds the signed order fill, whose direct counterpart is swap (row entry-by-own-signature-only, lane reader-34).
