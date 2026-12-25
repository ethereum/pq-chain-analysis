---
id: contract-68100aa3-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations if its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  code: bytecode
  code_url: https://etherscan.io/address/0x68100aa3f9b517b54b572c055c2ff86d054f2108#code
  proxy_of: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3b5f467fa8a02476c40686295b8336e9f3f1672f'
value:
  usd: 5
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly from the owner account, or move the funds out, before giving that account real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  fn: owner()(address)
  is: '0x3b5f467fa8a02476c40686295b8336e9f3f1672f'
  says: the account's owner is one key at the block
  for:
  - action
  - what
  - whose
- id: ownercode
  code: '0x3b5f467fa8a02476c40686295b8336e9f3f1672f'
  is: empty
  says: the owner has no code at the block
  for:
  - whose
- id: ep
  call: '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - what
- id: impl
  storage: '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  says: the proxy runs implementation 0xf0bfad0c
  for:
  - notes
- id: ecdsa
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 45434453413a20696e76616c6964207369676e6174757265
  says: 'the implementation recovers signatures with OpenZeppelin ECDSA (its revert string ''ECDSA: invalid signature'')'
  for:
  - evidence-1
  - justification
  - what
- id: othersig
  call: '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060abababababababababababababababababababababababababababababababab000000000000000000000000000000000000000000000000000000000000000000000000000000000000000068100aa3f9b517b54b572c055c2ff86d054f21080000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041bc8c86d565a76098dbd45c51f4c84195fc1b2a10f340792855b26da1c93774de3829f56949cc5b39f13d16e65bf0baa3a4cae5df6b3cb10a42b10eae535449dc1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: validateUserOp, called by the entry point with a valid ECDSA signature from a key that is not the owner,
    returns 1 (signature failure)
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  from: '0x3b5f467fa8a02476c40686295b8336e9f3f1672f'
  data: '0xb61d27f60000000000000000000000003b5f467fa8a02476c40686295b8336e9f3f1672f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute runs when the owner calls it directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notdirect
  call: '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb61d27f60000000000000000000000003b5f467fa8a02476c40686295b8336e9f3f1672f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute refuses a caller that is neither the owner nor the entry point
  for:
  - evidence-2
  - what
- id: upgradeowner
  call: '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  from: '0x3b5f467fa8a02476c40686295b8336e9f3f1672f'
  data: '0x3659cfe6000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  is: 0x
  says: the owner can upgrade the account by a direct call
  for:
  - notes
- id: upgradeother
  call: '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  from: '0x000000000000000000000000000000000000dead'
  data: '0x3659cfe6000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  reverts_with: only owner
  says: nobody but the owner can upgrade
  for:
  - notes
- id: notransfer
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: transferOwnership(address)
  absent: true
  says: no transferOwnership in the implementation
  for:
  - notes
- id: no1271
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 631626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the implementation
  for:
  - notes
- id: epnonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  - 0
  is: 4
  says: four user operations of this account have run through the entry point
  for:
  - notes
- id: deposit
  call: '0x68100aa3f9b517b54b572c055c2ff86d054f2108'
  fn: getDeposit()(uint256)
  is: 4719317536062726
  says: the account has an entry point deposit at the block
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
- who: r-68100aa3, the row's refuter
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
    only for the owner''s ECDSA key (no ERC-1271, no transferOwnership, initialize done), but the owner can still
    call execute, executeBatch and upgradeTo directly (owner calls succeed, others revert), so it is signed-shortcut-lost
    (PQ-19), not signer-upgrade-only: moved, as on the filed card simpleaccount-a1a94785. Owner has no code, nonce
    0. Candidate. INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 v0.6 SimpleAccount-style proxy of unverified 0xf0bfad0c (bytecode): signed operations count only for the owner's ECDSA key (no ERC-1271, no transferOwnership, initialize done), but the own..."
  claims: "3d7901c0adc1192a4d09c5cde09452667c835622dd6cd8ca22be473b418528e2"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "555207b3e8c762fa96939277bce1c0eac605cb988206dbde521afa9c14d9bab0"
related: []
---

## What happens

This ERC-4337 smart account runs operations when its owner key signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The account's [code](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) recovers the signer with ECDSA and rejects an operation that another key signed.
- [execute](https://etherscan.io/address/0x68100aa3f9b517b54b572c055c2ff86d054f2108#code) also runs a direct call from the owner and refuses other callers.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation slot points at 0xf0bfad0c (unverified, 9,319 bytes), an ERC-4337 account for the v0.6 entry point 0x5ff137d4 with SimpleAccount's selectors (execute, executeBatch, validateUserOp, upgradeTo, upgradeToAndCall, withdrawDepositTo) and its revert strings. validateUserOp accepts only the entry point as caller and, for a valid signature by a key other than the owner, returns 1 (signature failure); its recovery is OpenZeppelin ECDSA (revert string 'ECDSA: invalid signature' in the code). execute accepts the entry point or the owner as caller ('account: not Owner or EntryPoint'); upgradeTo accepts the owner ('only owner'). The owner 0x3b5f467f is an account without code at the block. No function sets another owner: only an upgrade, which the owner can call directly, changes the logic.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old claim): the owner keeps control without a signature, because execute and upgradeTo both run when the owner calls them directly (eth_call from the owner at the block returns without revert).
- Ruled out: rotate-signer-before-migrating: the implementation has no transferOwnership, setOwner or changeOwner selector; a new owner needs an upgrade.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature (0x1626ba7e) selector, and validateUserOp compares the recovered address with the owner.
- Ruled out: a fixed gas amount for the recovery: every STATICCALL in the implementation's disassembly is preceded by GAS, so all remaining gas is forwarded.
- Ruled out: not in use: the entry point's nonce for this account is 4 at the block, so signed operations have run, and the account holds ETH and an entry point deposit.
- Ruled out: copies: the dossier lists none; the reader's removal of implementation 0xf0bfad0c names nine other proxies of it, which are rows of their own.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
