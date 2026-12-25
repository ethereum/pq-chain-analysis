---
id: contract-7f51e8bb-signed-shortcut-lost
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
  address: '0x7f51e8bb02f13cd8adbdc3aa2c5e35fb14553557'
  code: bytecode
  code_url: https://etherscan.io/address/0x7f51e8bb02f13cd8adbdc3aa2c5e35fb14553557#code
  proxy_of: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc93dda05936ed40f3fde19de4358ba77795ad0b6'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Owner 0xc93dda05 should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x7f51e8bb02f13cd8adbdc3aa2c5e35fb14553557'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008912541af92f959dddc88a01d20187d55b74e6dc'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0x7f51e8bb02f13cd8adbdc3aa2c5e35fb14553557'
  fn: owner()(address)
  is: '0xc93dda05936ed40f3fde19de4358ba77795ad0b6'
  says: the account's single owner key
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xc93dda05936ed40f3fde19de4358ba77795ad0b6'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: ep
  call: '0x7f51e8bb02f13cd8adbdc3aa2c5e35fb14553557'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - justification
  - what
- id: validate
  selector: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the implementation validates signed user operations
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x7f51e8bb02f13cd8adbdc3aa2c5e35fb14553557'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xc93dda05936ed40f3fde19de4358ba77795ad0b6'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0x7f51e8bb02f13cd8adbdc3aa2c5e35fb14553557'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upg
  selector: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  fn: upgradeToAndCall(address,bytes)
  says: the account can be upgraded
  for:
  - action
- id: no1271
  bytecode: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: validate-sel
  bytecode: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  has: '19822f7c'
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
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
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
- who: r-7f51e8bb, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: UUPS smart-account proxy of the unverified implementation 0x8912541a (one of its six proxies): signed
    operations rest on the single owner''s ECDSA key (0xc93dda05, plain), no ERC-1271 selector, no fixed-gas recovery;
    the owner can still call execute directly (others revert ''account: not Owner or EntryPoint'') and only it can
    upgrade. Moved from signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL PQ-19. Holds 0 ETH. Stays a candidate
    (bytecode only, with its question). The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks settle it: owner 0xc93dda05 with no code, EntryPoint set, validateUserOp present, owner's execute succeeds and others revert, upgradeToAndCall present, no 1271"
  claims: "ed66cd1a78c2a156d82c5e752e8ef4f1437051f6c1f717cf821e48e8b97b4f81"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "c1d8d46863b26b78f141e6318645aef54615466d016549907f4db8e08b2d3de6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "ab03c227c20f14537f01665a296aa9b89f970ad2abeee71e14e6dec7e0614dfb"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0xc93dda05 signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation](https://etherscan.io/address/0x8912541af92f959dddc88a01d20187d55b74e6dc#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs a SimpleAccount-style implementation (unverified; judged from selectors, revert text and calls). validateUserOp, called by the EntryPoint, recovers the ECDSA signer of the user operation and accepts it if it equals the stored owner. execute accepts a call from the EntryPoint or from the owner directly; others revert with 'account: not Owner or EntryPoint'. The implementation exposes upgradeToAndCall. With no ERC-1271 selector, an owner whose account has real code loses relayed operations but keeps direct execute.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key only an upgrade replaces locking the account (the old row's issue): the owner itself calls execute directly, so this is a lost shortcut.
- Ruled out: an ERC-1271 path: 0x1626ba7e is absent from the implementation.
- Ruled out: owner already a contract: the owner has no code and nonce 0 at the block (presumed live).
- Ruled out: sibling proxy 0xa229ea24 runs the same implementation with another owner; it has its own card.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- The implementation is unverified: that validateUserOp compares the recovered signer with owner() rests on its SimpleAccount shape, not on read source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
