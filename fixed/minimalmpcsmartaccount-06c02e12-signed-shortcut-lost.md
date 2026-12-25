---
id: minimalmpcsmartaccount-06c02e12-signed-shortcut-lost
format: 2
title: Smart account owner loses signed operations if its key takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the key's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x06c02e12b74ec0880fb614754cd36c94b95a84e4'
  name: MinimalMPCSmartAccount
  project: zenx-wallet
  code: verified
  code_url: https://etherscan.io/address/0x71f510656b85a869a6d3f0e2656e82bb39af29ec#code
  proxy_of: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  copies: 12
  family: fc91844d502767c3ac6481b3d0349e39
  upgradeable: 'yes'
value:
  usd: 3
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Switch the owner to direct execute calls, or upgrade to logic that asks an owner with code via ERC-1271,
  before its key takes real code.
evidence_level: source
checks:
- id: author
  source: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  line: 43
  has: '@author ZenX Wallet Team'
  says: the verified source names the ZenX Wallet Team as its author
  for:
  - project
  - what
- id: owner-doc
  source: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 85
  - 86
  has: Current MPC public key (owner)
  says: mpcPublicKey is the account's owner, so what the account holds is its owner's
  for:
  - whose
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x06c02e12b74ec0880fb614754cd36c94b95a84e4'
  is: '1999501'
  says: the account holds 1.999501 USDC of its own
  for:
  - whose
- id: userop-recover
  source: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 642
  - 643
  has: address recovered = ECDSA.recover(hash, userOp.signature);
  says: validateUserOp recovers the operation's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: userop-owner
  source: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 645
  - 647
  has: if (recovered == mpcPublicKey) {
  says: the operation is valid for the owner only when the recovered address is the stored mpcPublicKey
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 555
  - 556
  has: recovered == mpcPublicKey
  says: isValidSignature accepts a message only when ECDSA recovers mpcPublicKey
  for:
  - evidence-1
  - what
- id: direct
  source: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 735
  - 744
  has: msg.sender != mpcPublicKey &&
  says: the owner key may call execute, executeBatch and the upgrade directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: execute
  source: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 318
  - 324
  has: _requireFromEntryPointOrOwner();
  says: execute runs a call for the EntryPoint or the owner
  for:
  - action
  - evidence-2
  - what
- id: upgrade-auth
  source: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 529
  - 531
  has: _requireFromEntryPointOrOwner();
  says: an upgrade is authorised by the EntryPoint or the owner
  for:
  - action
- id: key
  call: '0x06c02e12b74ec0880fb614754cd36c94b95a84e4'
  fn: mpcPublicKey()(address)
  is: '0x675a7516d30a5fc4ebfe37e43cea485b9d9f18d3'
  says: the stored owner key
  for:
  - evidence-2
- id: key-code
  code: '0x675a7516d30a5fc4ebfe37e43cea485b9d9f18d3'
  is: empty
  says: the owner key's account has no code at the block
  for:
  - evidence-2
- id: paused
  call: '0x06c02e12b74ec0880fb614754cd36c94b95a84e4'
  fn: paused()(bool)
  is: 'false'
  says: the account is not paused
  for:
  - evidence-2
- id: ep
  call: '0x06c02e12b74ec0880fb614754cd36c94b95a84e4'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the account trusts the ERC-4337 EntryPoint v0.6
  for:
  - notes
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x06c02e12b74ec0880fb614754cd36c94b95a84e4'
  - '0'
  is: '9'
  says: the account's EntryPoint nonce is 9, so signed operations have run
  for:
  - notes
- id: oz-version
  source: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 2
  has: v5.1.0
  says: the ECDSA library is OpenZeppelin 5.1.0
  for:
  - notes
- id: recovery-fn
  source: '0x71f510656b85a869a6d3f0e2656e82bb39af29ec'
  file: contracts/Production/MinimalMPCSmartAccount.sol
  lines:
  - 386
  - 394
  has: mpcPublicKey = newOwner;
  says: executeRecovery, from the recovery module only, replaces the owner key
  for:
  - notes
- id: recovery-module
  call: '0x06c02e12b74ec0880fb614754cd36c94b95a84e4'
  fn: recoveryModule()(address)
  is: '0xf683ae388456a0731f1d8d9e5279ef8a6a556e55'
  says: a recovery module is set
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
reviews:
- who: r-06c02e12, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-45, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: ZenX MinimalMPCSmartAccount proxy: ERC-4337 operations and ERC-1271 answers recover the stored owner
    key with ECDSA only; the owner can still call execute and upgrade directly, and cannot replace its own key (only
    the recovery module can). Moved from PQ-17 to PQ-19, INFORMATIONAL. Refuter agrees; verify_card accepted. Project
    zenx-wallet from the source''s @author line.'
- who: "reader-45"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: userOps and ERC-1271 answers recover with ECDSA and compare with the owner key (userop-recover, userop-owner, erc1271); the owner can call execute directly (direct, execute)"
  claims: "13d861fdce7cdd7f218801ada8cc40931cff0c4b4ccfeba19c51d21b3e9dfac4"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "16e02e312d56c4e7f134ead5a355fdbb0da5a5da34823d4b471bdb867f8b96fb"
related: []
---

## What happens

This ZenX smart account runs signed operations and answers dapps' signature checks when ECDSA recovers its stored owner key. If that key's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches. The key can also call execute directly.

## Evidence

- The [verified source](https://etherscan.io/address/0x71f510656b85a869a6d3f0e2656e82bb39af29ec#code) recovers operation and message signatures with ECDSA and compares them with the stored owner key.
- Its [execute](https://etherscan.io/address/0x71f510656b85a869a6d3f0e2656e82bb39af29ec#code) accepts a direct call from the owner key, which has no code at this block; the account is not paused.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of MinimalMPCSmartAccount (UUPS). validateUserOp, callable only by the EntryPoint v0.6 at 0x5ff1...2789, hashes the userOpHash with the eth prefix, recovers it with OpenZeppelin ECDSA.recover (v5.1.0, which calls the ecrecover builtin with all gas) and returns 0 when the result equals mpcPublicKey (lines 642-647); otherwise it asks the session key validator about the recovered address (lines 651-671). isValidSignature (ERC-1271 for dapps) recovers the raw hash, then the prefixed hash, with ECDSA.tryRecover and accepts only mpcPublicKey (lines 555-563). No path asks the owner through ERC-1271. execute and executeBatch, and the UUPS upgrade through _authorizeUpgrade, accept msg.sender equal to mpcPublicKey directly (lines 318-324, 529-531, 735-744). mpcPublicKey is replaced only by executeRecovery, callable by the recovery module (lines 386-394), or by an upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: none; both recoveries compare the ECDSA result with mpcPublicKey only (lines 555-563, 643-646), and no SignatureChecker is used.
- Ruled out: the rotation the row claimed: no owner-callable setter of mpcPublicKey exists; only executeRecovery from the recovery module (0xf683...6e55) or an upgrade replaces it, and the owner keeps a direct call, so the signed path is a shortcut and the notice is the signed-shortcut one.
- Ruled out: a closed or dormant path: paused is false, the owner key 0x675a...18d3 has no code, and the account's EntryPoint nonce is 9, so signed operations have run through it.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA v5.1.0 calls the ecrecover builtin with all remaining gas; the dossier lists no replay and no traced recovery, so a tight verification gas limit was not tested.
- Ruled out: copies: the study counts 12 addresses running this implementation; this card is this address's own state only.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
