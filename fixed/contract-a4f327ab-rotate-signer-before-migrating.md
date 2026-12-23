---
id: contract-a4f327ab-rotate-signer-before-migrating
format: 2
title: Hashflow pool rejects quotes if its signer key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the operations account can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49'
  code: bytecode
  code_url: https://etherscan.io/address/0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49#code
  proxy_of: '0xaa8f3dc82022bb54f83910695c1358df8e5cede6'
  copies: 2
  family: 8b6ec373d495535d9469f002f5338bdb
  upgradeable: 'no'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer through the factory's updateSigner from the operations account before the signer's account
  moves to real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49'
  has: 73aa8f3dc82022bb54f83910695c1358df8e5cede65af4
  says: the address is a minimal clone that delegates every call to the pool code at 0xaa8f3dc8...
  for:
  - evidence-1
  - what
- id: name
  call: '0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49'
  fn: getPoolName()(string)
  is: LedgerPrime Pool
  says: the pool's own name
  for:
  - what
- id: hfname
  bytecode: '0xaa8f3dc82022bb54f83910695c1358df8e5cede6'
  has: 48617368666c6f77506f6f6c3a20496e76616c6964207369676e6572
  says: 'the pool code carries the revert text ''HashflowPool: Invalid signer'''
  for:
  - evidence-1
  - what
- id: rec
  bytecode: '0xaa8f3dc82022bb54f83910695c1358df8e5cede6'
  has: 600060018686868660405160008152602001604052604051612faa94939291906143c6565b6020604051602081039080840390855afa
  says: the code recovers a signature by a static call to precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  bytecode: '0xaa8f3dc82022bb54f83910695c1358df8e5cede6'
  has: 603560009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166125d08284612ae0
  says: the quote check loads the signer from slot 0x35 and compares it with the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49'
  fn: getSigner()(address)
  is: '0xbc9c48963792e8a181b706656e5b978088ea0fb4'
  says: the stored signer key at the block
  for:
  - what
- id: signercode
  code: '0xbc9c48963792e8a181b706656e5b978088ea0fb4'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: no1271
  bytecode: '0xaa8f3dc82022bb54f83910695c1358df8e5cede6'
  has: 1626ba7e
  absent: true
  says: the pool code never asks a signer through ERC-1271
  for:
  - what
- id: router
  call: '0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49'
  fn: _authorizedRouter(address)(bool)
  args:
  - '0x043389f397ad72619d05946f5f35426a7ace6613'
  is: true
  says: the router that sent past trades is still authorized
  for:
  - evidence-2
  - what
- id: routertx
  tx: '0x0d8b2a82c4415f7ae2944ff679037538762f69bfc410dafaaca1d09aac4097ff'
  to: '0x043389f397ad72619d05946f5f35426a7ace6613'
  ok: true
  says: a past trade with this pool went through that router and succeeded
  for:
  - evidence-2
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49'
  is: 54289536377269
  says: the pool holds about 0.000054 ETH
  for:
  - what
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49'
  is: 3515596
  says: the pool holds about 3.52 USDC
  for:
  - what
- id: updsig
  bytecode: '0xaa8f3dc82022bb54f83910695c1358df8e5cede6'
  has: 603760009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614611914576040517f08c379a000000000000000000000000000000000000000000000000000000000815260040161190b9061460d565b60405180910390fd5b80603560006101000a81548173ffffffffffffffffffffffffffffffffffffffff021916908373ffffffffffffffffffffffffffffffffffffffff1602179055
  says: the pool's updateSigner accepts only the address in slot 0x37 and writes the new signer to slot 0x35
  for:
  - action
  - evidence-3
  - justification
- id: factory
  call: '0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49'
  fn: _factory()(address)
  is: '0x2a2e15bd1cc1da7f7739504b23e8b3e5c7001821'
  says: the factory, the only caller the pool's updateSigner accepts
  for:
  - evidence-3
- id: facupd
  bytecode: '0x2a2e15bd1cc1da7f7739504b23e8b3e5c7001821'
  has: 6060600260003373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff16815260200190815260200160002080
  says: the factory's updateSigner loads the pools listed under the caller (mapping slot 2)
  for:
  - action
  - evidence-3
  - justification
- id: faccall
  bytecode: '0x2a2e15bd1cc1da7f7739504b23e8b3e5c7001821'
  has: 5173ffffffffffffffffffffffffffffffffffffffff1663a7ecd37e84
  says: the factory then calls updateSigner(address) on each of those pools
  for:
  - action
  - evidence-3
- id: facpools
  storage: '0x2a2e15bd1cc1da7f7739504b23e8b3e5c7001821'
  slot: '0xf68b7b1f75b85f08174ed4de1ab439a4bca6f1116a62a04d3c0e6ef2a788ca37'
  is: 1
  says: one pool is listed under the operations account in the factory's mapping slot 2
  for:
  - action
  - evidence-3
  - justification
- id: facpoolsl
  call: '0x2a2e15bd1cc1da7f7739504b23e8b3e5c7001821'
  fn: getPools(address)(address[])
  args:
  - '0x6a04941de896e4215eeb8e6eb1b72ad2904d2402'
  is:
  - '0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49'
  says: that pool is this one
  for:
  - action
  - evidence-3
- id: ops
  call: '0xa4f327ab8fd2f412ad377614ed1a36ce0b335e49'
  fn: _operations()(address)
  is: '0x6a04941de896e4215eeb8e6eb1b72ad2904d2402'
  says: the pool's operations account
  for:
  - action
  - evidence-3
- id: opsnonce
  nonce: '0x6a04941de896e4215eeb8e6eb1b72ad2904d2402'
  min: 3039
  says: the operations account has sent thousands of transactions, so its key is live
  for:
  - action
- id: opscode
  code: '0x6a04941de896e4215eeb8e6eb1b72ad2904d2402'
  is: empty
  says: the operations account has no code at the block
  for:
  - action
  - evidence-3
- id: withdraw
  bytecode: '0xaa8f3dc82022bb54f83910695c1358df8e5cede6'
  has: 603460009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff161480611c265750603660009054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff163373ffffffffffffffffffffffffffffffffffffffff1614
  says: withdraw accepts only the admin (slot 0x34) or the operations account (slot 0x36) as caller, with no signature
  for:
  - whose
- id: wdsel
  selector: '0xaa8f3dc82022bb54f83910695c1358df8e5cede6'
  fn: withdraw(address,address,uint256)
  says: the pool code has withdraw(address,address,uint256)
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4f327ab, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LedgerPrime Pool (unverified HashflowPool clone): quotes fill only if signed by the stored signer
    (slot 0x35 and mapping 0x3b); the live operations account rotates it through the factory''s updateSigner. PQ-17,
    INFORMATIONAL (re-rated from LOW), candidate on bytecode. First refuter''s wording objection fixed (the pool,
    not the router, holds ~$4); dormancy left unstated for want of a re-runnable check; second refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show ecrecover vs slot 0x35 signer with no ERC-1271; factory updateSigner via live code-less operations account lists this pool; router still authorized"
  claims: "fffb218a81718dd8a80837759363c7876296202d4de2997195a34e01a4c4050b"
related: []
---

## What happens

This Hashflow pool, LedgerPrime Pool, fills a trade only on a quote that recovers with ECDSA to its stored signer key. If that key's account moves to real code, the pool rejects its quotes; an EIP-7702 delegation keeps working. A router that sent its trades is still allowed. The pool holds about $4.

## Evidence

- The pool's [code](https://etherscan.io/address/0xaa8f3dc82022bb54f83910695c1358df8e5cede6#code) recovers each quote's signature and reverts unless it matches the stored signer.
- [A past trade](https://etherscan.io/tx/0x0d8b2a82c4415f7ae2944ff679037538762f69bfc410dafaaca1d09aac4097ff) went through a router this pool still authorizes.
- The [factory](https://etherscan.io/address/0x2a2e15bd1cc1da7f7739504b23e8b3e5c7001821#code) lets the pool's operations account, which has no code, set a new signer.

## Reviewer notes

### Mechanism

The address is a minimal clone of 0xaa8f3dc8... (unverified HashflowPool code, judged from bytecode). Both trade paths, the router-gated one (caller must be in the router mapping, slot 0x39) and the multi-quote one, reach a check that hashes the quote, recovers the signature with OpenZeppelin ECDSA (staticcall to precompile 0x01 with all gas) and reverts with 'HashflowPool: Invalid signer' unless the result equals the signer in slot 0x35 (or the same signer packed in the slot 0x3b entries, which updateSigner rewrites too). getSigner() is 0xbc9c4896..., an account without code that has never sent a transaction. updateSigner on the pool accepts only the factory (slot 0x37, 0x2a2e15bd...); it writes slot 0x35 and the ten slot 0x3b entries. The factory's updateSigner(address) loads the pools listed under msg.sender (mapping slot 2) and calls updateSigner on each; the list under the operations account 0x6a04941d... (no code, nonce 3039 or more) holds this pool. withdraw is open to the admin (0x7af30791..., nonce 102 or more) or the operations account, with no signature. The router 0x043389f3... is still authorized at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the ERC-1271 selector 0x1626ba7e is absent from the implementation code.
- Ruled out: a fixed gas amount: the recovery passes all remaining gas (GAS before STATICCALL), so the higher recovery price breaks nothing by itself.
- Ruled out: a closed path: the router that sent past trades is still authorized and the signer is set, so the signed path is open at the block; whether the router itself still runs was not read.
- Ruled out: unused implementation: the address is an initialized clone with its own signer, admin and operations; the factory lists it as its only pool. The implementation 0xaa8f3dc8... is not judged here.
- Ruled out: a direct path: withdraw lets the admin or the operations account take the pool's funds without the signer, so the notice concerns trading only.
- Ruled out: dormancy: the header's 90-day count (0 calls, the study's read) is the only activity figure; the last recovery the study's table shows (block 13,127,101) has no check I can re-run (it needs a log scan of 13 million blocks), so the card does not call the pool dormant. Nothing in the pool is switched off, so no restart is needed: the router stays authorized and the signer is set.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
