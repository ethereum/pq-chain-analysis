---
id: contract-5099a020-signed-shortcut-lost
format: 2
title: Smart account owner with real code loses signed operations, keeps direct execute
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  code: bytecode
  code_url: https://etherscan.io/address/0x5099a02097bd64c5e6dd11a9dfba593219db7b20#code
  proxy_of: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9023dafa3e25b8bd3cacf28731ebaf2197a0b484'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Owner 0x9023dafa should call execute directly, or upgrade the account, before moving its own account to
  real code.
evidence_level: bytecode
checks:
- id: impl
  storage: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  says: the account runs this implementation
  for:
  - notes
- id: owner
  call: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  fn: owner()(address)
  is: '0x9023dafa3e25b8bd3cacf28731ebaf2197a0b484'
  says: the account's single owner key
  for:
  - action
  - what
  - whose
- id: owner-code
  code: '0x9023dafa3e25b8bd3cacf28731ebaf2197a0b484'
  is: empty
  says: the owner has no code at the block
  for:
  - notes
- id: owner-nonce
  nonce: '0x9023dafa3e25b8bd3cacf28731ebaf2197a0b484'
  is: 88
  says: the owner account has sent 88 transactions
  for:
  - notes
- id: ep
  call: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: the ERC-4337 EntryPoint that relays signed operations
  for:
  - what
- id: opnonce
  call: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  fn: getNonce()(uint256)
  is: '26'
  says: 'the account''s EntryPoint nonce: 26 user operations ran'
  for:
  - notes
- id: validate
  selector: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  fn: validateUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)
  says: the implementation validates signed user operations
  for:
  - evidence-1
  - justification
  - what
- id: ecrec
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 60019060a0016020604051602081039080840390855afa
  says: a signature is recovered by a STATICCALL to the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: no1271
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector in the implementation
  for:
  - what
- id: direct
  call: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x9023dafa3e25b8bd3cacf28731ebaf2197a0b484'
  is: 0x
  says: the owner calls execute directly with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: others
  call: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  data: '0xb61d27f6000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'account: not Owner or EntryPoint'
  says: anyone else is refused
  for:
  - evidence-1
  - what
- id: upgrade-owner
  call: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  data: '0x3659cfe6000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  from: '0x9023dafa3e25b8bd3cacf28731ebaf2197a0b484'
  is: 0x
  says: the owner can call upgradeTo directly
  for:
  - action
  - justification
- id: upgrade-others
  call: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  data: '0x3659cfe6000000000000000000000000f0bfad0c5fd362b733f67514ea097cc5f616e476'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: only owner
  says: upgradeTo is owner-gated
  for:
  - notes
- id: inited
  call: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  fn: initialize(address)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  reverts_with: 'Initializable: contract is already initialized'
  says: the account is initialized and initialize cannot set another owner
  for:
  - notes
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - notes
- id: deposit
  call: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  fn: getDeposit()(uint256)
  is: '1530976284107900'
  says: the account has 0.00153 ETH deposited at the EntryPoint
  for:
  - whose
- id: withdraw-owner
  call: '0x5099a02097bd64c5e6dd11a9dfba593219db7b20'
  from: '0x9023dafa3e25b8bd3cacf28731ebaf2197a0b484'
  is: 0x
  says: the owner can withdraw the EntryPoint deposit directly
  data: '0x4d44560d0000000000000000000000009023dafa3e25b8bd3cacf28731ebaf2197a0b4840000000000000000000000000000000000000000000000000000000000000001'
  for:
  - whose
- id: validate-sel
  bytecode: '0xf0bfad0c5fd362b733f67514ea097cc5f616e476'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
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
- who: r-5099a020, the row's refuter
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
  claims: "f345b1329d9c55b2bd38313da34558452cb58f90be940a7335ab852f8917250a"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "8904bd59dfdacd359122efefd137b8ecd9a8bf3f4ec1ae93bded12f0e8695046"
related: []
---

## What happens

This ERC-4337 smart account runs a user operation when owner 0x9023dafa signs it with ECDSA, or when the owner calls execute itself. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [implementation](https://etherscan.io/address/0xf0bfad0c5fd362b733f67514ea097cc5f616e476#code) validates user operations, and an execute call from the owner succeeds at the block while others are refused.

## Reviewer notes

### Mechanism

The EIP-1967 proxy delegates to the unverified implementation 0xf0bfad0c, whose selectors and revert strings match the eth-infinitism SimpleAccount for EntryPoint v0.6 (0x5ff137d4). validateUserOp, called by the EntryPoint, recovers the operation's signer with the ecrecover precompile (a STATICCALL to address 1 forwarding all gas) and accepts it only when it equals the stored owner (slot 1 holds the owner beside the initializer flags). execute and executeBatch accept the EntryPoint or the owner as caller ('account: not Owner or EntryPoint' otherwise); upgradeTo and withdrawDepositTo are owner-gated ('only owner'). There is no ERC-1271 isValidSignature. The owner is set once by initialize, which is spent; no setter replaces it, so only an upgrade changes the signer. The owner 0x9023dafa is an EOA without code with nonce 88; the account's EntryPoint nonce is 26; it holds no ETH and has an EntryPoint deposit of 0.00153 ETH, which the owner can withdraw directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: signer-upgrade-only (the row's old issue) and a lock: the owner key changes only by an upgrade, but the owner keeps execute, upgradeTo and withdrawDepositTo by direct calls (eth_call from the owner succeeds at the block), so only the signed shortcut is lost.
- Ruled out: a setter for another signer (rotate-signer-before-migrating): initialize reverts as already initialized, and no setOwner-style function was found in the implementation's selectors.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's code.
- Ruled out: breaks by itself: the recovery STATICCALL forwards all remaining gas, not a fixed amount.
- Ruled out: unused implementation: this address is an initialized proxy with its own live owner and 26 user operations run through the EntryPoint.
- Ruled out: other proxies of implementation 0xf0bfad0c (0xb8f6e30c, 0x416639cd, 0x68100aa3, 0x9b89b4d4, 0x99621697, 0x4e478bee, 0x2c5ebb3c, 0xc20cd700, 0x6c9d69ef) are each their own row with their own owner; not read here.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
