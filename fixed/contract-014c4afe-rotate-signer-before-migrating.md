---
id: contract-014c4afe-rotate-signer-before-migrating
format: 2
title: Smart account stops working if its owner key's account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x014c4afed8485a059d42be0ed08731cf9dae6f47'
  code: bytecode
  code_url: https://etherscan.io/address/0x014c4afed8485a059d42be0ed08731cf9dae6f47#code
  proxy_of: '0xd55c11b685e0a63894bff7563424af0d5f5f93a2'
  copies: 28
  family: 8d3fc40d22f764b32dfb1bccd0885dc0
  upgradeable: 'yes'
  admin: '0xab02c97c92288cf622b47a37aefb899c1d47476c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a recovery key with setRecoverOwner and move ownership with transferOwnershipBySignature before the
  owner key's account takes real code.
evidence_level: bytecode
checks:
- id: owner
  call: '0x014c4afed8485a059d42be0ed08731cf9dae6f47'
  fn: owner()(address)
  is: '0xab02c97c92288cf622b47a37aefb899c1d47476c'
  says: the stored owner key
  for:
  - what
- id: owner-eoa
  code: '0xab02c97c92288cf622b47a37aefb899c1d47476c'
  is: empty
  says: the owner key's account has no code at the block
  for:
  - justification
  - what
- id: ext
  call: '0x014c4afed8485a059d42be0ed08731cf9dae6f47'
  fn: externalSigner()(address)
  is: '0x494a59dce0c92d87adbaad604db09e40cbe125c7'
  says: the co-signer is set
  for:
  - what
- id: recover-unset
  call: '0x014c4afed8485a059d42be0ed08731cf9dae6f47'
  fn: recoverOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no recovery owner is set at the block
  for:
  - action
- id: owner-cmp
  bytecode: '0xd55c11b685e0a63894bff7563424af0d5f5f93a2'
  has: 5b60005473ffffffffffffffffffffffffffffffffffffffff9081169116146117d957
  says: the operation check compares the ECDSA-recovered address with the owner in slot 0
  for:
  - evidence-1
  - justification
  - what
- id: ext-branch
  bytecode: '0xd55c11b685e0a63894bff7563424af0d5f5f93a2'
  has: 5b60008061168760015473ffffffffffffffffffffffffffffffffffffffff1690565b73ffffffffffffffffffffffffffffffffffffffff16036116b357
  says: the operation check takes the co-signed branch when the external signer in slot 1 is set
  for:
  - evidence-1
  - what
- id: ext-cmp
  bytecode: '0xd55c11b685e0a63894bff7563424af0d5f5f93a2'
  has: 5b7f1626ba7e0000000000000000000000000000000000000000000000000000000061181960015473ffffffffffffffffffffffffffffffffffffffff169056
  says: after the owner check, the external signer in slot 1 is asked through isValidSignature
  for:
  - evidence-1
  - what
- id: exec-ep
  call: '0x014c4afed8485a059d42be0ed08731cf9dae6f47'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x000000000000000000000000000000000000dead'
  - 0
  - 0x
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not from EntryPoint'
  says: execute runs only for the entry point, after a validated operation
  for:
  - what
- id: setrec-self
  call: '0x014c4afed8485a059d42be0ed08731cf9dae6f47'
  fn: setRecoverOwner(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only self
  says: setRecoverOwner can be called only by the account itself, through an operation the owner signs
  for:
  - action
  - justification
- id: xfer-sel
  selector: '0xd55c11b685e0a63894bff7563424af0d5f5f93a2'
  fn: transferOwnershipBySignature(address,uint48,bytes)
  says: the code has a function that replaces the owner on a signature
  for:
  - action
- id: xfer-cmp
  bytecode: '0xd55c11b685e0a63894bff7563424af0d5f5f93a2'
  has: 5b60025473ffffffffffffffffffffffffffffffffffffffff90811691161461
  says: the ownership transfer compares the recovered signer with the recovery owner in slot 2
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x014c4afed8485a059d42be0ed08731cf9dae6f47'
  is: 0
  says: the account holds no ETH
  for:
  - what
- id: deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x014c4afed8485a059d42be0ed08731cf9dae6f47'
  is: 0
  says: the account has no deposit at the entry point
  for:
  - what
- id: uop-tx
  tx: '0x5137418df25b7b6c03aef365eb26589ab5f640351bfb68e9dd1aa44f1f719192'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a transaction to the ERC-4337 entry point that succeeded
  for:
  - evidence-2
- id: uop-log
  logs: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - null
  - '0x000000000000000000000000014c4afed8485a059d42be0ed08731cf9dae6f47'
  from: 24189263
  to: 24189263
  count: 1
  says: the entry point logged an operation of this account in that block
  for:
  - evidence-2
- id: validate-sel
  bytecode: '0xd55c11b685e0a63894bff7563424af0d5f5f93a2'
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
  call: '0x014c4afed8485a059d42be0ed08731cf9dae6f47'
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
- who: r-014c4afe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Unverified ERC-4337 smart account: operations run only when the stored owner key signs with ECDSA
    and an external co-signer approves through ERC-1271; the owner can hand ownership to a new key via a recovery
    owner and transferOwnershipBySignature. INFORMATIONAL PQ-17 notice, not LOW. The co-signer 0x494a59dc has its
    own ECDSA signers, outside this card. Bytecode evidence, so a candidate. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares the ECDSA signer with slot-0 owner then asks slot-1 co-signer via 1271; node: owner no code, recoverOwner unset, execute/setRecoverOwner reject direct calls even from the owner"
  claims: "b37efd28b7ff3c730c06781b1875fe637c5994f9a20ba09d489fce634b166a28"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "55e95be7be5a74583fceb101f89cc8b11cd98636ef68deaf1b895949d9a99d92"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "1cc9d9c38eccfa73206f73e5b22de46c7688009303bc48c571f6e2c33a8e4157"
related: []
---

## What happens

This smart account runs an operation only when its stored owner key signs it with ECDSA and a co-signer contract approves it. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7, so its wallet runs first and vouches. It holds no ETH.

## Evidence

- The [account code](https://etherscan.io/address/0xd55c11b685e0a63894bff7563424af0d5f5f93a2#code) compares the ECDSA signer with the stored owner, then asks the co-signer contract through ERC-1271.
- An [operation](https://etherscan.io/tx/0x5137418df25b7b6c03aef365eb26589ab5f640351bfb68e9dd1aa44f1f719192) of this account ran through the ERC-4337 entry point in block 24,189,263.

## Reviewer notes

### Mechanism

Unverified code; read from the implementation's bytecode. validateUserOp (onlyEntryPoint) reads the external signer from slot 1 (0x1663). When it is zero, 0x218c hashes 'MSAccount:UserOperation' with the validity window, recovers the first 65 signature bytes with OpenZeppelin ECDSA.recover (0x159a, reverts when the recovery returns nothing) and compares the result with the owner in slot 0 (0x225f). When it is set, as at the block, the same owner comparison runs (0x17a8) and the rest of the signature goes to the external signer's isValidSignature (0x17d9); both must pass. isValidSignature follows the same two steps. execute and executeBatch are onlyEntryPoint (0x15c4); setRecoverOwner, setExternalSigner, withdrawDepositTo and upgradeToAndCall are onlySelf (0x1b18, 'only self'), so they run only through an operation the owner signs. transferOwnershipBySignature (anyone may call) hashes 'MSAccount:Ownership' with the account, chain id, nonce, owner, new owner and deadline, requires the recovered signer to equal the recovery owner in slot 2 (0x13c3), asks the external signer through ERC-1271 when one is set, then writes the new owner to slot 0. The recovery owner is unset at the block, so the owner must first set one through a signed operation.

### Checks

- Header facts: this address alone, at block 26,438,999; 28 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for the owner: the owner is only compared with the ECDSA recovery (0x225f, 0x17a8); ERC-1271 is asked only of the external signer, as a second approval.
- Ruled out: a direct path: execute and executeBatch revert unless called by the entry point, and the setters and the upgrade revert unless called by the account itself.
- Ruled out: the external signer 0x494a59dce0c92d87adbaad604db09e40cbe125c7 is a contract (an EIP-1967 proxy, version ExternalSigner240621), asked through ERC-1271; EIP-8151 does not change that call here. What key its own unverified code checks is not read here and would be its own row.
- Ruled out: a key already with code: the owner 0xab02c97c92288cf622b47a37aefb899c1d47476c has no code at the block.
- Ruled out: a fixed gas amount: the recovery is called with all remaining gas (GAS before STATICCALL at 0x23bf).
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
