---
id: cobakpool-5b4d9a71-rotate-signer-before-migrating
format: 2
title: Ticket pools stop selling if their signer's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the admin can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  name: CobakPool
  code: verified
  code_url: https://etherscan.io/address/0x5b4d9a7137e64c679fa75da62fec961bf0a2683a#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 174
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  file: CobakPool.sol
  line: 104
  has: return ecrecover(messageHash, v, r, s) == _signer;
  says: the signature is recovered with ecrecover and compared with the signer passed in; no ERC-1271 call
  for:
  - evidence-1
  - justification
  - what
- id: buyverify
  source: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  file: CobakPool.sol
  lines:
  - 1653
  - 1661
  has: require(verify(signer, msg.sender, address(this), _poolId, _max_quantity, _signature), "invalid signature");
  says: buyTicket requires a signature by the stored signer over the pool, the buyer and the allowed quantity
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  file: CobakPool.sol
  lines:
  - 1398
  - 1400
  has: function setSigner(address _signer) external onlyRole(DEFAULT_ADMIN_ROLE) { signer = _signer;
  says: an account with the admin role replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: signer()(address)
  is: '0xb39344c12ddd69131fe6e1a620ecdc597bf743e1'
  says: the stored signer at the block
  for:
  - action
  - what
- id: signercode
  code: '0xb39344c12ddd69131fe6e1a620ecdc597bf743e1'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: signernonce
  nonce: '0xb39344c12ddd69131fe6e1a620ecdc597bf743e1'
  is: 0
  says: the signer account has sent no transaction
  for:
  - notes
- id: admin
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x90e50e7630952aeef4829bb2399dc805d0e18e7a'
  is: true
  says: this account holds the admin role that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admincode
  code: '0x90e50e7630952aeef4829bb2399dc805d0e18e7a'
  is: empty
  says: the admin account has no code
  for:
  - evidence-2
- id: adminnonce
  nonce: '0x90e50e7630952aeef4829bb2399dc805d0e18e7a'
  min: 98
  says: the admin account has sent transactions, so its key is in use
  for:
  - notes
- id: newpool
  source: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  file: CobakPool.sol
  lines:
  - 1293
  - 1327
  has: pools.push(pool);
  says: newPool, open to the pool manager role, adds a pool with a new sale window
  for:
  - what
- id: newpoolrole
  source: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  file: CobakPool.sol
  line: 1302
  has: onlyRole(POOL_MANAGER_ROLE)
  says: newPool needs the pool manager role
  for:
  - what
- id: pm
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x6077685936c8169d09204a1d97db12e41713588c38e1d29a61867d3dcee98aff'
  - '0x90e50e7630952aeef4829bb2399dc805d0e18e7a'
  is: true
  says: the admin account also holds the pool manager role
  for:
  - what
- id: poolcount
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: getPoolLength()(uint256)
  is: 14
  says: 14 pools exist at the block
  for:
  - evidence-3
  - what
- id: nopool14
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 14
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: invalid pool
  says: there is no pool 14
  for:
  - evidence-3
  - what
- id: closed0
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 0
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 0 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed1
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 1
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 1 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed2
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 2
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 2 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed3
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 3
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 3 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed4
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 4
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 4 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed5
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 5
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 5 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed6
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 6
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 6 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed7
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 7
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 7 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed8
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 8
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 8 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed9
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 9
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 9 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed10
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 10
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 10 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed11
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 11
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 11 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed12
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 12
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 12 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
- id: closed13
  call: '0x5b4d9a7137e64c679fa75da62fec961bf0a2683a'
  fn: buyTicket(uint256,uint256,bytes,uint256)()
  args:
  - 13
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  - 1
  reverts_with: pool is closed
  says: pool 13 is closed for ticket sales at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5b4d9a71, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: CobakPool (verified): buyTicket accepts only an ECDSA signature from the stored signer (no code,
    never sent a tx). Dormant: all 14 pools closed, and the admin EOA, which holds POOL_MANAGER_ROLE, can reopen
    with newPool; it also holds DEFAULT_ADMIN_ROLE and can replace the key with setSigner. Whose the 0.0963 ETH
    is stays open. PQ-17, INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CobakPool (verified): buyTicket accepts only an ECDSA signature from the stored signer (no code, never sent a tx). Dormant: all 14 pools closed, and the admin EOA, which holds POOL_MANAGER_ROLE, ca..."
  claims: "6acbedc7d4ae1769e919090b6740245fb6aa66df449b3d0fdb0e5ce20a87493a"
related: []
---

## What happens

Buyers enter a ticket pool only with an ECDSA signature from one stored signer key. If that key's account moves to real code, sales are refused until the admin replaces it; an EIP-7702 delegation keeps working. All 14 pools are closed; the pool manager can open new ones.

## Evidence

- [buyTicket](https://etherscan.io/address/0x5b4d9a7137e64c679fa75da62fec961bf0a2683a#code) requires a signature that ecrecover matches to the stored signer, with no other check for accounts with code.
- [setSigner](https://etherscan.io/address/0x5b4d9a7137e64c679fa75da62fec961bf0a2683a#code) lets the admin role, held by [this account](https://etherscan.io/address/0x90e50e7630952aeef4829bb2399dc805d0e18e7a), replace the signer.
- [buyTicket](https://etherscan.io/address/0x5b4d9a7137e64c679fa75da62fec961bf0a2683a#code) reverts with "pool is closed" for each of the 14 pools at this block.

## Reviewer notes

### Mechanism

buyTicket (lines 1653-1661) checks that the pool exists, has started and has not closed, then calls verify (lines 94-105), which hashes the contract, pool id, buyer and allowed quantity without a prefix and compares ecrecover's result with the stored signer. Under EIP-8151 a signer whose account has real code recovers nothing, so every purchase reverts. setSigner (lines 1398-1400, DEFAULT_ADMIN_ROLE) replaces the key. At the block the signer 0xb393...43e1 has no code and nonce 0; the admin 0x90e5...8e7a, an account without code that has sent 98 transactions, holds both the admin and the pool manager role. All 14 pools are past closedAt (buyTicket reverts 'pool is closed'), and no function changes a pool's window, so the signed path is dormant: newPool by a pool manager reopens it. Claims (claimReward, ownerClaim) need no signature.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: verify has none (line 104).
- Ruled out: a direct path: buyTicket is the only way to buy a ticket and always calls verify (line 1661).
- Ruled out: closed for good: newPool (lines 1293-1327) can open a new pool, and its pool manager role is held by an account that has sent transactions.
- Ruled out: the signer already having code: it has none and has sent no transaction at the block.
- Ruled out: proxies or copies: the code runs at this address alone and is not a proxy.
- Ruled out: locked funds: claimReward and ownerClaim pay out without a signature; every pool is marked owner-claimed and the ETH fee balance is zero, but whose the remaining 0.0963 ETH is was not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
