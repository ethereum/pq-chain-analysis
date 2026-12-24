---
id: simpleaccount-8c191904-signed-shortcut-lost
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
  address: '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0xa1a7d949a5953a553fc3781f1b29c08559965946#code
  proxy_of: '0xa1a7d949a5953a553fc3781f1b29c08559965946'
  copies: 1
  upgradeable: 'yes'
  admin: '0x3100d60a312bb4389689aa5336017fcf1597f3d6'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use execute directly, or upgrade to logic with another signer, before the owner's account takes real code.
evidence_level: source
checks:
- id: impl
  storage: '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a1a7d949a5953a553fc3781f1b29c08559965946'
  says: the proxy runs the verified SimpleAccount implementation
  for:
  - notes
- id: ep
  call: '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the EntryPoint the wallet trusts is v0.6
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
  - 48
  has: validationData = _validateSignature(userOp, userOpHash);
  says: validateUserOp checks the signature through _validateSignature
  for:
  - evidence-1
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
  - 133
  - 136
  has: _onlyOwner();
  says: an upgrade needs the owner or the wallet itself as caller
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
  fn: owner()(address)
  is: '0x3100d60a312bb4389689aa5336017fcf1597f3d6'
  says: the wallet's owner
  for:
  - justification
  - what
  - whose
- id: owner-code
  code: '0x3100d60a312bb4389689aa5336017fcf1597f3d6'
  is: empty
  says: the owner is a plain address
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0x3100d60a312bb4389689aa5336017fcf1597f3d6'
  is: 0
  says: the owner has nonce 0
  for:
  - notes
- id: exec-owner
  call: '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
  data: '0xb61d27f60000000000000000000000003100d60a312bb4389689aa5336017fcf1597f3d6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3100d60a312bb4389689aa5336017fcf1597f3d6'
  is: 0x
  says: the owner can call execute directly
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: exec-other
  call: '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
  data: '0xb61d27f60000000000000000000000003100d60a312bb4389689aa5336017fcf1597f3d6000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: another address cannot call execute
  for:
  - evidence-2
- id: upg-owner
  call: '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
  data: '0x4f1ef286000000000000000000000000a1a7d949a5953a553fc3781f1b29c0855996594600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x3100d60a312bb4389689aa5336017fcf1597f3d6'
  is: 0x
  says: the owner can call upgradeToAndCall directly
  for:
  - action
  - evidence-2
  - what
- id: upg-other
  call: '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
  data: '0x4f1ef286000000000000000000000000a1a7d949a5953a553fc3781f1b29c0855996594600000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: another address cannot upgrade the wallet
  for:
  - evidence-2
- id: init
  call: '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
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
  - '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: deposit
  call: '0x8c191904cfec3dd289bc5fb50a9197b4f8597ebc'
  fn: getDeposit()(uint256)
  is: '0'
  says: the wallet has no deposit at the EntryPoint
  for:
  - what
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
- who: r-8c191904, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-19, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: To signed-shortcut-lost, INFORMATIONAL PQ-19: an ERC-4337 account whose owner, if its account takes
    real code, loses only signed user operations and can still call execute (and upgrade) directly. Author and refuter
    agree; verify_card accepted.'
- who: "reader-19"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _validateSignature (SimpleAccount.sol:93-99) requires ECDSA to recover the owner, no isValidSignature exists, and the owner can still call execute and upgrade directly (node calls)"
  claims: "074d2c84d2d695ae1c03311c5dcd2bf3d39bba502d285cb4d8c22ac83914a63b"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "e607ab2b06d9d1db1362a497d2b9264c18bd9f26622cecd502d7c10d0763e11a"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "5131f6eb05b842d85029c9890fea9f1f1eb214d3602d68f98d6ed0e86ef19de9"
related: []
---

## What happens

This SimpleAccount runs user operations signed with ECDSA by its owner; the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xa1a7d949a5953a553fc3781f1b29c08559965946#code) accepts a user operation only if ECDSA recovers the owner; there is no ERC-1271 branch.
- [execute](https://etherscan.io/address/0xa1a7d949a5953a553fc3781f1b29c08559965946#code) accepts the EntryPoint or a direct call from the owner; only the owner can upgrade the wallet.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SimpleAccount 0xa1a7d949a5953a553fc3781f1b29c08559965946, which trusts EntryPoint v0.6 0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789. validateUserOp (BaseAccount, lines 42-48) calls _validateSignature (SimpleAccount, lines 93-99), which compares the stored owner with ECDSA.recover of the eth-signed user operation hash; OpenZeppelin's recover calls ecrecover with no code check and no fixed gas. owner is written only by initialize (lines 78-85), which reverts as already initialized. execute and executeBatch (lines 57-71) accept the EntryPoint or a direct call from the owner (line 89), and _authorizeUpgrade (lines 133-136) lets the owner, or the wallet itself, upgrade through upgradeToAndCall. The owner 0x3100...f3d6 has no code and nonce 0. An owner whose account takes real code no longer passes _validateSignature, but keeps execute, executeBatch and upgradeToAndCall by direct call, so only the signed route is lost. An EIP-7702 delegation at the owner still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's upgrade-only signer issue: the owner keeps every act by direct call (execute, executeBatch, upgradeToAndCall), so this is a lost signed shortcut, not a key the wallet refuses until an upgrade.
- Ruled out: an ERC-1271 path: the implementation has no isValidSignature(bytes32,bytes) selector, and _validateSignature asks no account.
- Ruled out: a setter for the owner: none; initialize reverts as already initialized at the block.
- Ruled out: a break with nobody migrating: recovery goes through OpenZeppelin ECDSA with all gas forwarded, no fixed gas amount.
- Ruled out: an unused implementation: this address is an initialized proxy with its own owner; the implementation 0xa1a7d949... has its own row, not affected on its own.
- Ruled out: value: the wallet holds 0 ETH and has 0 deposit at the EntryPoint at the block; no transaction history was read (no leads in the dossier).
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
