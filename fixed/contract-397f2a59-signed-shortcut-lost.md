---
id: contract-397f2a59-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations after moving to real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  code: bytecode
  code_url: https://etherscan.io/address/0x397f2a590b6e943084594f202a61cf414cd64a42#code
  proxy_of: '0x143267e334cc338eb22ac118747074b3cbf5ddf6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell the owner to call execute directly once its account has real code, or to replace the key with proposeOwner
  and acceptOwnership first.
evidence_level: bytecode
checks:
- id: proxy-code
  code: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  is: contract
  bytes: 845
  says: this address runs 845 bytes of contract code at the block
  for:
  - notes
- id: impl-slot
  storage: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x143267e334cc338eb22ac118747074b3cbf5ddf6'
  says: the proxy names this implementation in its EIP-1967 slot
  for:
  - notes
- id: impl-code
  code: '0x143267e334cc338eb22ac118747074b3cbf5ddf6'
  is: contract
  bytes: 15331
  says: the implementation holds 15,331 bytes of contract code at the block
  for:
  - notes
- id: owner
  call: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  fn: owner()(address)
  is: '0x4e9D55F143a28Aa6B4ef07AF2FB67E58150aaBc3'
  says: the account in use has this owner key at the block
  for:
  - action
  - evidence-3
  - what
- id: owner-code
  code: '0x4e9d55f143a28aa6b4ef07af2fb67e58150aabc3'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: slot0
  storage: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  slot: '0x00'
  is: '0x000000000000000000004e9d55f143a28aa6b4ef07af2fb67e58150aabc30001'
  says: slot 0 holds the owner key, at bits 16 to 176, and the initialized flag
  for:
  - action
  - evidence-1
  - what
- id: entrypoint
  call: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  fn: entryPoint()(address)
  is: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  says: the account's entry point is the ERC-4337 v0.6 entry point
  for:
  - evidence-3
  - what
- id: userops
  call: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  fn: getNonce()(uint256)
  is: 3
  says: the entry point has processed three user operations for this account
  for:
  - evidence-3
- id: deposit
  call: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  fn: getDeposit()(uint256)
  is: 79378614753126
  says: the account keeps an entry-point deposit of 79,378,614,753,126 wei
  for:
  - evidence-3
- id: sig-owner
  call: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  override:
    '0x397f2a590b6e943084594f202a61cf414cd64a42':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: a key placed in the owner slot validates the user operation
  for:
  - evidence-1
  - justification
  - what
- id: sig-other
  call: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x5FF137D4b0FDCD49DcA30c7CF57E578a026d2789'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the same operation fails while the stored owner is a different key
  for:
  - evidence-1
  - justification
  - what
- id: sig-refused
  call: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  data: '0x3a871cdd00000000000000000000000000000000000000000000000000000000000000601111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000001c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041625704c33dc9ef0c81f521cfac3a731f33800a8a7a99341b638d8e0c64607a3c285d904e2355a2c7da1b4e53673028fcd2de2553f845475df3e191d9c4a874371c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'account: not from EntryPoint'
  says: only the entry point may ask the account to validate an operation
  for:
  - what
- id: execute-owner
  call: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  - 0x
  from: '0x4e9D55F143a28Aa6B4ef07AF2FB67E58150aaBc3'
  is: null
  says: the owner makes the account call another address directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute-refused
  call: '0x397f2a590b6e943084594f202a61cf414cd64a42'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x1111111111111111111111111111111111111111'
  - 0
  - 0x
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: 'account: not Owner or EntryPoint'
  says: execute refuses a caller that is neither the owner nor the entry point
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x143267e334cc338eb22ac118747074b3cbf5ddf6'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code has no ERC-1271 isValidSignature entry
  for:
  - evidence-1
  - what
- id: ethsigned
  bytecode: '0x143267e334cc338eb22ac118747074b3cbf5ddf6'
  has: '0x19457468657265756d205369676e6564204d6573736167653a0a3332'
  says: the code builds the eth-signed message hash of the operation hash
  for:
  - evidence-1
  - what
- id: eip
  ref: https://raw.githubusercontent.com/ethereum/EIPs/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: the change keeps a recovery for an EIP-7702 delegation and drops it for real code
  for:
  - what
- id: propose-fn
  selector: '0x143267e334cc338eb22ac118747074b3cbf5ddf6'
  fn: proposeOwner(address)
  says: the code carries the function that proposes a new owner key
  for:
  - action
- id: accept-fn
  selector: '0x143267e334cc338eb22ac118747074b3cbf5ddf6'
  fn: acceptOwnership()
  says: the code carries the function by which a new owner key takes over
  for:
  - action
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-397f2a59, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-70, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ERC-4337 account proxy 0x397f2a59 (845 bytes, EIP-1967 to the unverified 15,331-byte account implementation,
    the address in use: owner 0x4e9D..., 3 user operations, entry-point deposit 79,378,614,753,126 wei): validateUserOp
    is EntryPoint-only, recovers with ECDSA over the eth-signed user operation hash and compares the recovered address
    with the stored owner, while execute and executeBatch let the owner act directly through the same paths; neither
    ERC-1271 selector is present, and the owner can hand the account over with proposeOwner/acceptOwnership (the
    replacement must be an EOA). Moved from PQ-17 to PQ-19, INFORMATIONAL: only the signed user-operation path is
    lost by the owner''s own migration. Fix: tell the owner to use execute directly after migrating. The refuter
    agreed.'
- who: "reader-70"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The checks re-run: the proxy's implementation and admin slots, the owner and its empty code, slot 0, the entry point and nonce and deposit reads, validateUserOp refused for a non-entry-point caller and its signature compared with the owner, execute and executeBatch open to the owner and refused to a stranger, upgradeTo and its owner guard, proposeOwner and acceptOwnership, and both ERC-1271 selectors absent. PQ-19 INFORMATIONAL follows: only the signed user-operation path is lost, by the owner's own migration."
  claims: "8bac5ae4910e90c431a155b70e66a4c6b37dc6029a54f12cc2313758ea775888"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "5d52bdee5beb5a86ea9346bfcd5f05efa38628dc827f00d1a3c2cf552eefeb7b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "f179c14fa3d9ca48487a17b45925a75f6fbe118c51b983db51a1aea4bc3a6807"
related: []
---

## What happens

This account runs a user operation when ECDSA recovers its stored owner from the operation hash; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [validateUserOp](https://etherscan.io/address/0x143267e334cc338eb22ac118747074b3cbf5ddf6#code) recovers the operation hash with ECDSA and returns success only when the result is the owner stored in slot 0; the code has no ERC-1271 entry.
- [execute](https://etherscan.io/address/0x397f2a590b6e943084594f202a61cf414cd64a42#code) runs a call for the owner directly and refuses every caller but the owner and the entry point.
- [The account](https://etherscan.io/address/0x397f2a590b6e943084594f202a61cf414cd64a42#code) has its owner set, a nonce of 3 user operations and an entry-point deposit, so it is in use.

## Reviewer notes

### Mechanism

The code is unverified, so this reads the runtime bytecode; the proxy delegates to 0x143267e3. validateUserOp (0x3a871cdd) requires msg.sender to be the ERC-4337 v0.6 entry point, builds the eth-signed message hash of the operation hash (the '\x19Ethereum Signed Message:\n32' prefix is in the code), recovers the signer with the ECDSA library and returns success only when the recovered address equals the owner packed into slot 0 at bits 16 to 176. The same slot holds the owner that proposeOwner and acceptOwnership replace. execute (0xb61d27f6) and executeBatch (0x18dfb3c7) accept the owner or the entry point as caller, so the owner can make the account call anything directly, without a signature. No ERC-1271 selector is in the code. Under EIP-8151 the precompile returns nothing for a recovered account whose raw code is not a delegation indicator, so a user operation signed by an owner with real code fails validation; an owner with a 7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for the owner: the code has no isValidSignature entry (no-1271), and a user operation signed by a key that is not the stored owner returns failure (sig-other).
- Ruled out: A fixed gas amount on the recovery: the code calls the ecrecover builtin, which forwards all gas.
- Ruled out: A signature another party relies on and the account checks later: the signature is checked in validateUserOp for the operation the entry point is executing.
- Ruled out: A dormant account: the owner is set, three user operations have gone through the entry point and the account keeps an entry-point deposit (owner, userops, deposit).
- Ruled out: A key that has to be rotated: the owner can also make the same calls by calling execute directly, so this is a lost signed shortcut, not a key that must be replaced first (it can be replaced with proposeOwner and acceptOwnership).
- Ruled out: The implementation 0x143267e3 was never set up on its own and is a row of its own; this card is the proxy's.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
