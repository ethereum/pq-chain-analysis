---
id: contract-d803cbac-signed-shortcut-lost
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
  address: '0xd803cbac84a313d0a60985a36e92eee66587dc4c'
  code: bytecode
  code_url: https://etherscan.io/address/0xd803cbac84a313d0a60985a36e92eee66587dc4c#code
  proxy_of: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  copies: 1
  upgradeable: 'yes'
  admin: '0x78d1c06fb0982acb431495591e20cafafbbb91c3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Owner 0x78d1c06f should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0xd803cbac84a313d0a60985a36e92eee66587dc4c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008912541af92f959dddc88a01d20187d55b74e6dc'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0xd803cbac84a313d0a60985a36e92eee66587dc4c'
  fn: owner()(address)
  is: '0x78d1c06fb0982acb431495591e20cafafbbb91c3'
  says: the account's single owner key
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x78d1c06fb0982acb431495591e20cafafbbb91c3'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x78d1c06fb0982acb431495591e20cafafbbb91c3'
  is: 0
  says: the owner account has never sent a transaction
  for:
  - notes
- id: ep
  call: '0xd803cbac84a313d0a60985a36e92eee66587dc4c'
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
  call: '0xd803cbac84a313d0a60985a36e92eee66587dc4c'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x78d1c06fb0982acb431495591e20cafafbbb91c3'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0xd803cbac84a313d0a60985a36e92eee66587dc4c'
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
  says: the account has an upgrade function
  for:
  - action
- id: no1271
  bytecode: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd803cbac84a313d0a60985a36e92eee66587dc4c'
  is: '0'
  says: the account's ETH at the block
  for:
  - notes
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
- who: r-d803cbac, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: UUPS smart-account proxy of the unverified implementation 0x8912541a (one of its six proxies): user
    operations need the single owner''s ECDSA signature (0x78d1c06f, plain, nonce 0), no ERC-1271 path; the owner
    can still call execute and upgradeToAndCall directly while others are refused. Moved from signer-upgrade-only
    to signed-shortcut-lost, INFORMATIONAL PQ-19. Holds 0 ETH. Stays a candidate (bytecode only, with its question).
    The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show owner 0x78d1c06f, validateUserOp via EntryPoint, owner's direct execute succeeds, others refused, no 1626ba7e; other card is another address"
  claims: "599522ab527e94412662979298942a3b18570f8d53b8e8caae19efdc435ea07d"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "cb5fadc450470d15c3724248dbc95a093039684601c3f5f4b644bb364089e32b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "937f8c6292644697286144b1a8ba6d188d4061aa10c079e8dcda7cd7d49f995b"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0x78d1c06f signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation](https://etherscan.io/address/0x8912541af92f959dddc88a01d20187d55b74e6dc#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs a SimpleAccount-style implementation (unverified, read from bytecode and calls). validateUserOp, called by the EntryPoint, recovers the ECDSA signer of the user operation and compares it with the stored owner. execute accepts a call from the EntryPoint or from the owner directly (a call from another sender reverts 'account: not Owner or EntryPoint'), and upgradeToAndCall is present. No ERC-1271 selector, so an owner whose account has real code loses relayed operations but can still call execute and upgrade. The row's old issue (signer-upgrade-only) does not fit: the key does not lock anything, the owner acts directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key only an upgrade replaces locking the account: the owner can call execute directly (call from the owner returns at the block).
- Ruled out: an ERC-1271 path: 0x1626ba7e is absent from the implementation's bytecode.
- Ruled out: the owner already having code: it has none at the block and nonce 0 (never sent a transaction, presumed live).
- Ruled out: same implementation as filed card contract-a229ea24-signed-shortcut-lost; this card's owner, state and holdings are this address's own.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### Questions

- Is upgradeToAndCall restricted to the owner? The implementation is unverified; only the selector is checked.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
