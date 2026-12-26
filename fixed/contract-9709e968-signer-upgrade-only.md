---
id: contract-9709e968-signer-upgrade-only
format: 2
title: Smart account's controller key stops signing if it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless the controller key's account takes real code, and an upgrade can replace that
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  code: bytecode
  code_url: https://etherscan.io/address/0x9709e96819fe23f12586088d90bc86c93ab7f91e#code
  proxy_of: '0xd38d63491c11de2f54a0be8761fcccb8432a8b17'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd066c1d750c66108472b6bde8d1cf1dcb313bfaf'
value:
  usd: 25
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Upgrade this account, as owner or controller, to code that accepts the controller another way before that
  key's account takes real code.
evidence_level: bytecode
checks:
- id: cmp
  bytecode: '0xd38d63491c11de2f54a0be8761fcccb8432a8b17'
  has: 60005490915073ffffffffffffffffffffffffffffffffffffffff8083166201000090920416148015906114d3575060015473ffffffffffffffffffffffffffffffffffffffff828116911614155b156114e357600192505050610572565b506000949350505050565b
  says: validateUserOp accepts a recovered address equal to the owner (slot 0) or the controller (slot 1) and returns
    failure otherwise
  for:
  - justification
  - what
- id: ecdsa
  bytecode: '0xd38d63491c11de2f54a0be8761fcccb8432a8b17'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the code recovers signatures with OpenZeppelin ECDSA (its revert string)
  for:
  - what
- id: ctrl-const
  bytecode: '0xd38d63491c11de2f54a0be8761fcccb8432a8b17'
  has: 60018054733b6f68b9b4577a3d3085ead6fcdc2951719ad2e1
  says: initialize writes the constant controller key 0x3b6f68b9... into slot 1
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  fn: owner()(address)
  is: '0xd066c1d750c66108472b6bde8d1cf1dcb313bfaf'
  says: the account's owner at the block
  for:
  - action
  - what
  - whose
- id: controller
  call: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  fn: controller()(address)
  is: '0x3b6f68b9b4577a3d3085ead6fcdc2951719ad2e1'
  says: the controller key at the block
  for:
  - action
  - what
- id: owner-eoa
  code: '0xd066c1d750c66108472b6bde8d1cf1dcb313bfaf'
  is: empty
  says: the owner is an account without code
  for:
  - whose
- id: ctrl-eoa
  code: '0x3b6f68b9b4577a3d3085ead6fcdc2951719ad2e1'
  is: empty
  says: the controller key's account has no code at the block, so it still signs here
  for:
  - notes
- id: init
  storage: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  slot: 0
  is: '0x00000000000000000000d066c1d750c66108472b6bde8d1cf1dcb313bfaf0001'
  says: the account is initialized, with the owner stored beside the initializer flag
  for:
  - evidence-2
  - what
- id: reinit
  call: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  reverts_with: already initialized
  says: initialize cannot run again, so it cannot rewrite the controller
  for:
  - notes
- id: impl-locked
  storage: '0xd38d63491c11de2f54a0be8761fcccb8432a8b17'
  slot: 0
  is: '0xff'
  says: the implementation has its initializers disabled and is not used on its own
  for:
  - notes
- id: sig1
  call: '0x0000000000000000000000000000000000000001'
  data: '0x10d70b0948f2c7f0f88c8a7e749dab6b28933c7dc6797f6eaa18e03049e684ba000000000000000000000000000000000000000000000000000000000000001b86ac0613389737f4ac48fcbad8e700d5bd1ca836b1f8390bdc66016263890a4a24322bf1f7565de31953c33a43d6f28c0abe0b8f01210beefad3920972f6f6b6'
  is: '0x0000000000000000000000003b6f68b9b4577a3d3085ead6fcdc2951719ad2e1'
  says: the signature in the first operation, over its eth-signed userOpHash (0x5ee0985f... from getUserOpHash),
    recovers the controller key
  for:
  - evidence-1
- id: tx1
  tx: '0x66817e71657b73650a86ef83baeaa85495c511f28cc9e69d5d99384139c0badc'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: the handleOps transaction carrying the first operation succeeded
  for:
  - evidence-1
- id: nonce-acct
  call: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  fn: getNonce()(uint256)
  is: 2
  says: two operations of this account passed validation at the entry point
  for:
  - evidence-1
- id: exec-ctrl
  call: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  data: '0xb61d27f6000000000000000000000000d066c1d750c66108472b6bde8d1cf1dcb313bfaf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3b6f68b9b4577a3d3085ead6fcdc2951719ad2e1'
  reverts_with: 'account: not Owner or EntryPoint'
  says: the controller cannot call execute directly
  for:
  - what
- id: exec-owner
  call: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  data: '0xb61d27f6000000000000000000000000d066c1d750c66108472b6bde8d1cf1dcb313bfaf000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xd066c1d750c66108472b6bde8d1cf1dcb313bfaf'
  is: 0x
  says: the owner can call execute directly, without a signature
  for:
  - what
- id: upg-ctrl
  call: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  data: '0x3659cfe60000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  from: '0x3b6f68b9b4577a3d3085ead6fcdc2951719ad2e1'
  reverts_with: new implementation is not UUPS
  says: the controller passes upgradeTo's caller check (it fails only on the test target, which is not UUPS code)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-owner
  call: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  data: '0x3659cfe60000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  from: '0xd066c1d750c66108472b6bde8d1cf1dcb313bfaf'
  reverts_with: new implementation is not UUPS
  says: the owner passes upgradeTo's caller check
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-other
  call: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  data: '0x3659cfe60000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: any other caller is refused by upgradeTo
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  is: 13793596824787352
  says: the account holds about 0.0138 ETH of its owner's
  for:
  - whose
- id: validate-sel
  bytecode: '0xd38d63491c11de2f54a0be8761fcccb8432a8b17'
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
- id: entrypoint-used
  call: '0x9709e96819fe23f12586088d90bc86c93ab7f91e'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "the account trusts EntryPoint v0.6"
  for: [what]
- id: handleops-open
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.6 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9709e968, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-4337 account proxy of unverified 0xd38d6349 (bytecode): operations need an ECDSA signature of
    the owner (0xd066, nonce 4) or a controller key (0x3b6f) set once at setup; no ERC-1271; only an upgrade by
    the owner or controller replaces the controller. The owner keeps direct calls; the controller''s path is the
    signer-upgrade-only notice. 0.0138 ETH. Candidate. PQ-17, INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 account proxy of unverified 0xd38d6349 (bytecode): operations need an ECDSA signature of the owner (0xd066, nonce 4) or a controller key (0x3b6f) set once at setup; no ERC-1271; only an up..."
  claims: "5c794d17cd8f32972972fed882bd10060ef05e8b743380ad9a4c46c5f1679ca1"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the owner or controller key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "235f0dffbae4a34d5f874fe631b7d1507a675e5f2e4bbe1cf63e0c0dec8d6928"
related: []
---

## What happens

This smart account runs operations when its owner or a controller key set at deployment signs them with ECDSA. If the controller's account takes real code, it can send the operation to EntryPoint v0.6 itself, so its wallet vouches first; the owner can also act, or replace the code, directly.

## Evidence

- [Its first operation](https://etherscan.io/tx/0x66817e71657b73650a86ef83baeaa85495c511f28cc9e69d5d99384139c0badc) deployed the account and sent a token transfer under the controller key's ECDSA signature.
- [The account's code](https://etherscan.io/address/0xd38d63491c11de2f54a0be8761fcccb8432a8b17#code) writes the controller key once, at setup; the owner or the controller can replace the code with upgradeTo.

## Reviewer notes

### Mechanism

Unverified UUPS implementation of an ERC-4337 v0.6 SimpleAccount variant behind an EIP-1967 proxy, entry point 0x5ff137d4. validateUserOp recovers the eth-signed userOpHash with OpenZeppelin ECDSA (staticcall to the precompile with all gas) and returns 0 when the recovered address equals the owner (slot 0, offset 2 bytes) or the controller (slot 1), else 1 (bytecode 0x1484-0x14ed). initialize, guarded by Initializable, writes the owner from its argument and the controller from a constant 0x3b6f68b9... (0x1658-0x1697); the only other SSTOREs are the initializer flags and the EIP-1967 implementation slot, so no function rewrites slot 1. execute and executeBatch accept the entry point or the owner (0x1014-0x1075), not the controller. upgradeTo, upgradeToAndCall and withdrawDepositTo accept the controller, the owner or the account itself (0x1559-0x15a6). Simulated at the block: the controller passes upgradeTo's caller check, the owner's direct execute succeeds, the controller's direct execute reverts. The first operation (handleOps, block 20,709,839) recovers to the controller from its userOpHash read via getUserOpHash at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the controller: validateUserOp only compares the recovered address with slots 0 and 1 (bytecode 0x1484-0x14ed).
- Ruled out: a setter for the controller: the only writes to slot 1 are in initialize, and initialize reverts as already initialized at the block.
- Ruled out: rotate-signer-before-migrating: no function replaces the controller key; only an upgrade by the owner, the controller or the account itself does.
- Ruled out: the owner's own path is a signed shortcut: if the owner's account takes real code it keeps calling execute directly (simulated at the block); this card is about the controller key.
- Ruled out: unused implementation: this address is the initialized proxy; the implementation 0xd38d6349 has its initializers disabled (slot 0 is 0xff) and is not used on its own.
- Ruled out: breaks-by-itself: the recovery forwards all remaining gas (GAS before STATICCALL at 0x1ba6), and the dossier lists no replays for this code family.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
