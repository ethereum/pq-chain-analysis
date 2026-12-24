---
id: contract-a3c0941e-signed-shortcut-lost
format: 2
title: Smart account owner with real code loses signed operations, keeps direct calls
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a'
  code: bytecode
  code_url: https://etherscan.io/address/0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a#code
  proxy_of: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa7842640449b2bcbf37476eda20462e1ec572a55'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Owner 0xa7842640 should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a'
  fn: owner()(address)
  is: '0xa7842640449b2bcbf37476eda20462e1ec572a55'
  says: the account's single owner key
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xa7842640449b2bcbf37476eda20462e1ec572a55'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xa7842640449b2bcbf37476eda20462e1ec572a55'
  is: 0
  says: the owner key has never sent a transaction
  for:
  - notes
- id: ep
  call: '0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - what
- id: used
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a'
  - '0'
  is: '2'
  says: the account has run two user operations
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
- id: ecdsa
  bytecode: '0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation carries ECDSA recovery (''ECDSA: invalid signature'')'
  for:
  - what
- id: direct
  call: '0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xa7842640449b2bcbf37476eda20462e1ec572a55'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upgrade-owner
  call: '0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a'
  data: '0x3659cfe6000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  from: '0xa7842640449b2bcbf37476eda20462e1ec572a55'
  is: 0x
  says: the owner can upgrade the account directly
  for:
  - action
  - justification
- id: upgrade-others
  call: '0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a'
  data: '0x3659cfe6000000000000000000000000acc9d9d99ff62812b80056dbb04a54ae1a052ad4'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: the upgrade is owner-gated
  for:
  - notes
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
  - '0xa3c0941ea8b56a2b208fb8ccb45d57b5a109e60a'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - notes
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
- who: r11-a3c0941e, the row's refuter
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
  note: "tools/verify_card.py, another model, from --prepare: bytecode validateUserOp compares ECDSA with the owner, no 1271; owner's direct execute and upgradeTo succeed, others revert"
  claims: "1bd9e39915fe3871e4eaa9e0babd889f8cd7bf599016e646deb3dbabd6739994"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "97fba9aa33912ab4673bc740d12e03f6bd02e5aff5529280b7e9e7e8b4c30ee8"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0xa7842640 signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation](https://etherscan.io/address/0xacc9d9d99ff62812b80056dbb04a54ae1a052ad4#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs an unverified SimpleAccount-style implementation (0xacc9d9d9). validateUserOp, called by EntryPoint 0x5ff137d4, recovers the ECDSA signer of the eth_sign-prefixed user operation hash and accepts it only if it equals the stored owner. execute accepts a call from the EntryPoint or from the owner directly and reverts 'account: not Owner or EntryPoint' otherwise; upgradeTo is owner-gated ('only owner'). The owner 0xa7842640 has no code and nonce 0 at the block (a key that never sent a transaction is presumed live). The account has used two user operations (EntryPoint nonce 2) and holds no ETH and no EntryPoint deposit at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: 0x1626ba7e is absent from the implementation's bytecode.
- Ruled out: unused implementation: this address is a proxy with an owner set and two user operations through the EntryPoint (nonce 2).
- Ruled out: a key only an upgrade can replace locking the account: the owner itself can call execute and upgradeTo directly, both simulated at the block.
- Ruled out: other copies: proxy 0xb6ec4fbe of the same implementation is filed as its own card; this card covers this address alone.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
