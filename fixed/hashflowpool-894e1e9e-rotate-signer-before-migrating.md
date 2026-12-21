---
id: hashflowpool-894e1e9e-rotate-signer-before-migrating
format: 2
title: Dormant pool stops vouching for its signer if that key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves to real code; the operations account can replace it first. Trades
  are already closed.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  name: HashflowPool
  code: verified
  code_url: https://etherscan.io/address/0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46#code
  copies: 4
  family: bee9228a3ec095b0661035d7ffc9b718
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer with updateSigner from the operations account before the signer's account moves to real
  code.
evidence_level: source
checks:
- id: rec1271
  source: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  file: src/HashflowPool.sol
  line: 260
  has: if (hash.recover(signature) == signerConfiguration.signer) {
  says: isValidSignature recovers with ECDSA and compares with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: magic
  source: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  file: src/HashflowPool.sol
  lines:
  - 254
  - 263
  has: magicValue = 0x1626ba7e;
  says: the ERC-1271 magic value is returned only on a match
  for:
  - evidence-1
  - what
- id: signer
  call: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  fn: signerConfiguration()(address,bool)
  is:
  - '0xfdfae719efc107b19ab303d593c227d4090bf4fb'
  - true
  says: one signer key is stored and the pool is enabled
  for:
  - what
- id: signercode
  code: '0xfdfae719efc107b19ab303d593c227d4090bf4fb'
  is: empty
  says: the signer has no code at the block
  for:
  - what
- id: routercall
  call: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  fn: router()(address)
  is: '0x0000000000000000000000000000000000000001'
  says: the router is address 0x1, the ecrecover precompile, which never sends a call
  for:
  - evidence-2
  - justification
  - what
- id: routerguard
  source: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  file: src/HashflowPool.sol
  line: 81
  has: require(_msgSender() == router, "HashflowPool::authorizedRouter Sender must be Router.");
  says: router-gated functions accept only the router as caller
  for:
  - evidence-2
  - what
- id: routerset
  source: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  file: src/HashflowPool.sol
  lines:
  - 51
  - 72
  has: router = _router;
  says: the router is set in initialize
  for:
  - evidence-2
- id: initdone
  call: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  fn: initialize(string,address,address,address)()
  args:
  - x
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000002'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot run again, so the router cannot be reset
  for:
  - evidence-2
  - what
- id: ethbal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  is: 0
  says: the pool holds no ETH
  for:
  - what
- id: updsig
  source: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  file: src/HashflowPool.sol
  lines:
  - 327
  - 336
  has: function updateSigner(address newSigner) external override authorizedOperations {
  says: updateSigner replaces the signer and is callable by operations
  for:
  - action
  - evidence-3
  - justification
- id: opsguard
  source: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  file: src/HashflowPool.sol
  line: 76
  has: require(_msgSender() == operations,
  says: operations-gated functions accept only the operations account
  for:
  - action
  - evidence-3
  - whose
- id: ops
  call: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  fn: operations()(address)
  is: '0xadc048a05bf29e3862b794bead497b5215ebee49'
  says: the operations account at the block
  for:
  - action
  - evidence-3
  - justification
- id: opscode
  nonce: '0xadc048a05bf29e3862b794bead497b5215ebee49'
  min: 85
  says: the operations account has sent transactions, so its key is live
  for:
  - action
  - evidence-3
- id: removeliq
  source: '0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46'
  file: src/HashflowPool.sol
  lines:
  - 294
  - 311
  has: _transferFromPool(token, _recipient, amount);
  says: removeLiquidity, operations-only, moves the pool's funds without a signature
  for:
  - evidence-2
  - whose
- id: opsempty
  code: '0xadc048a05bf29e3862b794bead497b5215ebee49'
  is: empty
  says: the operations account has no code at the block
  for:
  - action
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-894e1e9e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: HashflowPool (verified): trading is closed for good (router set to 0x1 by initialize, no setter),
    so the only signed path left is the ERC-1271 isValidSignature answer, which compares against the stored ECDSA
    signer; it stops if that key takes real code. The live operations account can replace it with updateSigner first.
    Holds no ETH, WETH or USDC. PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HashflowPool (verified): trading is closed for good (router set to 0x1 by initialize, no setter), so the only signed path left is the ERC-1271 isValidSignature answer, which compares against the st..."
  claims: "1b489cf9b0b46e80e3942df4876f8b71f722f788208a58beccdd30151c94d970"
related: []
---

## What happens

The pool vouches for signatures (ERC-1271) by recovering them with ECDSA and comparing them with one stored signer key. A signer account with real code stops counting; an EIP-7702 delegation still works. It is dormant: it holds no ETH, and trades need a router set to address 0x1, which never calls.

## Evidence

- [isValidSignature](https://etherscan.io/address/0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46#code) recovers the signature and answers yes only when it matches the stored signer.
- [router()](https://etherscan.io/address/0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46#readContract) returns address 0x1, set once at initialization, so every trade reverts; operations can still withdraw directly.
- [updateSigner](https://etherscan.io/address/0x894e1e9e6d7bb1ee3db8d2f220f8930ef6a58c46#code) lets the operations account, which has no code, replace the signer.

## Reviewer notes

### Mechanism

isValidSignature (HashflowPool.sol, lines 254-263) recovers the signature with OpenZeppelin ECDSA and returns 0x1626ba7e only if it equals signerConfiguration.signer (0xfdfae719..., an account without code, nonce 168). The trade functions tradeRFQT, tradeRFQM, tradeXChainRFQT, tradeXChainRFQM and fillXChain, and killswitchOperations, are all authorizedRouter (line 81). router() is 0x0000...0001, the ecrecover precompile, which never sends a call; router is written only in initialize (line 72), and initialize reverts because the contract is already initialized. So the router-gated trade paths are closed for good, and the enabled flag (true at the block, slot 2) can never be changed. The only signed path left is the pool's ERC-1271 answer, which an outside contract (for example an order protocol the operations account approves with approveToken) would ask before moving the pool's tokens. updateSigner (lines 327-336) is authorizedOperations (line 76); operations() is 0xadc048a0..., an account without code, nonce 85, so a live key can replace the signer. removeLiquidity (lines 294-311) lets operations withdraw any token without a signature, since enabled stays true. The pool holds 0 ETH and no priced tokens at the block. Its immutable _WETH is 0x82af4944..., which has no code on mainnet.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with code: isValidSignature and the trade functions call ECDSA.recover only (lines 98, 130, 164, 213, 260).
- Ruled out: reopening the trade paths: router is assigned only at line 72 in initialize; initialize reverts with 'Initializable: contract is already initialized'; no setter for router exists in the source; killswitchOperations is router-only, so nobody can change the enabled flag either.
- Ruled out: a direct path without the signature: removeLiquidity lets operations take the pool's funds out without the signer, so the notice is scoped to the pool's ERC-1271 answer; trades were already unreachable.
- Ruled out: a rated issue: no fixed gas amount; recovery goes through OpenZeppelin ECDSA with all gas.
- Ruled out: copies: the dossier lists none, although the old row counted 4 addresses running this code; I could not enumerate them without wide reads, so whether a copy is in use with a working router is not settled here.
- Ruled out: who relies on the ERC-1271 answer: the spenders this pool approved are known only from logs, which I could not read; the card names no relying party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
