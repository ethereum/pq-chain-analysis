---
id: contract-99621697-signed-shortcut-lost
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
  address: '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  code: bytecode
  code_url: https://etherscan.io/address/0x996216975f7d51907738cde652ddf5db9a3fe6d4#code
  proxy_of: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  copies: 1
  upgradeable: 'yes'
  admin: '0xcf18c74e060080111040ce7d691d34461cf7756a'
value:
  usd: 117
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the owner account takes real code, call execute directly, or upgrade to code that asks an owner with
  code by ERC-1271.
evidence_level: bytecode
checks:
- id: owner
  call: '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  fn: owner()(address)
  is: '0xCF18C74e060080111040cE7d691D34461cf7756A'
  says: the account's owner at the block
  for:
  - evidence-1
  - what
  - whose
- id: owner-code
  code: '0xcf18c74e060080111040ce7d691d34461cf7756a'
  is: empty
  says: the owner is a plain address with no code
  for:
  - notes
- id: owner-nonce
  nonce: '0xcf18c74e060080111040ce7d691d34461cf7756a'
  is: 0
  says: the owner key has never sent a transaction itself; it signs user operations
  for:
  - notes
- id: impl
  storage: '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  says: the proxy runs the implementation 0xf0bfad0c
  for:
  - notes
- id: vuo-reject
  call: '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  data: '0x3a871cdd000000000000000000000000000000000000000000000000000000000000006011111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000996216975f7d51907738cde652ddf5db9a3fe6d40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: validateUserOp, called by the EntryPoint with a valid signature from another key, returns 1 (signature failed)
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-text
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the implementation holds OpenZeppelin ECDSA's revert texts
  for:
  - what
- id: prefix
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 457468657265756d205369676e6564204d6573736167653a
  says: the implementation hashes with the Ethereum Signed Message prefix
  for:
  - what
- id: no-1271
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 1626ba7e
  absent: true
  says: the implementation holds no ERC-1271 isValidSignature selector
  for:
  - action
  - what
- id: no-1271-legacy
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 20c13b0b
  absent: true
  says: the implementation holds no legacy isValidSignature selector
  for:
  - notes
- id: exec-owner
  call: '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0xcf18c74e060080111040ce7d691d34461cf7756a'
  is: 0x
  says: the owner can call execute directly with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts: true
  says: another caller cannot call execute
  for:
  - evidence-2
  - what
- id: upg-owner
  call: '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  data: '0x3659cfe6000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  from: '0xcf18c74e060080111040ce7d691d34461cf7756a'
  is: 0x
  says: the owner can call upgradeTo directly
  for:
  - action
  - justification
  - what
- id: upg-other
  call: '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  data: '0x3659cfe6000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another caller cannot upgrade
  for:
  - what
- id: ops
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  - 0
  is: '11'
  says: the account has run 11 user operations through EntryPoint v0.6
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  is: '64812006076165313'
  says: the account holds 0.0648 ETH
  for:
  - evidence-3
  - whose
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
  is: '4459122254881124'
  says: the account has 0.0045 ETH deposited at the EntryPoint
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x996216975f7d51907738cde652ddf5db9a3fe6d4'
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-99621697, the row's refuter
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
  claims: "e692bd2890bf2d48327f6c8533b989df56b3468760ac4227f922b3d43249053e"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "8fcb4d763aa1630af4e41feda2c385e5d410a5cf443cb9c642b1914365a8c619"
related: []
---

## What happens

This ERC-4337 smart account accepts a signed user operation when ECDSA recovers its owner, who can also call execute or upgrade it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x996216975f7d51907738cde652ddf5db9a3fe6d4#code) fails an operation whose signature recovers an address other than the owner.
- [execute](https://etherscan.io/address/0x996216975f7d51907738cde652ddf5db9a3fe6d4#code) accepts a direct call from the owner and refuses other callers.
- The [account](https://etherscan.io/address/0x996216975f7d51907738cde652ddf5db9a3fe6d4#code) holds 0.065 ETH plus a 0.0045 ETH EntryPoint deposit, and has run 11 user operations.

## Reviewer notes

### Mechanism

The address is an ERC1967Proxy whose implementation slot points to 0xf0bfad0c5fd362b733f67514ea097cc5f616e476, unverified code whose selectors and revert texts match eth-infinitism's SimpleAccount for EntryPoint v0.6 (validateUserOp, execute, executeBatch, initialize, UUPS upgradeTo/upgradeToAndCall, getDeposit, addDeposit, withdrawDepositTo). Slot 0 holds the initialized flag and the owner 0xcf18c74e060080111040ce7d691d34461cf7756a, a plain address with nonce 0 that signs user operations. validateUserOp, callable only by the EntryPoint, hashes the userOpHash with the Ethereum Signed Message prefix, recovers it with OpenZeppelin ECDSA and returns 1 (failed) unless the result equals the owner; a call with a signature of another key returns 1 at the block. execute is gated by 'account: not Owner or EntryPoint', so the owner calls it directly (an eth_call from the owner succeeds, from 0xdead reverts). upgradeTo is gated by 'only owner' and succeeds from the owner. No function other than an upgrade changes the owner. The EntryPoint nonce of the account is 11, so the signed path is in use.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (PQ-17): the owner keeps the value-moving act by a direct call to execute and can upgrade directly, so only the signed shortcut is lost.
- Ruled out: an ERC-1271 path for an owner with code: neither isValidSignature selector (1626ba7e, 20c13b0b) is in the implementation code.
- Ruled out: a dormant or closed path: the account is initialized with an owner, and the EntryPoint nonce is 11.
- Ruled out: an unused address: the account holds 0.065 ETH and has an EntryPoint deposit; the dossier lists no copies of the proxy code.
- Ruled out: a rated break with nobody migrating: the dossier lists no replays for this address and the code shows no fixed gas amount found by this reading; not checked further.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
