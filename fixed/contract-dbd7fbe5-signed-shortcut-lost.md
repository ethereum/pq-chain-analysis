---
id: contract-dbd7fbe5-signed-shortcut-lost
format: 2
title: Owner of this smart account loses signed operations once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdbd7fbe5b7cd56f99c059dc24052009d2626125c'
  label: 'deployed by Pimlico: ERC-4337 Bundler 203'
  code: bytecode
  code_url: https://etherscan.io/address/0xdbd7fbe5b7cd56f99c059dc24052009d2626125c#code
  proxy_of: '0x847baa23f56eb3759f3fa623827dc3978eb42657'
  copies: 1
  upgradeable: 'yes'
  admin: '0x95c28530c33c7297d6ba92177a3b82575ff0dfa3'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 179
impact: liveness
action: Before the owner key's account takes real code, plan to call execute directly, or upgrade to logic that
  asks the owner by ERC-1271.
evidence_level: executed
checks:
- id: owner
  storage: '0xdbd7fbe5b7cd56f99c059dc24052009d2626125c'
  slot: '0x0'
  is: '0x00000000000000000000000095c28530c33c7297d6ba92177a3b82575ff0dfa3'
  says: the account's owner, stored in slot 0, is 0x95c28530c33c7297d6ba92177a3b82575ff0dfa3
  for:
  - evidence-1
  - what
  - whose
- id: eip191
  bytecode: '0x847baa23f56eb3759f3fa623827dc3978eb42657'
  has: 5b907f19457468657265756d205369676e6564204d6573736167653a0a3332000000005f52601c5261295361294a603c5f206129446106ae60018060a01b035f5416956101008101906116c7565b90613186565b909291926131de565b6001600160a01b031603612965575f90565b600190565b
  says: validation recovers the EIP-191 signer, compares it with the owner in slot 0, returns 0 on a match, else
    1
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0x847baa23f56eb3759f3fa623827dc3978eb42657'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
- id: gate
  bytecode: '0x847baa23f56eb3759f3fa623827dc3978eb42657'
  has: 5b505f546001600160a01b0316331461288956
  says: the execution gate compares the caller with the owner in slot 0
  for:
  - what
- id: no-1271
  selector: '0x847baa23f56eb3759f3fa623827dc3978eb42657'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account code neither offers nor calls ERC-1271 isValidSignature
  for:
  - action
  - evidence-1
- id: replay-code
  replay: '0xc7f86292dcc37605ce9abb5380193384ed8bba8433c6ffa075caba74ef86d65d'
  run: eip8151_signer_code
  ok: false
  says: the operation reverts under EIP-8151 when the owner's account has real code
  for:
  - evidence-2
  - justification
  - what
- id: replay-delegated
  replay: '0xc7f86292dcc37605ce9abb5380193384ed8bba8433c6ffa075caba74ef86d65d'
  run: eip8151_signer_delegated
  ok: true
  says: the operation succeeds under EIP-8151 when the owner holds an EIP-7702 delegation
  for:
  - evidence-2
  - what
- id: replay-8151
  replay: '0xc7f86292dcc37605ce9abb5380193384ed8bba8433c6ffa075caba74ef86d65d'
  run: eip8151
  ok: true
  says: the operation succeeds under EIP-8151 with nobody migrating
  for:
  - evidence-2
- id: owner-execute
  call: '0xdbd7fbe5b7cd56f99c059dc24052009d2626125c'
  data: '0xb61d27f600000000000000000000000095c28530c33c7297d6ba92177a3b82575ff0dfa3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x95c28530c33c7297d6ba92177a3b82575ff0dfa3'
  is: 0x
  says: execute called directly by the owner succeeds, with no signature
  for:
  - action
  - evidence-3
  - justification
  - what
- id: other-execute
  call: '0xdbd7fbe5b7cd56f99c059dc24052009d2626125c'
  data: '0xb61d27f600000000000000000000000095c28530c33c7297d6ba92177a3b82575ff0dfa3000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute refuses a caller that is not the owner or the EntryPoint
  for:
  - evidence-3
- id: owner-upgrade
  call: '0xdbd7fbe5b7cd56f99c059dc24052009d2626125c'
  data: '0x4f1ef286000000000000000000000000847baa23f56eb3759f3fa623827dc3978eb4265700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x95c28530c33c7297d6ba92177a3b82575ff0dfa3'
  is: 0x
  says: upgradeToAndCall called directly by the owner succeeds
  for:
  - action
  - evidence-3
- id: other-upgrade
  call: '0xdbd7fbe5b7cd56f99c059dc24052009d2626125c'
  data: '0x4f1ef286000000000000000000000000847baa23f56eb3759f3fa623827dc3978eb4265700000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: only owner
  says: upgradeToAndCall refuses any other caller
  for:
  - evidence-3
- id: no-reinit
  call: '0xdbd7fbe5b7cd56f99c059dc24052009d2626125c'
  fn: initialize(address)()
  args:
  - '0x95c28530c33c7297d6ba92177a3b82575ff0dfa3'
  from: '0x95c28530c33c7297d6ba92177a3b82575ff0dfa3'
  reverts_with: '0xf92ee8a9'
  says: initialize, which sets the owner, can no longer be called (InvalidInitialization)
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xdbd7fbe5b7cd56f99c059dc24052009d2626125c'
  is: 0
  says: the account holds no ETH at the block
  for:
  - whose
- id: validate-sel
  bytecode: '0x847baa23f56eb3759f3fa623827dc3978eb42657'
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
- id: entrypoint-used
  call: '0xdbd7fbe5b7cd56f99c059dc24052009d2626125c'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "the account trusts EntryPoint v0.7"
  for: [what]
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
reviews:
- who: r-dbd7fbe5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified ERC-4337 account (proxy) whose owner 0x95c2…dfa3 (no code) signs user operations with
    ECDSA only, no ERC-1271; the owner can still call execute, executeBatch and upgradeToAndCall directly, so nothing
    locks. Moved from signer-upgrade-only (PQ-17) to signed-shortcut-lost (PQ-19), INFORMATIONAL, confirmed. Refuter
    agrees.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode recovers an EIP-191 signer vs slot-0 owner with no 1271 selector; cited op succeeded and its signature recovers to the owner; owner's direct execute/upgrade calls succeed"
  claims: "93863101c6f1719082dbd6a714c44a97e9a4895b7dbd8a31b085b7ac5fd783c7"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "1ed6a28dfd2a8c27c03b5ee5109ad7c811e9107f1f2b9065c33d808295eedacf"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "a9a8015d1ecae9866ae4ae7789ac91cae89ad9dce386e0a372cb3fd156dc5873"
related: []
---

## What happens

This ERC-4337 account runs operations that its owner signs with ECDSA, and also lets the owner call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [account code](https://etherscan.io/address/0x847baa23f56eb3759f3fa623827dc3978eb42657#code) recovers an operation's signer with ECDSA, compares it with the stored owner, and has no ERC-1271 path.
- A [real operation](https://etherscan.io/tx/0xc7f86292dcc37605ce9abb5380193384ed8bba8433c6ffa075caba74ef86d65d) fails when replayed with real code at the owner, and succeeds with an EIP-7702 delegation there.
- The [account](https://etherscan.io/address/0xdbd7fbe5b7cd56f99c059dc24052009d2626125c) runs execute and upgradeToAndCall called straight from its owner, and refuses other callers.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified code at 0x847baa23..., a SimpleAccount-style ERC-4337 account bound to EntryPoint 0x0000000071727De2... validateUserOp (0x19822f7c) hashes the operation hash with the EIP-191 prefix, recovers the signer through the ecrecover precompile with all remaining gas, and returns 0 when it equals the owner in slot 0, else 1 (signature failure). execute and executeBatch accept the EntryPoint, the owner (slot 0) or the account itself; upgradeToAndCall accepts the owner or the account itself. No function writes slot 0 after initialize, so the owner changes only by an upgrade, which the owner can call directly. The owner 0x95c28530... has no code and nonce 0 at the block: it has acted only through signed operations.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b appears in the implementation's code, so an owner with code is never asked another way.
- Ruled out: a fixed gas amount: the recovery is a staticcall to the precompile with all remaining gas (PUSH1 0x01, GAS, STATICCALL), and the replay under EIP-8151 alone succeeds.
- Ruled out: the replay failing for another reason: the operation also carries a USDC permit signed by 0x74c7f719..., not the owner, and the Pimlico paymaster 0x7777...834c does not list the owner as a signer (signers(owner) is false at the block); only the owner got code in that run.
- Ruled out: an unused implementation: the proxy itself is initialized (slot 0 holds the owner, initializer slot is 1) and was called 179 times in 90 days; the implementation's own initializer slot is disabled (0xffffffffffffffff).
- Ruled out: a root issue of a key only an upgrade can replace (the old row): the same acts stay open to the owner by direct calls, so the signed path is a shortcut.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
