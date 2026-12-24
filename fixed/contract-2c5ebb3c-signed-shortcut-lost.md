---
id: contract-2c5ebb3c-signed-shortcut-lost
format: 2
title: ERC-4337 wallet's bundled operations stop if its owner account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  code: bytecode
  code_url: https://etherscan.io/address/0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1#code
  proxy_of: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4d78cd2f09250293a5d2a73a6463cc162dc1bcd0'
value:
  usd: 2
  whose: users
  basis: held
activity: {}
impact: liveness
action: Before the owner account takes real code, upgrade the wallet to logic that asks the owner via ERC-1271,
  or call it directly.
evidence_level: bytecode
checks:
- id: owner
  call: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  fn: owner()(address)
  is: '0x4d78cd2f09250293a5d2a73a6463cc162dc1bcd0'
  says: the wallet's owner is 0x4d78...bcd0
  for:
  - evidence-1
  - what
  - whose
- id: entrypoint
  call: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the wallet trusts the ERC-4337 entry point v0.6
  for:
  - what
- id: vuo-bad
  call: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1000000000000000000000000000000000000000000000000000000000000003a000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: validateUserOp returns 1 (validation failed) for a valid signature from a key that is not the owner
  for:
  - evidence-1
  - justification
  - what
- id: ep-only
  call: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000002c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1000000000000000000000000000000000000000000000000000000000000003a000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not from EntryPoint'
  says: validateUserOp answers only the entry point
  for:
  - what
- id: ecdsa-str
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: the implementation uses the ECDSA recovery library
  for:
  - what
- id: nonce-ep
  call: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  fn: getNonce()(uint256)
  is: '58'
  says: the entry point has run 58 operations for this wallet
  for:
  - evidence-1
- id: exec-owner
  call: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  data: '0xb61d27f60000000000000000000000004d78cd2f09250293a5d2a73a6463cc162dc1bcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x4d78cd2f09250293a5d2a73a6463cc162dc1bcd0'
  is: 0x
  says: execute succeeds when the owner calls it directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-x
  call: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  data: '0xb61d27f60000000000000000000000004d78cd2f09250293a5d2a73a6463cc162dc1bcd0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute refuses callers other than the owner and the entry point
  for:
  - evidence-2
- id: upg-owner
  call: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  data: '0x3659cfe6000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  from: '0x4d78cd2f09250293a5d2a73a6463cc162dc1bcd0'
  is: 0x
  says: upgradeTo succeeds when the owner calls it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-x
  call: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  data: '0x3659cfe6000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: upgradeTo refuses other callers
  for:
  - evidence-2
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  is: '1129396677530739'
  says: the wallet holds 0.00113 ETH
  for:
  - whose
- id: no-transfer
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership function
  for:
  - notes
- id: no-setowner
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: setOwner(address)
  absent: true
  says: no setOwner function
  for:
  - notes
- id: init-closed
  call: '0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1'
  fn: initialize(address)
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: the owner cannot be set again through initialize
  for:
  - notes
- id: gas-fwd
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 0390855afa
  says: the recovery's STATICCALL forwards all remaining gas
  for:
  - notes
- id: owner-bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4d78cd2f09250293a5d2a73a6463cc162dc1bcd0'
  is: '0'
  says: the owner account holds no ETH
  for:
  - notes
- id: owner-nonce
  nonce: '0x4d78cd2f09250293a5d2a73a6463cc162dc1bcd0'
  is: 0
  says: the owner key has sent no transaction itself
  for:
  - notes
- id: owner-code
  code: '0x4d78cd2f09250293a5d2a73a6463cc162dc1bcd0'
  is: empty
  says: the owner account has no code at the block
  for:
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-2c5ebb3c, the row's refuter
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
  claims: "e69460954fe3172a1d578bbe67ae1656b7b9faf916a6b9a7ee0333a5c1f753e7"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the other findings are copies at other addresses."
  claims: "d2b02da7534da0abb6c7f6445adac1b553e1e3fb555d1453cd3a1cdc9f497b41"
related: []
---

## What happens

This smart wallet runs operations from the ERC-4337 entry point when its one owner key signs them with ECDSA; the owner can also call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [The wallet](https://etherscan.io/address/0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1#code) rejects an operation signed by a key other than its owner, and the entry point has run 58 of its operations.
- [The wallet](https://etherscan.io/address/0x2c5ebb3ca2bdbb1ce2c231484b2832c9d6aaa4c1#code) runs execute and upgradeTo for its owner and refuses other callers.

## Reviewer notes

### Mechanism

The address is an ERC1967Proxy whose implementation slot points to unverified code 0xf0bfad0c, a SimpleAccount v0.6 shape (entryPoint() returns 0x5ff137d4, owner() returns 0x4d78...bcd0). validateUserOp answers only the entry point (other callers revert 'account: not from EntryPoint'); it recovers the signer with the ECDSA library (its 'ECDSA: invalid signature' string is in the code) and returns 1, a failed validation, for a well-formed signature from another key. execute and executeBatch accept the entry point or the owner ('account: not Owner or EntryPoint'); upgradeTo accepts the owner ('only owner' for others). No owner setter exists, so only an upgrade replaces the owner. Under EIP-8151 an owner with real code no longer validates operations; it keeps execute and upgradeTo by calling directly, through its own code or a frame transaction.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a function that replaces the owner: transferOwnership(address) and setOwner(address) are absent from the code; initialize reverts as already initialized.
- Ruled out: a fixed gas amount for the recovery: the recovery's STATICCALL forwards GAS (bytes 0390855afa), so nothing breaks with nobody migrating.
- Ruled out: the owner key at the block: it has sent no transaction (nonce 0), holds no ETH and has no code, so it is presumed live and signs only operations.
- Ruled out: other proxies running implementation 0xf0bfad0c have rows of their own in this lane; this card is this address alone.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
