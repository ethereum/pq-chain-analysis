---
id: simpleaccount-c31be7f8-signed-shortcut-lost
format: 2
title: Wallet owner loses signed operations once its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; it can bundle its own operation, so its wallet vouches first.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc31be7f83620d7cef8edebee0f5af096a7c0b7f4'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0xa0f1f916b2cc55956781f0712eb2f6ed026ecae6#code
  proxy_of: '0xa0f1f916b2cc55956781f0712eb2f6ed026ecae6'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc9164f44661d83d01cbb69c0b0e471280f446099'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the owner moves its account to real code, upgrade the wallet to ask the owner through ERC-1271, or
  keep calling execute directly.
evidence_level: source
checks:
- id: ecdsa
  source: '0xa0f1f916b2cc55956781f0712eb2f6ed026ecae6'
  file: src/SimpleAccount.sol
  line: 210
  has: if (owner != hash.recover(userOp.signature)) {
  says: an operation is accepted only if the ECDSA signer is the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0xa0f1f916b2cc55956781f0712eb2f6ed026ecae6'
  file: src/SimpleAccount.sol
  line: 116
  has: require(msg.sender == address(entryPoint()) || msg.sender == owner
  says: the EntryPoint or the owner itself may call execute and executeBatch
  for:
  - action
  - evidence-2
  - justification
  - what
- id: exec
  source: '0xa0f1f916b2cc55956781f0712eb2f6ed026ecae6'
  file: src/SimpleAccount.sol
  lines:
  - 64
  - 66
  has: _requireFromEntryPointOrOwner();
  says: execute runs any call for the EntryPoint or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade
  source: '0xa0f1f916b2cc55956781f0712eb2f6ed026ecae6'
  file: src/SimpleAccount.sol
  lines:
  - 248
  - 251
  has: _onlyOwner();
  says: the owner (or the account itself) authorises an upgrade
  for:
  - action
- id: owner
  call: '0xc31be7f83620d7cef8edebee0f5af096a7c0b7f4'
  fn: owner()(address)
  is: '0xc9164f44661d83d01cbb69c0b0e471280f446099'
  says: the stored owner key at the block
  for:
  - action
  - evidence-3
  - what
  - whose
- id: owner-code
  code: '0xc9164f44661d83d01cbb69c0b0e471280f446099'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-3
  - whose
- id: owner-nonce
  nonce: '0xc9164f44661d83d01cbb69c0b0e471280f446099'
  min: 1
  says: the owner key has sent transactions
  for:
  - evidence-3
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc31be7f83620d7cef8edebee0f5af096a7c0b7f4'
  is: '0'
  says: the wallet holds no ETH
  for:
  - what
- id: deposit
  call: '0xc31be7f83620d7cef8edebee0f5af096a7c0b7f4'
  fn: getDeposit()(uint256)
  is: '0'
  says: the wallet has no deposit at the EntryPoint
  for:
  - what
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xc31be7f83620d7cef8edebee0f5af096a7c0b7f4'
  - '0'
  is: '0'
  says: the EntryPoint has run no operation of this wallet (key 0)
  for:
  - what
- id: init
  storage: '0xc31be7f83620d7cef8edebee0f5af096a7c0b7f4'
  slot: '0x0'
  is: '0x00000000000000000000c9164f44661d83d01cbb69c0b0e471280f4460990001'
  says: the proxy is initialized with this owner, so initialize cannot run again
  for:
  - notes
- id: setter
  source: '0xa0f1f916b2cc55956781f0712eb2f6ed026ecae6'
  file: src/SimpleAccount.sol
  line: 110
  has: owner = anOwner;
  says: the only write of owner, in _initialize
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "trusted-entrypoint"
  call: "0xc31be7f83620d7cef8edebee0f5af096a7c0b7f4"
  fn: "entryPoint()(address)"
  is: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  says: "the account trusts EntryPoint v0.6"
  for:
  - what
  - justification
- id: "handleops-open"
  call: "0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789"
  data: "0x1fad948c0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  is: "0x"
  says: "EntryPoint v0.6 takes handleOps from a caller with code"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-c31be7f8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An initialized ERC-4337 SimpleAccount proxy (implementation 0xa0f1f916, EntryPoint 0x5ff137d4) whose
    signed EntryPoint operations need an ECDSA signature from the stored owner. The owner keeps execute, executeBatch
    and upgradeTo by a direct call, and no function replaces the owner. So only the signed shortcut is lost: moved
    from signer-upgrade-only (PQ-17) to signed-shortcut-lost, INFORMATIONAL PQ-19, liveness. At block 26,438,999
    the wallet holds 0 ETH, has no EntryPoint deposit and has never run an operation; author and refuter agree.
    No corrections by the reader.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ecdsa (SimpleAccount.sol:210) gates signed ops on the owner; direct/exec (116, 64-66) keep execute for the owner, the PQ-19 shape; node reads hold"
  claims: "725830c58dbe05da751362de72f1e1e8a8fb90069a8e13429903a221c43f6c0d"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "25601fb4aacfe8a9f78167780f22c55042f7c6149314ae7f924128963f70a259"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner signs the operation and can send EntryPoint v0.6 handleOps itself, so its own wallet runs first and vouches."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. The owner signs for its own account and can send handleOps itself on EntryPoint v0.6, so its wallet vouches first: covered."
  claims: "f2ecb5ff3589807fc69b0ce59a7d8fe6017e632830087d792af546443030d4ef"
related: []
---

## What happens

This smart wallet runs signed operations only when the stored owner key signs them with ECDSA. An owner whose account takes real code can still call the wallet directly, or send its operation itself through EntryPoint v0.6, so its wallet runs first and vouches.

## Evidence

- [_validateSignature](https://etherscan.io/address/0xa0f1f916b2cc55956781f0712eb2f6ed026ecae6#code) accepts an operation only if the ECDSA signer is the stored owner.
- [execute](https://etherscan.io/address/0xa0f1f916b2cc55956781f0712eb2f6ed026ecae6#code) also runs when the owner calls it itself, with no signature.
- The [owner](https://etherscan.io/address/0xc9164f44661d83d01cbb69c0b0e471280f446099) is an account without code that has sent transactions.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy to SimpleAccount (ERC-4337, EntryPoint 0x5ff137d4...2789, immutable). validateUserOp (BaseAccount.sol 42-48) calls _validateSignature (SimpleAccount.sol 202-214), which recovers userOp.signature with ECDSA over the operation hash and returns SIG_VALIDATION_FAILED unless the recovered address equals the stored owner. Under EIP-8151 an owner whose account has real code no longer recovers, so EntryPoint operations fail. execute and executeBatch (64-67, 92-98) pass _requireFromEntryPointOrOwner (115-117), which also admits msg.sender == owner, so the owner keeps the same acts by a direct call. _authorizeUpgrade (248-251) lets the owner (directly) or the account upgrade the code. The owner is written only in _initialize (109-112), reached through the initializer, and slot 0 shows the proxy is already initialized. The owner can send handleOps itself on EntryPoint v0.6, which takes a caller with code, so its own wallet runs first and vouches for its signature: covered by the amended text.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the owner: owner is written only in _initialize (line 110), behind initializer; slot 0 at the block holds the owner with the initialized byte set to 1, so it cannot be replaced except by an upgrade; it is not a rotate-signer row.
- Ruled out: signer-upgrade-only (the old root issue): the owner keeps execute, executeBatch and upgradeTo by a direct call, so only the signed shortcut is lost.
- Ruled out: an ERC-1271 path for an owner with code: _validateSignature has none (lines 202-214).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover in the bundled ECDSA library (line 140), which passes all remaining gas; the dossier lists no replays.
- Ruled out: an unused implementation: this address is an initialized proxy with its own owner; the implementation 0xa0f1f916...cae6 has owner() zero and is not the card's subject.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5008: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
