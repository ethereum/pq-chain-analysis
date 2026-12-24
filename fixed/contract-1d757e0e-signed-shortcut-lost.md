---
id: contract-1d757e0e-signed-shortcut-lost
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
  address: '0x1d757e0e043c2b0e1472f23d598c3afb9105389f'
  code: bytecode
  code_url: https://etherscan.io/address/0x1d757e0e043c2b0e1472f23d598c3afb9105389f#code
  proxy_of: '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  copies: 1
  upgradeable: 'yes'
  admin: '0xfba99599bd6fa6586228679971983103dae25bd1'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Owner 0xfba99599 should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x1d757e0e043c2b0e1472f23d598c3afb9105389f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000008912541af92f959dddc88a01d20187d55b74e6dc'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0x1d757e0e043c2b0e1472f23d598c3afb9105389f'
  fn: owner()(address)
  is: '0xfba99599bd6fa6586228679971983103dae25bd1'
  says: the account's single owner key
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0xfba99599bd6fa6586228679971983103dae25bd1'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0xfba99599bd6fa6586228679971983103dae25bd1'
  is: 132
  says: the owner account has nonce 132
  for:
  - notes
- id: ep
  call: '0x1d757e0e043c2b0e1472f23d598c3afb9105389f'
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
  call: '0x1d757e0e043c2b0e1472f23d598c3afb9105389f'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xfba99599bd6fa6586228679971983103dae25bd1'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0x1d757e0e043c2b0e1472f23d598c3afb9105389f'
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
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1d757e0e043c2b0e1472f23d598c3afb9105389f'
  is: '0'
  says: the account's ETH at the block
  for:
  - notes
- id: upg-owner
  call: '0x1d757e0e043c2b0e1472f23d598c3afb9105389f'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  - 0x
  from: '0xfba99599bd6fa6586228679971983103dae25bd1'
  says: the owner can upgrade the account directly
  is: ''
  for:
  - action
- id: upg-others
  call: '0x1d757e0e043c2b0e1472f23d598c3afb9105389f'
  fn: upgradeToAndCall(address,bytes)()
  args:
  - '0x8912541af92f959dddc88a01d20187d55b74e6dc'
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: nobody else can upgrade
  for:
  - action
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
- who: r-1d757e0e, the row's refuter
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
    operations need the single owner''s ECDSA signature (0xfba99599, plain, nonce 132), recovered with all gas,
    no ERC-1271 path; the owner can still call execute and upgradeToAndCall directly (others revert). Moved from
    signer-upgrade-only to signed-shortcut-lost, INFORMATIONAL PQ-19. Holds 0 ETH. Stays a candidate (bytecode only).
    The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node checks show ECDSA validateUserOp with owner 0xfba99599, owner-only direct execute and upgrade, and no 1271 selector, so signed ops alone are lost"
  claims: "07455bcc68e1a8fc5a3ef2f911c524a01d5b8b7cde2f95ad6180f97a6c9d04f9"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "1006a9fb248bc89b6c567b8ddaf6153d1ad1cc8de88521700d0ee7989cabf517"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "74120fd5e1f453c75bb899b9b1a27601a2dcc3ffc7fe9201246d9d7e71ba3535"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0xfba99599 signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation](https://etherscan.io/address/0x8912541af92f959dddc88a01d20187d55b74e6dc#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The ERC-1967 proxy runs a SimpleAccount-style implementation (unverified). validateUserOp, called by the EntryPoint, recovers the ECDSA signer of the user operation and accepts it only if it equals the stored owner. execute accepts a call from the EntryPoint or from the owner directly (a direct execute from the owner succeeds at the block; any other caller reverts 'account: not Owner or EntryPoint'), and upgradeToAndCall is owner-gated. With no ERC-1271 selector, an owner whose account has real code loses relayed operations but can still call execute and upgrade. The row's old issue (a key only an upgrade replaces) does not hold: the owner acts directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key only an upgrade replaces locking the account: the owner itself can call execute directly (direct check) and upgrade.
- Ruled out: an ERC-1271 path: 0x1626ba7e is absent from the implementation.
- Ruled out: the owner already having code: its code is empty at the block, nonce 132.
- Ruled out: the sibling proxy 0xa229ea24 runs the same implementation and has its own card; this card uses only this address's reads.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
