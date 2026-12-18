---
id: contract-0de51ccb-rotate-signer-before-migrating
format: 2
title: Signed swaps and pool withdrawals stop if the admin signer takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the admin signer's account takes real code; the owner can replace that key with setAdmin.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0de51ccb5d3faf0bad9c10febefc373db1171218'
  code: bytecode
  code_url: https://etherscan.io/address/0x0de51ccb5d3faf0bad9c10febefc373db1171218#code
  proxy_of: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  copies: 3
  family: 41f3b8e28e96cea682fde1854067edce
  upgradeable: 'yes'
  admin: '0xb5c7d604a8e4a56a2d29bc64873a8b7f148311be'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the admin signer with setAdmin before that key's account moves to real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: match
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 611ca6565b5060fc549091506001600160a01b038083169116146115e157
  says: the recovered address is compared with storage slot 0xfc and the call reverts if they differ
  for:
  - evidence-1
  - justification
  - what
- id: msg
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 546f6b656e4875623a20696e76616c6964207369676e6174757265
  says: 'the code holds the revert text ''TokenHub: invalid signature'''
  for:
  - evidence-1
- id: tag-remove
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 72656d6f76654c697175696469747946726f6d506f6f6c
  says: one signed message is tagged removeLiquidityFromPool
  for:
  - what
- id: tag-swap
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 6a065786563757465537761760ac1b
  says: another signed message is tagged executeSwap
  for:
  - what
- id: no-1271
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - what
- id: no-1271-legacy
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: admin-slot
  storage: '0x0de51ccb5d3faf0bad9c10febefc373db1171218'
  slot: '0xfc'
  is: '0x000000000000000000000000e9f96d7732b62762a3951ddaa0fa6d715f6a7de0'
  says: slot 0xfc of the proxy holds the admin signer
  for:
  - what
- id: admin
  call: '0x0de51ccb5d3faf0bad9c10febefc373db1171218'
  fn: admin()(address)
  is: '0xe9f96d7732b62762a3951ddaa0fa6d715f6a7de0'
  says: the admin signer at the block
  for:
  - notes
- id: admin-code
  code: '0xe9f96d7732b62762a3951ddaa0fa6d715f6a7de0'
  is: empty
  says: 'the admin signer''s account has no code: an ECDSA key controls it'
  for:
  - what
- id: admin-nonce
  nonce: '0xe9f96d7732b62762a3951ddaa0fa6d715f6a7de0'
  is: 0
  says: the admin key has never sent a transaction
  for:
  - notes
- id: setter
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 5b610b76611400565b6001600160a01b038116610bcc5760405162461bcd60e51b815260206004820152601760248201527f546f6b656e4875623a20696e76616c69642061646d696e000000000000000000604482015260640161063f565b60fc80
  says: setAdmin's body runs the owner check at 0x1400, refuses the zero address and writes slot 0xfc
  for:
  - action
  - evidence-2
  - justification
- id: owner-guard
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 5b6033546001600160a01b0316331461098b
  says: the check at 0x1400 requires the caller to be the owner in slot 0x33
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x0de51ccb5d3faf0bad9c10febefc373db1171218'
  fn: owner()(address)
  is: '0xb5c7d604a8e4a56a2d29bc64873a8b7f148311be'
  says: the owner at the block
  for:
  - action
  - justification
- id: owner-nonce
  nonce: '0xb5c7d604a8e4a56a2d29bc64873a8b7f148311be'
  min: 45
  says: the owner is a live key that has sent transactions
  for:
  - action
  - justification
- id: paused
  call: '0x0de51ccb5d3faf0bad9c10febefc373db1171218'
  fn: paused()(bool)
  is: false
  says: the contract is not paused at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0de51ccb5d3faf0bad9c10febefc373db1171218'
  is: 0
  says: the proxy holds no ETH at the block
  for:
  - what
- id: pool-weth
  call: '0x0de51ccb5d3faf0bad9c10febefc373db1171218'
  fn: tokenPool(address)(bool)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  is: false
  says: WETH has no enabled pool
  for:
  - what
- id: pool-usdc
  call: '0x0de51ccb5d3faf0bad9c10febefc373db1171218'
  fn: tokenPool(address)(bool)
  args:
  - '0xA0b86991c6218b36c1d19D4a2e9Eb0cE3606eB48'
  is: false
  says: USDC has no enabled pool
  for:
  - what
- id: pool-usdt
  call: '0x0de51ccb5d3faf0bad9c10febefc373db1171218'
  fn: tokenPool(address)(bool)
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  is: false
  says: USDT has no enabled pool
  for:
  - what
- id: pool-dai
  call: '0x0de51ccb5d3faf0bad9c10febefc373db1171218'
  fn: tokenPool(address)(bool)
  args:
  - '0x6B175474E89094C44Da98b954EedeAC495271d0F'
  is: false
  says: DAI has no enabled pool
  for:
  - what
- id: guard-remove
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 5b6001600160a01b038616600090815260fd602052604090205460ff1661076c57
  says: removeLiquidityFromPool reverts unless the token's flag in mapping slot 0xfd is set
  for:
  - what
- id: guard-initiate
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 5b6001600160a01b038816600090815260fd602052604090205460ff16610de757
  says: initiateSwap reverts unless the token's flag in mapping slot 0xfd is set
  for:
  - what
- id: pool-setter
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 5b611035611400565b6001600160a01b038116600081815260fd6020526040808220805460ff19166001179055517f56e5a62f725caa0c9fcc098148cce704f45c2b887d896393f61fea621f4497a09190a25056
  says: the body at 0x102d runs the owner check at 0x1400, sets the token's flag in slot 0xfd and emits 0x56e5a62f
  for:
  - what
- id: pool-setter-dispatch
  bytecode: '0x3d8e4812bb874c5ad05038034f52121d0abf80af'
  has: 5b34801561040157600080fd5b506101ee610410366004612021565b61102d56
  says: selector 0xc30a0601 (dispatched to 0x3f5) runs the pool-enabling body at 0x102d
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0de51ccb, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3/justification: no token has a pool (slot 0xfd), so every signed path reverts today; the
    card must say the paths are dormant and that the owner can reopen them with 0xc30a0601 (enable a pool); path-closed:
    dormancy with a live owner who can reopen is not stated, as the rules require for a dormant notice (the card
    was edited after this answer)'
- who: reader-39, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy to unverified implementation 0x3d8e48 (bytecode): swaps and pool withdrawals need an ECDSA
    signature of the stored admin key; the live owner can replace it with setAdmin. Refuter objected that the paths
    are dormant: corrected by the reader to say WETH, USDC, USDT and DAI have no pool until the owner adds one (0xc30a0601),
    with guard and setter checks; whether any other token has a pool stays a question. Candidate. PQ-17, INFORMATIONAL.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Proxy to unverified implementation 0x3d8e48 (bytecode): swaps and pool withdrawals need an ECDSA signature of the stored admin key; the live owner can replace it with setAdmin. Refuter objected tha..."
  claims: "3a0a2d73a749a1bb83640f3f28892a9053878113531c0004c9ca4d48e2928f86"
related: []
---

## What happens

Swaps and pool withdrawals need a signature of one admin key, recovered with ECDSA and compared with the stored admin. If that key's account takes real code, the signatures fail; an EIP-7702 delegation keeps working. It holds no ETH. WETH, USDC, USDT and DAI lack a pool until the owner adds one.

## Evidence

- The [code](https://etherscan.io/address/0x3d8e4812bb874c5ad05038034f52121d0abf80af#code) recovers the signer with ECDSA and reverts with "invalid signature" unless it is the stored admin.
- The [code](https://etherscan.io/address/0x3d8e4812bb874c5ad05038034f52121d0abf80af#code) lets the owner set a new admin through setAdmin.

## Reviewer notes

### Mechanism

Unverified implementation behind an EIP-1967 UUPS proxy; read from the disassembly. Two signed entry points (selectors 0x44c1c845 and 0xa08e979b) check the pool flag of the token (slot 0xfd mapping, also read by tokenPool), the deadline, build a message tagged removeLiquidityFromPool or executeSwap with token, chain id (slot 0xfb) and nonce, apply the eth_sign prefix, and call an internal check at 0x162c: OpenZeppelin tryRecover (STATICCALL to precompile 1 with all gas, 0x1e05-0x1e1b), then compare the result with slot 0xfc (admin) and revert 'TokenHub: invalid signature' if it differs. There is no ERC-1271 branch. setAdmin (0x704b6c02 -> 0x0b6e) runs the onlyOwner check at 0x1400 (slot 0x33 == CALLER), refuses the zero address and writes slot 0xfc. The owner is an EOA with 45 transactions; the admin is an EOA that has never sent a transaction. The recovery forwards all gas, so no fixed gas amount breaks under the change.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the code.
- Ruled out: a fixed gas amount to the precompile: the STATICCALL at 0x1e1b passes GAS (all remaining gas).
- Ruled out: an unused implementation: the proxy itself is initialized, with owner 0xb5c7d604a8e4a56a2d29bc64873a8b7f148311be and admin 0xe9f96d7732b62762a3951ddaa0fa6d715f6a7de0 set in its own storage.
- Ruled out: a direct path for users: the token-out paths of swaps and withdrawals need the admin signature; only the owner moves funds out directly (removeTokens, withdrawNative).
- Ruled out: USDT, USDC, WETH and DAI have no enabled pool at the block (tokenPool returns false).

### Questions

- Which tokens have an enabled pool at block 26438999? Only PoolCreated and pool pause/unpause logs of the proxy show it; if none is enabled, the signed path is dormant until the owner calls createPool.
- Who holds the admin key 0xe9f96d7732b62762a3951ddaa0fa6d715f6a7de0 (it has never sent a transaction), and which team runs this contract? Nothing verified names it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
