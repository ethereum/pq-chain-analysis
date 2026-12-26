---
id: simpleaccount-c30f1d13-signed-shortcut-lost
format: 2
title: SimpleAccount owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code
  proxy_of: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  copies: 15
  family: a69eaf4d635c7c80d967e2807418b182
  upgradeable: 'yes'
  admin: '0x71b68031ad41fb8ada675c96523ca9310772be74'
value:
  usd: 33
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner's account takes real code, fund the owner for gas (say by a user operation) so it can call
  execute, or upgrade the logic.
evidence_level: source
checks:
- id: impl
  storage: '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000074fcf00553d3699d845b616d5a9bf5256c984299'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - notes
- id: ep
  call: '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet trusts EntryPoint v0.6
  for:
  - notes
- id: recover
  source: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 93
  - 99
  has: if (owner != hash.recover(userOp.signature))
  says: a user operation passes only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: exec-src
  source: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 88
  - 90
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch accept the EntryPoint or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-src
  source: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  file: lib/account-abstraction/contracts/samples/SimpleAccount.sol
  lines:
  - 133
  - 136
  has: _onlyOwner();
  says: an upgrade needs the owner or the wallet itself as caller
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  fn: owner()(address)
  is: '0x71b68031ad41fb8ada675c96523ca9310772be74'
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x71b68031ad41fb8ada675c96523ca9310772be74'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
  - whose
- id: owner-nonce
  nonce: '0x71b68031ad41fb8ada675c96523ca9310772be74'
  is: 0
  says: 'the owner has nonce 0: it has only signed user operations'
  for:
  - action
- id: exec-owner
  call: '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  data: '0xb61d27f600000000000000000000000071b68031ad41fb8ada675c96523ca9310772be74000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x71b68031ad41fb8ada675c96523ca9310772be74'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  data: '0xb61d27f600000000000000000000000071b68031ad41fb8ada675c96523ca9310772be74000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  data: '0x3659cfe600000000000000000000000074fcf00553d3699d845b616d5a9bf5256c984299'
  from: '0x71b68031ad41fb8ada675c96523ca9310772be74'
  is: 0x
  says: the owner can call upgradeTo directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  data: '0x3659cfe600000000000000000000000074fcf00553d3699d845b616d5a9bf5256c984299'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - evidence-2
- id: init
  call: '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another owner
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  is: '18111375881316850'
  says: the wallet holds 0.0181 ETH
  for:
  - evidence-3
  - whose
- id: deposit
  call: '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  fn: getDeposit()(uint256)
  is: '36622782429810362'
  says: the wallet has 0.0366 ETH deposited at the EntryPoint
  for:
  - evidence-3
- id: aa-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  - 0
  is: '2'
  says: the wallet's key-0 user operation nonce is 2 at the block
  for:
  - evidence-3
  - what
- id: aa-nonce-after
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xc30f1d138a6d51b1b23e5ef086a2f18e12156730'
  - 0
  at: 19393169
  is: '2'
  says: 'it was already 2 right after block 19,393,168: no key-0 user operation since'
  for:
  - what
- id: op-tx
  tx: '0x3a2645fb03cca715347cc94a767d10ddefab9797e380d39eac0b7eb1fae6cdd7'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the bundle of 2024-03-08 sent to the EntryPoint succeeded
  for:
  - evidence-3
  - what
- id: op-log
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x15ea1cce35cb016a503bfd54e2b84f26efd995b163483a45f310f3c16e9a69a2'
  - '0x000000000000000000000000c30f1d138a6d51b1b23e5ef086a2f18e12156730'
  from: 19393168
  to: 19393168
  count: 1
  says: in that bundle the EntryPoint ran a user operation of this wallet
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: owner-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x71b68031ad41fb8ada675c96523ca9310772be74'
  is: '0'
  says: the owner holds no ETH to pay gas for a direct execute
  for:
  - action
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-c30f1d13, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: the owner 0x71b68031…be74 holds 0 ETH and has nonce 0, so it cannot send a direct execute
    today and, once its account has code, cannot reach the wallet''s ETH without user operations. The action should
    read: ''Before the owner''s account takes real code, send the owner ETH for gas (for instance by a user operation
    from this wallet) so it can call execute directly, or upgrade to logic with another signer.'' Back it with owner-eth
    (Multicall3 getEthBalance(0x71b6…) is 0) and owner-nonce (0). (the card was edited after this answer)'
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SimpleAccount (EntryPoint v0.6; 15 copies, richest 0x078bf499 has its own row): user operations
    need ECDSA by the owner, no ERC-1271; the owner can call execute directly; dormant since 2024-03-08 but holds
    0.0181 ETH plus 0.0366 ETH deposit. LOW -> INFORMATIONAL PQ-19, liveness. Refuter''s action fix (the owner has
    no ETH for gas: fund it first) applied by the reader with its checks; resubmitted ACCEPTED.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "91870cc9d38a8802c25d80ef3fd791059f3e5d3894aa21422f8e7a0ffb66d510"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "7bee430670d68572bfcaae820ba4cd92ddb3ad1d462f05a1348f45ccd46bd223"
related: []
---

## What happens

This SimpleAccount runs user operations that its owner signs with ECDSA; the owner can also call execute directly. Its last operation found ran on 2024-03-08. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the wallet.
- The wallet holds 0.0181 ETH plus 0.0366 ETH deposited at the EntryPoint; its last user operation found ran in a [bundle](https://etherscan.io/tx/0x3a2645fb03cca715347cc94a767d10ddefab9797e380d39eac0b7eb1fae6cdd7).

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0x74fc...4299 (EntryPoint v0.6 0x5ff1...2789). validateUserOp (BaseAccount) calls _validateSignature (SimpleAccount.sol lines 93-99), which compares the stored owner with ECDSA recover of the eth-signed user operation hash; OpenZeppelin's recover calls ecrecover with no code check and no fixed gas amount. owner is written only by initialize (lines 78-85), which reverts as already initialized. execute and executeBatch (lines 57-71) accept the EntryPoint or a direct call from the owner (line 89); _authorizeUpgrade (lines 133-136) lets the owner, or the wallet itself, upgrade; withdrawDepositTo is owner-only too. The owner 0x71b6...be74 is a plain address with nonce 0: it has only signed user operations. Two user operations ran, both in March 2024: 0x6c26...a688 at block 19,393,149 and 0x3a26...cdd7 at block 19,393,168 (2024-03-08); the key-0 nonce is 2 just after and still 2 at the block. An owner whose account takes real code no longer recovers, so user operations stop; it can still call execute, executeBatch, withdrawDepositTo and upgradeTo from its account.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector, and _validateSignature asks no account.
- Ruled out: a setter for the owner: none; initialize reverts as already initialized at the block.
- Ruled out: a stored-key rotation notice: the owner keeps every act by direct call (execute, executeBatch, withdrawDepositTo, upgradeTo), so this is a lost signed shortcut, not a key the wallet refuses.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas amount; the family replay 0x3f07745a07891894a3c58c48371eadc1f289ea5d5d4d0ac5d5653eabd2b1b990 (another copy's bundle, signer 0x4850...a58b) succeeds under EIP-8151 and with a delegated signer, and fails only with real code at the signer.
- Ruled out: an unused copy: the wallet holds 0.0181 ETH and 0.0366 ETH at the EntryPoint, its owner's money; it is dormant (last user operation found 2024-03-08), and its owner can use it any time.
- Ruled out: the family: 15 addresses run this code, each its own wallet with its own owner; the richest, 0x078bf499222bfcbbfb50ebb191270a9bac93ce44, is its own row.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
