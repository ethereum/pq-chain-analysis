---
id: contract-603b6e73-rotate-signer-before-migrating
format: 2
title: Pool price signer must be replaced before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the price signer moves its account to real code; the live owner can replace that signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  code: decompiled
  code_url: code/0x34df2361cedf6b2b65955643f4e146d2e055f3eb47d43813cdea55f883f30674.sol
  proxy_of: '0x891edf35cb7d5e33d59304d78b2744e1f06ee4ce'
  copies: 2
  family: b7bf95e01566843d561af033e614cff4
  upgradeable: 'yes'
  admin: '0x5fa3422b1b919bab1b0fd31cc2716a90b86f73a1'
value:
  usd: 2950
  basis: held
activity:
  txs_90d: 8295
impact: liveness
action: Add a new price signer with the owner's signer setter (0xbacf9946) and remove the old one before the signer's
  account takes real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000891edf35cb7d5e33d59304d78b2744e1f06ee4ce'
  says: this proxy runs 0x891edf35cb7d5e33d59304d78b2744e1f06ee4ce
  for:
  - evidence-1
  - what
- id: ecr
  bytecode: '0x891edf35cb7d5e33d59304d78b2744e1f06ee4ce'
  has: 5b838052039060015afa15610beb57
  says: the recovery is a staticcall to precompile 1 with all remaining gas
  for:
  - evidence-1
  - what
- id: lookup
  bytecode: '0x891edf35cb7d5e33d59304d78b2744e1f06ee4ce'
  has: 5b6001600160a01b03936142a493909261429f9261429a9291906137b0565b615354565b6153df565b16600052603860205260ff604060002054169056
  says: the price hash is prefixed, recovered, and the recovered address is looked up in the signer mapping at slot
    0x38
  for:
  - evidence-1
  - justification
  - what
- id: badsig
  bytecode: '0x891edf35cb7d5e33d59304d78b2744e1f06ee4ce'
  has: 5b60405162461bcd60e51b81526020600482015260076024820152664241445f53494760c81b
  says: a signer not in the mapping reverts BAD_SIG
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x891edf35cb7d5e33d59304d78b2744e1f06ee4ce'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
- id: setter
  bytecode: '0x891edf35cb7d5e33d59304d78b2744e1f06ee4ce'
  has: 5b346103bc5760207f70f1a3dba165402559aaa92407aa69ed152f584fde0bc213bcf1c47acef771b66116ee36610d1e565b929061170560018060a01b0360435416331461232d565b6001600160a01b03169261171a8415156129c4565b8360005260388252610db58160406000209060ff8019835416
  says: 0xbacf9946 requires the owner in slot 0x43, then writes the signer mapping at slot 0x38 and emits SignerChanged
  for:
  - action
  - evidence-3
- id: submit
  call: '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  data: '0x9e7cde3200000000000000000000000000000000000000000000006255b3d426a30500000000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000006afc4412000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000410cf43638853487923b355a96061da189f08fca717e693cfd5ed7a887d44cffb74ca9aec26917dfe12d318d30cfcc9b1515865e0d31d95ec8d73f5823d2318f091c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  is: 0x
  at: 26434672
  says: a price signed by the trusted key is accepted from any sender, here before the swap 0xb03c39d5…
  for:
  - evidence-2
  - what
- id: tx
  tx: '0xb03c39d5af3746333dace24c60286129f0003c38d6f7cc5e56924532596d24b4'
  to: '0x60943cb06b76a24431659165c81a03c16f1c325c'
  ok: true
  says: a swap through a router that submitted a signed price to this pool (its PriceUpdated log)
  for:
  - evidence-2
- id: issigner
  call: '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  data: '0xd3d921270000000000000000000000009ef4df48a429c462e8959953c6a16cae95ae0d6c'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 0x9ef4df48a429c462e8959953c6a16cae95ae0d6c is on the signer list
  for:
  - evidence-2
- id: sgcode
  code: '0x9ef4df48a429c462e8959953c6a16cae95ae0d6c'
  is: empty
  says: the signer is a plain account today
  for:
  - evidence-2
  - justification
- id: sgnonce
  nonce: '0x9ef4df48a429c462e8959953c6a16cae95ae0d6c'
  is: 44
  says: the signer has sent 44 transactions
  for:
  - evidence-2
- id: owner
  call: '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  fn: owner()(address)
  is: '0x31781b4E7FB61756BD0a0Ef7850d5e7bf6270FC4'
  says: the pool's owner
  for:
  - action
  - evidence-3
  - justification
- id: owncode
  code: '0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4'
  is: empty
  says: the owner is a plain account
  for:
  - evidence-3
  - justification
- id: ownnonce
  nonce: '0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4'
  is: 7323
  says: 'the owner has sent 7,323 transactions: a live key'
  for:
  - evidence-3
  - justification
- id: setok
  call: '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  data: '0xbacf9946000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4'
  is: 0x
  says: the owner can add a signer at the block
  for:
  - action
  - evidence-3
  - justification
- id: setdenied
  call: '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  data: '0xbacf9946000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9ef4df48a429c462e8959953c6a16cae95ae0d6c'
  reverts_with: '!owner'
  says: another account cannot change the signers
  for:
  - action
  - evidence-3
- id: weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  is: '816147299768323064'
  says: the pool holds 0.816 WETH
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  is: '1479097465'
  says: the pool holds 1,479 USDT
  for:
  - what
- id: ttl
  call: '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  data: '0xaf43516f'
  is: '0x000000000000000000000000000000000000000000000000000000000000001e'
  says: a signed price is valid for 30 seconds
  for:
  - what
- id: u-tx
  tx: '0x973713eb7cd039a2528e3873256094f390155e53478dcf3db8bc8a61482a41a0'
  to: '0x77edae6a5f332605720688c7fda7476476e8f83f'
  ok: true
  says: a swap through this pool with no signed price succeeded
  for:
  - what
- id: u-noprice
  logs: '0x603b6e737278eaa71a3a1630174f2452841a1c5c'
  topic: '0x945c1c4e99aa89f648fbfe3df471b916f719e16d960fcec0737d4d56bd696838'
  from: 26425917
  to: 26426217
  count: 0
  says: no PriceUpdated in the 300 blocks up to and including that swap
  for:
  - what
- id: u-fwd
  logs: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  topics:
  - '0x000000000000000000000000603b6e737278eaa71a3a1630174f2452841a1c5c'
  - '0x00000000000000000000000011b815efb8f581194ae79006d24e0d814b7697f6'
  from: 26426217
  to: 26426217
  count: 1
  says: the pool passed the swapper's 9.92 USDT to the Uniswap V3 reference pool
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-603b6e73, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: the pool does not depend on signed prices to trade. A signed price counts for 30 s only
    (setting 0xaf43516f = 30); without one, the pool forwards the swap to its Uniswap V3 reference pool 0x11b815ef…97f6
    (tx 0x973713eb…41a0, block 26,426,217, no PriceUpdated in the 300 blocks before). Say: ''This pool fills swaps
    from its own reserves at a price that a trusted key signs with ECDSA, valid for 30 seconds; anyone may submit
    it. Without a fresh signed price, it passes the swap to its Uniswap  (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified WETH/USDT pool proxy (2 addresses): fills from its reserves only at a price signed
    (ECDSA, no ERC-1271) by a listed signer, valid 30 s; without one it routes swaps to its Uniswap V3 reference
    pool; no owner price setter, so not the automation ruling; owner can replace signers. 0.82 WETH, 1,479 USDT
    (whose unset). LOW -> INFORMATIONAL PQ-17, liveness, candidate. Refuter objected to What happens (the reference-pool
    fallback); the reader applied its fix with its checks and resubmitted ACCEPTED.'
related: []
---

## What happens

This pool fills swaps from its reserves at a price a trusted key signs with ECDSA, valid 30 s; anyone may submit it. It holds 0.82 WETH and 1,479 USDT. If that key takes real code, its prices are refused and swaps go only through the Uniswap V3 reference pool; an EIP-7702 delegation keeps working.

## Evidence

- [The pool's code](https://etherscan.io/address/0x891edf35cb7d5e33d59304d78b2744e1f06ee4ce#code) recovers the price signer with ECDSA and looks it up in its signer list, else reverts BAD_SIG.
- [A swap](https://etherscan.io/tx/0xb03c39d5af3746333dace24c60286129f0003c38d6f7cc5e56924532596d24b4) carried a price signed by 0x9ef4df48…0d6c, a plain account on the signer list, into this pool.
- [The owner](https://etherscan.io/address/0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4), a plain account with nonce 7,323, can add and remove signers.

## Reviewer notes

### Mechanism

Unverified EIP-1967 proxy of 0x891edf35cb7d5e33d59304d78b2744e1f06ee4ce, a WETH/USDT pool that quotes from a signed price. Selector 0x9e7cde32(price, unit, deadline, signature) checks the price and deadline, hashes them (getMessageHash, 0x46a0f2ca), adds the Ethereum signed-message prefix, recovers with OpenZeppelin ECDSA (precompile 1, all remaining gas; a zero result reverts 'ECDSA: invalid signature') and reads the mapping at slot 0x38 for the recovered address; false reverts BAD_SIG; true writes the price (slot 0x39) and its time (slot 0x3b) and emits PriceUpdated. A second writer of slot 0x39 inside the swap path runs the same hash, recovery and slot 0x38 lookup. No other code writes the price. The signer setter 0xbacf9946(address,bool) requires the caller to be the owner in slot 0x43 ('!owner'), rejects the zero address and writes the mapping, emitting SignerChanged. The owner 0x31781b4e7fb61756bd0a0ef7850d5e7bf6270fc4 also owns the proxy admin 0x5fa3422b1b919bab1b0fd31cc2716a90b86f73a1.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: erc1271: the code holds no isValidSignature selector (0x1626ba7e) and never calls the signer; the recovered address is only looked up in the mapping.
- Ruled out: direct-path: both writers of the price slot (0x39) sit behind the signer lookup; no owner function sets the price without a signature.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas; the replay of 0xb03c39d5… succeeds under EIP-8151 alone (413,477 gas used, limit 499,063) and with a delegation at the signer.
- Ruled out: key-state: 0x9ef4df48a429c462e8959953c6a16cae95ae0d6c is on the signer list, has no code and nonce 44; it is the one address recovered in 1,341 calls in the two weeks before the block. Other signers cannot be listed without SignerChanged logs.
- Ruled out: in use: 8,295 transactions in the 90 days before the block; the stored price was last updated 2026-11-18. The pool is not paused.
- Ruled out: whose: liquidity comes from owner-approved providers; none is shown here, so whose is left unset.
- Ruled out: old card rated LOW; a key holder that must move its own account to real code is a migration notice, INFORMATIONAL.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
