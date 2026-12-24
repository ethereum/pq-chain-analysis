---
id: contract-9b89b4d4-signed-shortcut-lost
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
  address: '0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73'
  code: bytecode
  code_url: https://etherscan.io/address/0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73#code
  proxy_of: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2ded8e0b7f8b1d8d311bbf1259cede29e0747423'
value:
  usd: 1
  whose: users
  basis: held
activity: {}
impact: liveness
action: Call execute directly from the owner account, or move the funds out, before giving that account real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  says: the proxy runs the code at 0xf0bfad0c
  for:
  - notes
- id: vuo
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the account code has the ERC-4337 v0.6 validateUserOp
  for:
  - justification
  - what
- id: ecdsa
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: '0x45434453413a20696e76616c6964207369676e6174757265'
  says: 'the account code carries OpenZeppelin ECDSA''s ''ECDSA: invalid signature'' revert'
  for:
  - justification
  - what
- id: no1271
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account code has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: reject
  call: '0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73'
  from: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  data: '0x3a871cdd0000000000000000000000000000000000000000000000000000000000000060111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000000000000000000000000000009b89b4d456811e5bbe4718360dbe6ec04c11bd730000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a user operation signed by a key other than the owner fails validation
  for:
  - evidence-1
  - justification
  - what
- id: direct
  call: '0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73'
  from: '0x2ded8e0b7f8b1d8d311bbf1259cede29e0747423'
  data: '0xb61d27f60000000000000000000000002ded8e0b7f8b1d8d311bbf1259cede29e0747423000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  is: 0x
  says: execute runs on a direct call from the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: notowner
  call: '0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73'
  from: '0x000000000000000000000000000000000000dead'
  data: '0xb61d27f60000000000000000000000002ded8e0b7f8b1d8d311bbf1259cede29e0747423000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute refuses a caller that is neither the owner nor the entry point
  for:
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73'
  fn: owner()(address)
  is: '0x2ded8e0b7f8b1d8d311bbf1259cede29e0747423'
  says: the account's owner is one key at the block
  for:
  - action
  - evidence-2
  - what
  - whose
- id: ownercode
  code: '0x2ded8e0b7f8b1d8d311bbf1259cede29e0747423'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: ep
  call: '0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account uses the ERC-4337 v0.6 entry point
  for:
  - what
- id: upgrade
  call: '0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73'
  from: '0x2ded8e0b7f8b1d8d311bbf1259cede29e0747423'
  data: '0x3659cfe6000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  is: 0x
  says: the owner can upgrade the account by a direct call
  for:
  - notes
- id: gasfwd
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: '0x6020604051602081039080840390855afa'
  says: the recovery's STATICCALL forwards all remaining gas
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73'
  is: '509698785147029'
  says: the account holds about 0.0005 ETH
  for:
  - action
  - whose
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
- who: r-9b89b4d4, the row's refuter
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
    only for the owner''s ECDSA key (live: six user operations), no ERC-1271, no owner setter; the owner can still
    call execute and upgradeTo directly, so it is signed-shortcut-lost (PQ-19): moved, as on the filed card simpleaccount-a1a94785.
    About 0.0005 ETH held; EntryPoint deposit not counted. Candidate. INFORMATIONAL. Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 v0.6 SimpleAccount-style proxy of unverified 0xf0bfad0c (bytecode): signed operations count only for the owner's ECDSA key (live: six user operations), no ERC-1271, no owner setter; the ow..."
  claims: "5dd8a581dd86ebf8cef78421c1a2227eecab73d1e000fc1d9a98ef728d1f038f"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "a8570552d9aad4b7e2d5596ccaf4e3b2fe795ec354ac50829a76b3d304fd5858"
related: []
---

## What happens

This ERC-4337 smart account runs operations when its owner signs them with ECDSA; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [account code](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) has no ERC-1271 check; a user operation signed by a key other than the owner fails.
- The [account](https://etherscan.io/address/0x9b89b4d456811e5bbe4718360dbe6ec04c11bd73) runs execute on a direct call from its owner and refuses other callers.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy (slot read at the block) to unverified code at 0xf0bfad0c whose selectors and revert strings match the eth-infinitism SimpleAccount for EntryPoint v0.6: validateUserOp (0x3a871cdd), execute, executeBatch, upgradeTo, upgradeToAndCall, owner, entryPoint, and the strings 'account: not from EntryPoint', 'account: not Owner or EntryPoint', 'only owner' and 'ECDSA: invalid signature'. validateUserOp, called from the entry point with a user operation signed by a key other than the owner, returns 1 (signature failure) at the block. The recovery is a STATICCALL that forwards all remaining gas, so no fixed gas amount. There is no ERC-1271 selector, so an owner with real code cannot sign. execute accepts a direct call from the owner (the call returns at the block) and refuses other callers; upgradeTo from the owner also returns, so the owner can replace the code (and with it the signer) without a signature. The account has no pause, phase or other guard on the signed path: it is open at the block. The owner 0x2ded8e0b is an account without code and with nonce 0, presumed live; the account holds about 0.0005 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only: the owner keeps control by a direct call to execute and upgradeTo, both of which return when called from the owner at the block.
- Ruled out: a fixed gas amount for the recovery: the recovery's STATICCALL forwards GAS (bytecode ...855afa), and no 3,000 gas constant (610bb8) is in the code.
- Ruled out: other copies: the dossier lists none, and no other row of the review names the implementation 0xf0bfad0c; this card covers this proxy alone.
- Ruled out: a setter for the owner other than an upgrade: the code has no setOwner-style selector; the selectors are those of SimpleAccount.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
