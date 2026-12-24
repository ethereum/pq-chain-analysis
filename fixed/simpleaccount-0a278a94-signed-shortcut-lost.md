---
id: simpleaccount-0a278a94-signed-shortcut-lost
format: 2
title: SimpleAccount owner loses user operations if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0a278a94cd4820eb4aace3037061888b078092b4'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0xa1a7d949a5953a553fc3781f1b29c08559965946#code
  proxy_of: '0xa1a7d949a5953a553fc3781f1b29c08559965946'
  copies: 2
  family: e64632773856c00e5362a9af74899b0a
  upgradeable: 'yes'
  admin: '0x5e587db79bcd655fb1d0196fc39bf9ff3ddfe6be'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x0a278a94cd4820eb4aace3037061888b078092b4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a1a7d949a5953a553fc3781f1b29c08559965946'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - notes
- id: recover
  source: '0xa1a7d949a5953a553fc3781f1b29c08559965946'
  file: contracts/SimpleAccount.sol
  lines:
  - 93
  - 99
  has: if (owner != hash.recover(userOp.signature))
  says: a user operation passes only if ECDSA recovers the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: validate
  source: '0xa1a7d949a5953a553fc3781f1b29c08559965946'
  file: contracts/core/BaseAccount.sol
  lines:
  - 42
  - 46
  has: validationData = _validateSignature(userOp, userOpHash);
  says: validateUserOp checks the signature through _validateSignature
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xa1a7d949a5953a553fc3781f1b29c08559965946'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature
  for:
  - evidence-1
  - what
- id: exec-src
  source: '0xa1a7d949a5953a553fc3781f1b29c08559965946'
  file: contracts/SimpleAccount.sol
  lines:
  - 88
  - 90
  has: 'require(msg.sender == address(entryPoint()) || msg.sender == owner, "account: not Owner or EntryPoint");'
  says: execute and executeBatch accept the EntryPoint or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-src
  source: '0xa1a7d949a5953a553fc3781f1b29c08559965946'
  file: contracts/SimpleAccount.sol
  lines:
  - 49
  - 52
  has: require(msg.sender == owner || msg.sender == address(this), "only owner");
  says: _onlyOwner admits the owner or the wallet itself; _authorizeUpgrade uses it
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x0a278a94cd4820eb4aace3037061888b078092b4'
  fn: owner()(address)
  is: '0x5e587db79bcd655fb1d0196fc39bf9ff3ddfe6be'
  says: the wallet's owner
  for:
  - what
- id: owner-code
  code: '0x5e587db79bcd655fb1d0196fc39bf9ff3ddfe6be'
  is: empty
  says: the owner is a plain address
  for:
  - what
- id: owner-nonce
  nonce: '0x5e587db79bcd655fb1d0196fc39bf9ff3ddfe6be'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: exec-owner
  call: '0x0a278a94cd4820eb4aace3037061888b078092b4'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5e587db79bcd655fb1d0196fc39bf9ff3ddfe6be'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec-other
  call: '0x0a278a94cd4820eb4aace3037061888b078092b4'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0x0a278a94cd4820eb4aace3037061888b078092b4'
  data: '0x4f1ef286000000000000000000000000a1a7d949a5953a553fc3781f1b29c0855996594600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x5e587db79bcd655fb1d0196fc39bf9ff3ddfe6be'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upg-other
  call: '0x0a278a94cd4820eb4aace3037061888b078092b4'
  data: '0x4f1ef286000000000000000000000000a1a7d949a5953a553fc3781f1b29c0855996594600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - evidence-2
- id: init
  call: '0x0a278a94cd4820eb4aace3037061888b078092b4'
  data: '0xc4d66de8000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: initialize cannot set another owner
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0a278a94cd4820eb4aace3037061888b078092b4'
  is: 0
  says: the wallet holds no ETH
  for:
  - evidence-3
- id: deposit
  call: '0x0a278a94cd4820eb4aace3037061888b078092b4'
  fn: getDeposit()(uint256)
  is: 0
  says: nothing is deposited for the wallet at the EntryPoint
  for:
  - evidence-3
- id: tx1
  tx: '0x57ed42c97cdad24c933cc9ef609ec40289ee228ab02704b098e071ff4268d694'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a bundle sent to EntryPoint v0.6 succeeded
  for:
  - evidence-3
- id: log1
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0xe9616e278db4b3619c900bb72a7bb1e216e6b05273ca632630ea4f0c3f9c9646'
  - '0x0000000000000000000000000a278a94cd4820eb4aace3037061888b078092b4'
  from: 26228582
  to: 26228582
  count: 1
  says: the EntryPoint ran a user operation of this wallet in that block
  for:
  - evidence-3
- id: tx2
  tx: '0x7be290d2a309dbeb3f398654afe07bec683c3f1506789cb868a52d87d970263e'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: a bundle sent to EntryPoint v0.6 succeeded
  for:
  - evidence-3
- id: log2
  logs: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  topic: '0x49628fd1471006c1482da88028e9ce4dbb080b815c9b0344d39e5a8e6ec1419f'
  topics:
  - '0x2bf20854afd23dad9a43ff7950104524e739c90856028e2d645b1d103f5765a5'
  - '0x0000000000000000000000000a278a94cd4820eb4aace3037061888b078092b4'
  from: 26228825
  to: 26228825
  count: 1
  says: the EntryPoint ran a user operation of this wallet in that block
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
  call: '0x0a278a94cd4820eb4aace3037061888b078092b4'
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SimpleAccount owner loses user operations if its account takes real code. This SimpleAccount wallet
    accepts a user operation only if ECDSA recovers its owner, a plain address; it has no ERC-1271 path. The owner
    can also call execute or upgrade the wallet directly. If the owner''s account takes real code, user operations
    stop; an EIP-7702 delegation keeps working. Call execute directly, or upgrade to logic with another signer,
    before the owner''s account takes real code. INFORMATIONAL PQ-19 (confirmed), moved from the old entry. Refuter
    unsure, objections kept as the reader''s notes, none a failing part: breaks-by-itself: could not check whether
    the two real user operations still validate under EIP-8151 with 6,100-gas recovery; the dossier has no replay
    of them (the verificationGasLimit of 80,001 suggests a wide margin, which is an estimate, not a run).'
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "6e46e3e1077b026cea066b97a090e03533a28d073fbb81b0a5d2ca36380d3e65"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "9029e4522f289de2a60213668c6c48d5220f0e5f34976b473edee8cbf45512af"
related: []
---

## What happens

This SimpleAccount accepts a user operation only if ECDSA recovers its owner; it has no ERC-1271 path, and the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xa1a7d949a5953a553fc3781f1b29c08559965946#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0xa1a7d949a5953a553fc3781f1b29c08559965946#code) accepts the EntryPoint or a direct call from the owner; only the owner or the wallet itself can upgrade.
- The wallet holds no ETH. Its user operations ran in [two bundles](https://etherscan.io/tx/0x7be290d2a309dbeb3f398654afe07bec683c3f1506789cb868a52d87d970263e), blocks 26,228,582 and 26,228,825.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0xa1a7...5946 (EntryPoint v0.6 0x5ff1...2789). validateUserOp (BaseAccount, lines 42-46) calls _validateSignature (SimpleAccount, lines 93-99), which compares the stored owner with ECDSA.recover of the eth-signed user operation hash; the recovery has no code check and no fixed gas. owner is written only by initialize (lines 78-85), which reverts as already initialized. execute and executeBatch (lines 57-71) accept the EntryPoint or a direct call from the owner (line 89); _authorizeUpgrade (lines 133-136) lets the owner, or the wallet itself, upgrade. The owner 0x5e58...e6be has no code and nonce 0 at the block, so it has never sent a transaction; its user operations go through a bundler.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature(bytes32,bytes) selector and _validateSignature asks no account.
- Ruled out: a setter for the owner: none; initialize reverts as already initialized at the block. The row's old issue (key replaceable only by an upgrade) is wrong: the owner keeps every act by direct call, so this is a lost signed path.
- Ruled out: a direct call that needs no code at the owner: a direct call needs the owner's new real code to be able to call the wallet; the card says the owner must prepare before.
- Ruled out: a break with nobody migrating: the recovery has no fixed gas; the dossier has no replay for this family, so no run is cited.
- Ruled out: an unused address: two bundles ran its user operations in the 90 days to the block; it holds no ETH, nothing at the EntryPoint and no priced token, so nothing is at stake today.
- Ruled out: a second copy: one more address runs this code; it is its own row and wallet.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
