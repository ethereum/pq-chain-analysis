---
id: contract-15a02aef-signed-shortcut-lost
format: 2
title: Smart account loses signed user operations if its owner takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15a02aefa3b1365e466de3d357ed11027a72ce56'
  code: bytecode
  code_url: https://etherscan.io/address/0x15a02aefa3b1365e466de3d357ed11027a72ce56#code
  proxy_of: '0x24a4b21015553db6b8cc35ca7a96c421fc103f80'
  copies: 8
  family: 240934c74d55d6f79d6573b273131985
  upgradeable: 'yes'
  admin: '0x2f3dde0c11124d76ac80b93f534ff76acbbbc050'
value:
  usd: 36
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the account directly once the owner takes real code, or send its signed operations from a wallet that vouches.
evidence_level: bytecode
checks:
- id: owner-slot
  storage: '0x15a02aefa3b1365e466de3d357ed11027a72ce56'
  slot: '0x0'
  is: '0x0000000000000000000000002f3dde0c11124d76ac80b93f534ff76acbbbc050'
  says: the account's owner, in slot 0, is 0x2f3dde0c
  for:
  - evidence-1
  - what
  - whose
- id: owner-call
  call: '0x15a02aefa3b1365e466de3d357ed11027a72ce56'
  fn: owner()(address)
  is: '0x2f3dde0c11124d76ac80b93f534ff76acbbbc050'
  says: owner() returns the same address
  for:
  - what
- id: owner-code
  code: '0x2f3dde0c11124d76ac80b93f534ff76acbbbc050'
  is: empty
  says: the owner has no code and no delegation today
  for:
  - what
  - whose
- id: owner-nonce
  nonce: '0x2f3dde0c11124d76ac80b93f534ff76acbbbc050'
  is: 0
  says: the owner has never sent a transaction itself; it acts through user operations
  for:
  - notes
- id: initialized
  storage: '0x15a02aefa3b1365e466de3d357ed11027a72ce56'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the account is initialized, so initialize cannot set another owner
  for:
  - notes
- id: uop-ecdsa
  bytecode: '0x24a4b21015553db6b8cc35ca7a96c421fc103f80'
  has: 5b7f19457468657265756d205369676e6564204d6573736167653a0a3332000000006000908152601c829052603c8120610a336109f661014086018661165c565b8080601f016020809104026020016040519081016040528093929190818152602001838380828437600092019190915250859392505061090d9050565b6000546001600160a01b03908116911614610a5257600191505061040356
  says: validateUserOp prefixes the user-operation hash, recovers it with ECDSA and returns 1 (failed) unless the
    signer equals the owner in slot 0
  for:
  - action
  - evidence-1
  - justification
  - what
- id: erc1271-owner
  bytecode: '0x24a4b21015553db6b8cc35ca7a96c421fc103f80'
  has: 5b6000546001600160a01b0391821691160361046e5750630b135d3f60e11b61047956
  says: isValidSignature returns the ERC-1271 magic value only when the recovered signer equals the owner in slot
    0
  for:
  - what
- id: ecrecover
  bytecode: '0x24a4b21015553db6b8cc35ca7a96c421fc103f80'
  has: 60019060a0016020604051602081039080840390855afa
  says: the recovery is a staticcall to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: only-owner-or-ep
  bytecode: '0x24a4b21015553db6b8cc35ca7a96c421fc103f80'
  has: 5b6000546001600160a01b0316331480610cec5750336001600160a01b037f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d278916145b6109b4
  says: execute accepts the caller if it is the owner in slot 0 or the EntryPoint v0.6, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-owner
  bytecode: '0x24a4b21015553db6b8cc35ca7a96c421fc103f80'
  has: 5b6000546001600160a01b031633146109b457
  says: upgrades are authorised only for the owner calling directly
  for:
  - notes
- id: no-owner-setter
  selector: '0x24a4b21015553db6b8cc35ca7a96c421fc103f80'
  fn: transferOwnership(address)
  absent: true
  says: the account has no transferOwnership function
  for:
  - notes
- id: exec-direct-owner
  call: '0x15a02aefa3b1365e466de3d357ed11027a72ce56'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x2f3dde0c11124d76ac80b93f534ff76acbbbc050'
  is: 0x
  says: the owner can call execute directly, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-direct-other
  call: '0x15a02aefa3b1365e466de3d357ed11027a72ce56'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: not Owner or EntryPoint
  says: another caller cannot call execute
  for:
  - evidence-2
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x15a02aefa3b1365e466de3d357ed11027a72ce56'
  is: '3320911347547125'
  says: the account holds 0.0033 ETH
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x15a02aefa3b1365e466de3d357ed11027a72ce56'
  is: '30444114'
  says: the account holds 30.44 USDT
  for:
  - whose
- id: userop-tx
  tx: '0x1983c11968feb61d65025aa2108689c08571f0ccf47997e9277357367911a1c6'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a handleOps transaction to the EntryPoint v0.6 that succeeded
  for:
  - evidence-3
- id: userop-log
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  from: 18989101
  to: 18989101
  min: 1
  has: 00000000000000000000000015a02aefa3b1365e466de3d357ed11027a72ce56
  says: in that block the EntryPoint logged a user operation whose sender is this account
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: validate-sel
  bytecode: '0x24a4b21015553db6b8cc35ca7a96c421fc103f80'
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
  call: '0x15a02aefa3b1365e466de3d357ed11027a72ce56'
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
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-15a02aef, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-35, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 account (EntryPoint v0.6, unverified implementation 0x24a4b210): user operations and ERC-1271
    signatures accept only the owner''s ECDSA signature; the owner keeps execute and upgradeToAndCall as direct
    calls. Moved from PQ-17 to PQ-19, INFORMATIONAL, candidate on bytecode. Refuter agreed.'
- who: "reader-35"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp and isValidSignature compare an ECDSA-recovered signer with the slot-0 owner (bytecode checks); execute runs for the owner calling directly and refuses others (eth_call checks)"
  claims: "fe7fc5e5225d899807336b7205562b7ea37e7a4a7510c900543a4459d3d70d42"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "ab59ce403c78768ee4d395a79c38d729d6c5bed842b3179b8bb5d39383d61598"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "fe2af59f0e935651f352ea5cf3958ca5867edae0461970701ef76be54c73b00e"
related: []
---

## What happens

This ERC-4337 smart account accepts user operations and app signatures when ECDSA recovers its one stored owner, who can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- The [account code](https://etherscan.io/address/0x24a4b21015553db6b8cc35ca7a96c421fc103f80#code) recovers a user operation's signer with ECDSA and compares it with the stored owner.
- The [account](https://etherscan.io/address/0x15a02aefa3b1365e466de3d357ed11027a72ce56) runs execute for a direct call from its owner and refuses other callers except the EntryPoint.
- Its owner has used it through [signed user operations](https://etherscan.io/tx/0x1983c11968feb61d65025aa2108689c08571f0ccf47997e9277357367911a1c6) relayed by the EntryPoint.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to unverified implementation 0x24a4b210, an ERC-4337 account for EntryPoint v0.6 (0x5ff137d4) in the style of SimpleAccount with OpenZeppelin 5 UUPS. Its owner sits in slot 0 (0x2f3dde0c, no code, nonce 0); the account is initialized, so initialize cannot run again. validateUserOp (0x9b6) hashes the user-operation hash with the Ethereum signed-message prefix, recovers it with ECDSA (tryRecover, staticcall to address 1 with all gas, 0xf6c) and returns 1 (signature failed) unless it equals the owner. isValidSignature (0x44b) recovers the raw hash and returns the ERC-1271 magic value only if it equals the owner. execute is gated by owner-or-EntryPoint (0xcab): the owner calling directly needs no signature. upgradeToAndCall is gated by the owner as caller only (0xaac). No function replaces the owner (no transferOwnership); the owner can change the logic only by an upgrade it calls directly.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: 0x1626ba7e appears in the implementation only once, in the dispatcher (the account's own isValidSignature); nothing asks the owner's code.
- Ruled out: a key the account refuses until it is replaced (rotate-signer-before-migrating): the owner keeps execute and upgradeToAndCall by direct call, so only the signed path is lost.
- Ruled out: a break with nobody migrating: the recovery forwards all gas (GAS before STATICCALL), no fixed amount; the study lists no replay for this code.
- Ruled out: an unused implementation: this address is an initialized proxy with its own owner and holdings.
- Ruled out: the template's SignatureChecker reading (Circle modular account): this implementation has no ERC-1271 call to the owner; the removal note does not apply to this code.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
