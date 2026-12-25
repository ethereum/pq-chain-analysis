---
id: contract-60a2c40e-signed-shortcut-lost
format: 2
title: Smart account owner with real code loses signed operations, keeps direct execute
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60a2c40efe99d0a12a7811b4dcf664cc2ceceefd'
  code: bytecode
  code_url: https://etherscan.io/address/0x60a2c40efe99d0a12a7811b4dcf664cc2ceceefd#code
  proxy_of: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9d8c9d9e55804d424b47e8ed4c8def74c87baae9'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Owner 0x9d8c9d9e should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x60a2c40efe99d0a12a7811b4dcf664cc2ceceefd'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  says: the account's EIP-1967 implementation slot names this implementation
  for:
  - proxy_of
  - upgradeable
- id: slot0
  storage: '0x60a2c40efe99d0a12a7811b4dcf664cc2ceceefd'
  slot: '0x0'
  is: '0x000000000000000000009d8c9d9e55804d424b47e8ed4c8def74c87baae90001'
  says: storage holds the owner and the initialized flag
  for:
  - admin
- id: owner
  call: '0x60a2c40efe99d0a12a7811b4dcf664cc2ceceefd'
  fn: owner()(address)
  is: '0x9d8c9d9e55804d424b47e8ed4c8def74c87baae9'
  says: the account's single owner key
  for:
  - action
  - admin
  - justification
  - what
  - whose
- id: owner-code
  code: '0x9d8c9d9e55804d424b47e8ed4c8def74c87baae9'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: ep
  call: '0x60a2c40efe99d0a12a7811b4dcf664cc2ceceefd'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - justification
  - what
- id: epnonce
  call: '0x60a2c40efe99d0a12a7811b4dcf664cc2ceceefd'
  fn: getNonce()(uint256)
  is: '1'
  says: one user operation has run through this account
  for:
  - notes
- id: validate
  selector: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation validates signed user operations
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x60a2c40efe99d0a12a7811b4dcf664cc2ceceefd'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9d8c9d9e55804d424b47e8ed4c8def74c87baae9'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0x60a2c40efe99d0a12a7811b4dcf664cc2ceceefd'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upg
  selector: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  fn: upgradeToAndCall(address,bytes)
  says: the account can be upgraded (owner-gated in SimpleAccount)
  for:
  - action
  - upgradeable
- id: no1271
  bytecode: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x60a2c40efe99d0a12a7811b4dcf664cc2ceceefd'
  is: '0'
  says: the account's ETH at the block
  for:
  - what
- id: validate-sel
  bytecode: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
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
reviews:
- who: r11-60a2c40e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-11, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ERC-4337 account proxy of 0xacc9d9d9 (unverified SimpleAccount-style), in use: user operations
    need the owner''s ECDSA signature, no ERC-1271; the owner keeps direct execute and upgradeTo. PQ-19, INFORMATIONAL
    from HIGH; bytecode, candidate. Same judgment as contract-b6ec4fbe-signed-shortcut-lost. Refuter agrees.'
- who: "reader-11"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode validateUserOp compares ECDSA with the owner, no 1271; owner's direct execute and upgrade succeed, others revert"
  claims: "e805cc9d6f8f260018afc1d989c286f2919607fecc66f87feff8217ff76a6e3e"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "79ee96695313211ae08e49d5153b9015f84b020c0949d68c81a08975d5b70164"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0x9d8c9d9e signs it with ECDSA, or when the owner calls execute itself. It holds no ETH. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The [implementation](https://etherscan.io/address/0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The EIP-1967 proxy delegates to a SimpleAccount-style implementation (unverified, judged from bytecode and calls). Storage slot 0 holds the owner 0x9d8c9d9e with the initialized flag set. validateUserOp, called by EntryPoint 0x5ff137d4 (v0.6), recovers the ECDSA signer of the user operation and accepts it only if it equals the owner. execute accepts a call from the EntryPoint or from the owner directly (an eth_call from the owner returns, one from another address reverts with 'account: not Owner or EntryPoint'). upgradeToAndCall is present for owner-gated upgrades. There is no ERC-1271 selector, so an owner with real code is never asked; it loses relayed operations but keeps direct execute and upgrade. The account is in use: initialized, owner set, and its EntryPoint nonce is 1 (one user operation ran).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an implementation not in use: this address is an initialized proxy with an owner and EntryPoint nonce 1.
- Ruled out: an ERC-1271 path for an owner with code: 0x1626ba7e is absent from the implementation bytecode.
- Ruled out: a key only an upgrade replaces locking the account: the owner itself can call execute directly (eth_call succeeds) and upgradeToAndCall exists.
- Ruled out: the owner already having code: the owner has no code and nonce 0 at the block.
- Ruled out: another proxy of the same implementation, 0xb6ec4fbe, is filed as its own card; this card covers this address alone.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
