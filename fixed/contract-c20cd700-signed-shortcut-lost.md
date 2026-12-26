---
id: contract-c20cd700-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc20cd700d2eb7b201a33f21444581091305199b5'
  code: bytecode
  code_url: https://etherscan.io/address/0xc20cd700d2eb7b201a33f21444581091305199b5#code
  proxy_of: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  copies: 1
  upgradeable: 'yes'
  admin: '0x155f41f8ced9473c984bdb02f7a9d8dd1e05ab03'
value:
  usd: 16
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly from the owner account, or move the funds out, before giving that account real code.
evidence_level: executed
checks:
- id: impl
  storage: '0xc20cd700d2eb7b201a33f21444581091305199b5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  says: the proxy runs the implementation 0xf0bfad0c at the block
  for:
  - notes
- id: owner
  call: '0xc20cd700d2eb7b201a33f21444581091305199b5'
  fn: owner()(address)
  is: '0x155f41f8ced9473c984bdb02f7a9d8dd1e05ab03'
  says: the account's owner is one key at the block
  for:
  - action
  - evidence-1
  - what
  - whose
- id: owner-code
  code: '0x155f41f8ced9473c984bdb02f7a9d8dd1e05ab03'
  is: empty
  says: the owner has no code at the block
  for:
  - what
- id: ep
  call: '0xc20cd700d2eb7b201a33f21444581091305199b5'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - what
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc20cd700d2eb7b201a33f21444581091305199b5'
  is: '8778967783634741'
  says: the account holds about 0.0088 ETH of its owner's
  for:
  - whose
- id: str-prefix
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 457468657265756d205369676e6564204d657373616765
  says: the code builds the EIP-191 signed-message hash
  for:
  - what
- id: validate-ecdsa
  call: '0xc20cd700d2eb7b201a33f21444581091305199b5'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c20cd700d2eb7b201a33f21444581091305199b5000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041111111111111111111111111111111111111111111111111111111111111111122222222222222222222222222222222222222222222222222222222222222220500000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'ECDSA: invalid signature'
  says: validateUserOp passes the operation's signature through OpenZeppelin ECDSA recovery
  for:
  - evidence-1
  - justification
  - what
- id: validate-wrong
  call: '0xc20cd700d2eb7b201a33f21444581091305199b5'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060abababababababababababababababababababababababababababababababab0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c20cd700d2eb7b201a33f21444581091305199b5000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000417a74165fa3417ce8bcbf5e37198bc716d10a62bdff3a362e3ee621894cced81319a4190af9718ede6726a4c7e7dc78749c0b014d99e6e0e8042a0748c575c30e1c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a valid ECDSA signature by a key other than the owner is rejected (signature failure)
  for:
  - evidence-1
  - justification
  - what
- id: exec-owner
  call: '0xc20cd700d2eb7b201a33f21444581091305199b5'
  from: '0x155f41f8ced9473c984bdb02f7a9d8dd1e05ab03'
  data: '0xb61d27f6000000000000000000000000155f41f8ced9473c984bdb02f7a9d8dd1e05ab03000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute called directly by the owner succeeds
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0xc20cd700d2eb7b201a33f21444581091305199b5'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb61d27f6000000000000000000000000155f41f8ced9473c984bdb02f7a9d8dd1e05ab03000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute refuses callers other than the owner and the entry point
  for:
  - evidence-2
  - justification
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-c20cd700, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 v0.6 SimpleAccount-style proxy of unverified 0xf0bfad0c (bytecode): signed operations count
    only for the owner''s ECDSA key (a valid signature from another key returns 1; no ERC-1271; no owner setter,
    initialize locked), but the owner can still call execute and upgradeTo directly (owner calls succeed, others
    revert), so it is signed-shortcut-lost (PQ-19), not signer-upgrade-only: moved, as on the filed card simpleaccount-a1a94785.
    Recovery forwards all gas. Candidate. INFORMATIONAL. Refuter agreed; no correction by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 v0.6 SimpleAccount-style proxy of unverified 0xf0bfad0c (bytecode): signed operations count only for the owner's ECDSA key (a valid signature from another key returns 1; no ERC-1271; no ow..."
  claims: "18e16c183313dc8b26cf9baaebbb4e48cbfda568501984265bef360b2cf3804e"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "58a30e4ca5180a093910623dddfb157a744bdbaaffd74f35a282f4dfbe6a4ce0"
related: []
---

## What happens

This ERC-4337 smart account runs operations through the entry point when its owner signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The account's [code](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) checks a user operation's signature with ECDSA and rejects any signer but the stored owner.
- Its [execute](https://etherscan.io/address/0xc20cd700d2eb7b201a33f21444581091305199b5#code) accepts a direct call from the owner and refuses other callers.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (slot read at the block) to unverified code at 0xf0bfad0c whose selectors and revert strings match the eth-infinitism SimpleAccount for EntryPoint v0.6 (validateUserOp, execute, executeBatch, upgradeTo, upgradeToAndCall, initialize; 'account: not Owner or EntryPoint', 'only owner', OpenZeppelin ECDSA errors, the EIP-191 prefix). Simulated at the block: validateUserOp called by the entry point reverts with 'ECDSA: invalid signature' on a malformed signature and returns 1 (signature failure) for a valid ECDSA signature by another key, so it recovers with ECDSA and compares with the owner, with no ERC-1271 path. execute called by the owner succeeds and called by another address reverts 'account: not Owner or EntryPoint'; upgradeTo called by the owner succeeds. The owner is stored in slot 0 with no setter besides an upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the owner keeps control by direct call, since execute and upgradeTo accept the owner as caller (simulated at the block).
- Ruled out: rotate-signer-before-migrating: the code has no owner setter (no transferOwnership selector); only an owner upgrade replaces the logic.
- Ruled out: the owner already having real code: the owner 0x155f41f8 has no code and nonce 0 at the block (it has only signed user operations; presumed live).
- Ruled out: a fixed gas amount for the recovery: the code's static calls forward GAS (sequence 5afa); validateUserOp ran normally in simulation.
- Ruled out: other copies of this implementation: the dossier lists none; this card covers this proxy only. The account also has 0.00547 ETH deposited at the entry point (getDeposit), not counted in its value.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
