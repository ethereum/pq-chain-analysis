---
id: simpleaccount-2c2f1906-signed-shortcut-lost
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
  address: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0x68641de71cfea5a5d0d29712449ee254bb1400c2#code
  proxy_of: '0x68641de71cfea5a5d0d29712449ee254bb1400c2'
  copies: 3774
  family: 64d06ec8096a703f7c70ce05b6c2e02b
  upgradeable: 'yes'
  admin: '0xa3e2240fce3029e691471c785e06ed6e1ad52955'
value:
  usd: 2595
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000068641de71cfea5a5d0d29712449ee254bb1400c2'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - notes
- id: ep
  call: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the EntryPoint the wallet trusts
  for:
  - notes
- id: recover
  source: '0x68641de71cfea5a5d0d29712449ee254bb1400c2'
  file: contracts/samples/SimpleAccount.sol
  lines:
  - 105
  - 111
  has: if (owner != ECDSA.recover(hash, userOp.signature))
  says: a user operation passes only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: no1271
  selector: '0x68641de71cfea5a5d0d29712449ee254bb1400c2'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: exec-src
  source: '0x68641de71cfea5a5d0d29712449ee254bb1400c2'
  file: contracts/samples/SimpleAccount.sol
  lines:
  - 100
  - 102
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch accept the EntryPoint or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-src
  source: '0x68641de71cfea5a5d0d29712449ee254bb1400c2'
  file: contracts/samples/SimpleAccount.sol
  lines:
  - 145
  - 148
  has: _onlyOwner();
  says: an upgrade needs the owner or the wallet itself as caller
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  fn: owner()(address)
  is: '0xa3e2240fce3029e691471c785e06ed6e1ad52955'
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0xa3e2240fce3029e691471c785e06ed6e1ad52955'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xa3e2240fce3029e691471c785e06ed6e1ad52955'
  is: 0
  says: the owner has nonce 0
  for:
  - notes
- id: exec-owner
  call: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  data: '0xb61d27f6000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0xa3e2240fce3029e691471c785e06ed6e1ad52955'
  is: 0x
  says: the owner can call execute directly and move the wallet's USDC
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  data: '0xb61d27f6000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044a9059cbb000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  data: '0x4f1ef28600000000000000000000000068641de71cfea5a5d0d29712449ee254bb1400c200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa3e2240fce3029e691471c785e06ed6e1ad52955'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  data: '0x4f1ef28600000000000000000000000068641de71cfea5a5d0d29712449ee254bb1400c200000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - evidence-2
- id: init
  call: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0xf92ee8a9'
  says: initialize cannot set another owner
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2c2f1906886acc06fe4efac89169bc216315457d'
  is: '2596006888'
  says: the wallet holds 2,596.006888 USDC
  for:
  - evidence-3
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c2f1906886acc06fe4efac89169bc216315457d'
  is: '0'
  says: the wallet holds no ETH
  for:
  - notes
- id: deposit
  call: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  fn: getDeposit()(uint256)
  is: '0'
  says: the wallet has no deposit at the EntryPoint
  for:
  - notes
- id: aa-nonce
  call: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  fn: getNonce()(uint256)
  is: '29'
  says: the wallet's key-0 user operation nonce is 29
  for:
  - evidence-3
- id: aa-nonce-before
  call: '0x2c2f1906886acc06fe4efac89169bc216315457d'
  fn: getNonce()(uint256)
  at: 24807456
  is: '28'
  says: the key-0 nonce was 28 one block before that bundle
  for:
  - evidence-3
- id: op-tx
  tx: '0x426e4cca10952b6873589ebf64951bd536e3cce55738eae8087ffe404b14e869'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a bundle sent to the EntryPoint succeeded
  for:
  - evidence-3
- id: op-log
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x3db4e54ecbfe92a78152133ab4943f430a4e873c28b0fd7522c16717c72fbef6'
  - '0x0000000000000000000000002c2f1906886acc06fe4efac89169bc216315457d'
  from: 24807457
  to: 24807457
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
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-2c2f1906, the row's refuter
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-03
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-4337 SimpleAccount proxy (3,774 addresses), filed under signed-shortcut-lost: anything a
    user operation does, the owner 0xa3e2...2955 (no code) can do directly via execute/executeBatch or owner-only
    calls, so the signed route is a shortcut and the key is not upgrade-only. 2,596.01 USDC; last user operation
    found at 24,807,457. LOW -> INFORMATIONAL PQ-19, liveness, users. Refuter agreed with no objection.'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "6efc89aa72c3b3a75ed333072bb03958e4a3d535ee5e692770db66d61df830cf"
related: []
---

## What happens

This SimpleAccount runs user operations signed with ECDSA by its owner; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0x68641de71cfea5a5d0d29712449ee254bb1400c2#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0x68641de71cfea5a5d0d29712449ee254bb1400c2#code) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the wallet.
- The wallet holds 2,596.01 USDC; its last user operation found ran in a [bundle](https://etherscan.io/tx/0x426e4cca10952b6873589ebf64951bd536e3cce55738eae8087ffe404b14e869) at block 24,807,457.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0x68641de71cfea5a5d0d29712449ee254bb1400c2 (EntryPoint 0x0000000071727de22e5e9d8baf0edac6f37da032). validateUserOp (BaseAccount, lines 35-44) calls _validateSignature (SimpleAccount, lines 105-111), which compares the stored owner with ECDSA.recover of the user operation hash; OpenZeppelin's recover calls ecrecover with no code check and no fixed gas. owner is written only by initialize (lines 90-97), which reverts as already initialized. execute and executeBatch (lines 58-82) accept the EntryPoint or a direct call from the owner (line 101), and _authorizeUpgrade (lines 145-148) lets the owner, or the wallet itself, upgrade through upgradeToAndCall. An owner whose account takes real code no longer passes _validateSignature, but its own code can still call execute, executeBatch, withdrawDepositTo and upgradeToAndCall, so it keeps every act and loses only the signed user-operation route. The wallet's key-0 nonce went from 28 to 29 at block 24,807,457 and is 29 at the study's block.

### Checks

- Header facts: this address alone, at block 26,438,999; 3,774 addresses run this code.
- Ruled out: the row's upgrade-only signer issue: the owner keeps every act by direct call (execute, executeBatch, upgradeToAndCall), so this is a lost signed shortcut, not a key the wallet refuses until an upgrade.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature selector, and _validateSignature asks no account.
- Ruled out: a setter for the owner: none; initialize reverts with InvalidInitialization at the block.
- Ruled out: a break with nobody migrating: recovery gets no fixed gas; the family replay 0xe1e8fa78388562ae73482d0d65741e8237c1b57acb961be299fede225adcc94a (another copy's bundle) succeeds under EIP-8151 and with a delegated signer and fails only with real code at the signer.
- Ruled out: an unused copy: the wallet holds 2,596.01 USDC and ran 29 key-0 user operations, the last found at block 24,807,457.
- Ruled out: the family: 3,774 addresses run this code, each its own wallet with its own owner; this is the family's richest. Copy 0x17162489643970027c6c8a91015ef752b30eb7f3 has its own card with the same answer.
- Ruled out: the old card for this address (LOW) is this row; the rating becomes INFORMATIONAL under the migration-notice rule.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-03: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
