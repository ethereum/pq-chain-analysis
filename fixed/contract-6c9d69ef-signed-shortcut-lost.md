---
id: contract-6c9d69ef-signed-shortcut-lost
format: 2
title: Smart account's owner loses relayed operations once it moves to real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb'
  code: bytecode
  code_url: https://etherscan.io/address/0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb#code
  proxy_of: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa3ec71165344e9c0f7e0179bb24ddbb336b7f593'
value:
  usd: 111
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the owner moves to real code, upgrade this account to logic that asks a contract owner by ERC-1271,
  or call it directly.
evidence_level: bytecode
checks:
- id: owner
  call: '0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb'
  fn: owner()(address)
  is: '0xa3ec71165344e9c0f7e0179bb24ddbb336b7f593'
  says: the account's stored owner key
  for:
  - what
  - whose
- id: ownernonce
  nonce: '0xa3ec71165344e9c0f7e0179bb24ddbb336b7f593'
  is: 0
  says: the owner key has never sent a transaction
  for:
  - notes
- id: ownercode
  code: '0xa3ec71165344e9c0f7e0179bb24ddbb336b7f593'
  is: empty
  says: the owner is an account without code today
  for:
  - notes
- id: ep
  call: '0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account trusts the ERC-4337 v0.6 EntryPoint
  for:
  - evidence-2
  - what
- id: n18
  call: '0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb'
  fn: getNonce()(uint256)
  is: 18
  says: the EntryPoint has run 18 operations for this account
  for:
  - evidence-2
  - what
- id: vuo
  call: '0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000006c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: validateUserOp returns 1 (failed) for a valid ECDSA signature of a key that is not the owner
  for:
  - justification
  - what
- id: prefix
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the code hashes with the Ethereum signed-message prefix before recovering
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account has no ERC-1271 check
  for:
  - action
  - evidence-1
  - justification
  - what
- id: noset
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: transferOwnership(address)
  absent: true
  says: no owner setter apart from an upgrade
  for:
  - notes
- id: guard
  call: '0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb'
  fn: execute(address,uint256,bytes)()
  args:
  - '0xa3ec71165344e9c0f7e0179bb24ddbb336b7f593'
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute accepts only the owner or the EntryPoint
  for:
  - evidence-1
  - what
- id: direct
  call: '0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb'
  data: '0xb61d27f6000000000000000000000000a3ec71165344e9c0f7e0179bb24ddbb336b7f593000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa3ec71165344e9c0f7e0179bb24ddbb336b7f593'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - justification
  - what
- id: upg
  call: '0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb'
  data: '0x3659cfe6000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  from: '0xa3ec71165344e9c0f7e0179bb24ddbb336b7f593'
  is: 0x
  says: the owner can call upgradeTo directly
  for:
  - action
  - justification
- id: impl
  storage: '0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  says: the proxy runs this implementation
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb'
  is: 61559219658073197
  says: the account holds about 0.06 ETH
  for:
  - evidence-2
  - whose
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-6c9d69ef, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 v0.6 owner-account proxy of unverified 0xf0bfad0c (bytecode): relayed operations (18 run)
    need the owner''s ECDSA signature (no ERC-1271, no transferOwnership, initialize locked), but the owner can
    still call execute and upgradeTo directly, so it is signed-shortcut-lost (PQ-19): moved, as on the filed card
    simpleaccount-a1a94785. Holds 0.06 ETH. Candidate. INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 v0.6 owner-account proxy of unverified 0xf0bfad0c (bytecode): relayed operations (18 run) need the owner's ECDSA signature (no ERC-1271, no transferOwnership, initialize locked), but the o..."
  claims: "b3c01dccc37b46bc6762a8ebce79f05fd06116b1a1a63ea2eb77497f68eb52ad"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the other findings are copies at other addresses."
  claims: "052b82342a2c4015cda471574aa16bbb028cdf6288bd02fc2361cfcc56683126"
related: []
---

## What happens

This smart account has run 18 operations that its owner signed with ECDSA, sent through the EntryPoint; the owner can also call the account directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [The account's code](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) recovers the signer with ECDSA, has no ERC-1271 check, and takes calls only from its owner or the EntryPoint.
- [The account](https://etherscan.io/address/0x6c9d69ef71a5c01c0df28281fc85f97cc5b9d4bb#readProxyContract) has run 18 operations through the EntryPoint and holds about 0.06 ETH.

## Reviewer notes

### Mechanism

The address is an ERC1967 proxy whose implementation slot points at unverified code that matches an ERC-4337 v0.6 owner account (selectors validateUserOp, execute, executeBatch, upgradeTo, initialize, owner, entryPoint). validateUserOp, callable only by the EntryPoint 0x5ff137d4, hashes the operation hash with the Ethereum signed-message prefix, recovers the signer with ECDSA and returns 1 (validation failed) when it is not the stored owner; a test signature of another key returns 1 at the block. There is no isValidSignature, so an owner with real code is not asked another way. execute and executeBatch accept the owner or the EntryPoint; upgradeTo accepts the owner (only owner). An eth_call of execute and of upgradeTo from the owner succeeds at the block, so an owner that moves to real code keeps every act by a direct call and loses only the relayed, gas-sponsored path. The owner key holds no ETH and has never sent a transaction: today it acts only through signed operations.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the owner: no transferOwnership or changeOwner selector in the code; the owner is replaced only by an upgrade, which the owner itself can call directly (eth_call from the owner succeeds), so the key is not stuck.
- Ruled out: an ERC-1271 path for an owner with code: isValidSignature(bytes32,bytes) is absent and supportsInterface(0x1626ba7e) is false.
- Ruled out: a failure with nobody migrating: the dossier lists no replay for this address, and the gas given to the precompile was not traced in the bytecode; whether a tight operation gas limit fails under the change is not settled here.
- Ruled out: other proxies of this implementation are separate rows in this lane and get their own cards.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
