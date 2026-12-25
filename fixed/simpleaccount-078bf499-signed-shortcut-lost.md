---
id: simpleaccount-078bf499-signed-shortcut-lost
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
  address: '0x078bf499222bfcbbfb50ebb191270a9bac93ce44'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code
  proxy_of: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  copies: 14
  family: a69eaf4d635c7c80d967e2807418b182
  upgradeable: 'yes'
  admin: '0x4850f18b6295bf28d9e48ace95587aa08083a58b'
value:
  usd: 189
  whose: users
  basis: held
activity:
  txs_90d: 1024
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x078bf499222bfcbbfb50ebb191270a9bac93ce44'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000074fcf00553d3699d845b616d5a9bf5256c984299'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - notes
- id: ep
  call: '0x078bf499222bfcbbfb50ebb191270a9bac93ce44'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the EntryPoint the wallet trusts is v0.6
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
- id: validate
  source: '0x74fcf00553d3699d845b616d5a9bf5256c984299'
  file: lib/account-abstraction/contracts/core/BaseAccount.sol
  lines:
  - 42
  - 46
  has: validationData = _validateSignature(userOp, userOpHash);
  says: validateUserOp checks the signature through _validateSignature
  for:
  - evidence-1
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
  call: '0x078bf499222bfcbbfb50ebb191270a9bac93ce44'
  fn: owner()(address)
  is: '0x4850f18b6295bf28d9e48ace95587aa08083a58b'
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x4850f18b6295bf28d9e48ace95587aa08083a58b'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x4850f18b6295bf28d9e48ace95587aa08083a58b'
  is: 0
  says: the owner has nonce 0
  for:
  - notes
- id: exec-owner
  call: '0x078bf499222bfcbbfb50ebb191270a9bac93ce44'
  data: '0xb61d27f60000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x4850f18b6295bf28d9e48ace95587aa08083a58b'
  is: 0x
  says: the owner can call execute directly and move the wallet's DAI
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x078bf499222bfcbbfb50ebb191270a9bac93ce44'
  data: '0xb61d27f60000000000000000000000006b175474e89094c44da98b954eedeac495271d0f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0x078bf499222bfcbbfb50ebb191270a9bac93ce44'
  data: '0x4f1ef28600000000000000000000000074fcf00553d3699d845b616d5a9bf5256c98429900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4850f18b6295bf28d9e48ace95587aa08083a58b'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x078bf499222bfcbbfb50ebb191270a9bac93ce44'
  data: '0x4f1ef28600000000000000000000000074fcf00553d3699d845b616d5a9bf5256c98429900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - evidence-2
- id: init
  call: '0x078bf499222bfcbbfb50ebb191270a9bac93ce44'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another owner
  for:
  - notes
- id: dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x078bf499222bfcbbfb50ebb191270a9bac93ce44'
  is: '98633417640000000000'
  says: the wallet holds 98.63 DAI
  for:
  - evidence-3
  - whose
- id: op-tx
  tx: '0xa634b19cfc14785e610fb86df168be8b6349d503a7c8b72d9d748a4565b0b204'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a bundle sent to EntryPoint v0.6 succeeded
  for:
  - evidence-3
- id: op-log
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x50e9e15e7d7bc5ffbcce2aac8539d666753601ff4396b6cbb02eac3e28b0dcf4'
  - '0x000000000000000000000000078bf499222bfcbbfb50ebb191270a9bac93ce44'
  from: 26437599
  to: 26437599
  count: 1
  says: in that bundle the EntryPoint ran a user operation of this wallet
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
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
- who: r-078bf499, the row's refuter
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-05
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SimpleAccount (14 addresses), re-filed as signed-shortcut-lost: user operations need the owner''s
    ECDSA signature (no ERC-1271), but the owner can call execute and upgrade directly; 98.63 DAI (users); in active
    use. LOW -> INFORMATIONAL PQ-19, liveness. Refuter agreed with no objection.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "3097e30ce15eb378a9849f1ace6eae6aa15f1375d6df7cd1b7b6d93bbce81b4b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "bbb2cceaacedce0177658d8d44a1d9092daa520eb9a8de5e5586bd2b40439959"
related: []
---

## What happens

This SimpleAccount runs user operations signed with ECDSA by its owner; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0x74fcf00553d3699d845b616d5a9bf5256c984299#code) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the wallet.
- The wallet holds 98.63 DAI; its last user operation found ran in a [bundle](https://etherscan.io/tx/0xa634b19cfc14785e610fb86df168be8b6349d503a7c8b72d9d748a4565b0b204) at block 26,437,599.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0x74fcf00553d3699d845b616d5a9bf5256c984299 (EntryPoint v0.6 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789). validateUserOp (BaseAccount, lines 42-46) calls _validateSignature (SimpleAccount, lines 93-99), which compares the stored owner with ECDSA.recover of the eth-signed user operation hash; OpenZeppelin's recover calls ecrecover with no code check and no fixed gas. owner is written only by initialize (lines 78-85), which reverts as already initialized. execute and executeBatch (lines 57-71) accept the EntryPoint or a direct call from the owner (line 89), and _authorizeUpgrade (lines 133-136) lets the owner, or the wallet itself, upgrade through upgradeToAndCall. The owner 0x4850...a58b has no code and nonce 0: it signs user operations only, but as a plain address it can send a transaction itself. An owner whose account takes real code no longer passes _validateSignature, but it keeps execute, executeBatch and upgradeToAndCall by direct call, so only the signed route is lost. An EIP-7702 delegation at the owner still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 14 addresses run this code.
- Ruled out: the row's upgrade-only signer issue: the owner keeps every act by direct call (execute, executeBatch, upgradeToAndCall), so this is a lost signed shortcut, not a key the wallet refuses until an upgrade.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector, and _validateSignature asks no account.
- Ruled out: a setter for the owner: none; initialize reverts as already initialized at the block.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas; the family replay 0x3f07745a07891894a3c58c48371eadc1f289ea5d5d4d0ac5d5653eabd2b1b990 (signer 0x4850...a58b) succeeds under EIP-8151 and with a delegated signer, and fails only with real code at the signer.
- Ruled out: an unused copy: the wallet holds 98.63 DAI and 0.0032 ETH, and its last user operation found is at block 26,437,599 (the study counts 1,024 transactions calling it in the 90 days to the block).
- Ruled out: the family: 14 other addresses run this code, each its own wallet; this is the family's richest, and a wallet is rated as one wallet.
- Ruled out: the old card for this address (LOW) is this row; the rating becomes INFORMATIONAL under the migration-notice rule.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-05: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
