---
id: simpleaccount-15d390a7-signed-shortcut-lost
format: 2
title: Signed account operations stop if the owner's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x15d390a71fbd656173bf75943ea3f830545640cc'
  name: SimpleAccount
  code: verified
  code_url: https://etherscan.io/address/0xbbcce35dd6530e563f57a58efc684a6dd142e0ad#code
  proxy_of: '0xbbcce35dd6530e563f57a58efc684a6dd142e0ad'
  copies: 8
  family: 83c3439a013618c4296d4ada4c3d861d
  upgradeable: 'no'
  admin: '0x1db6686b64b9aa8dfc4c9220a8eee3688fff4456'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Send calls with execute from the owner account instead of signed operations, before it takes real code.
evidence_level: source
checks:
- id: name
  source: '0xbbcce35dd6530e563f57a58efc684a6dd142e0ad'
  file: contracts/SimpleAccount.sol
  line: 20
  has: contract SimpleAccount is IAccount, Ownable, ReentrancyGuard, Pausable, Initializable {
  says: the contract is named SimpleAccount
  for:
  - name
- id: clone
  bytecode: '0x15d390a71fbd656173bf75943ea3f830545640cc'
  has: bbcce35dd6530e563f57a58efc684a6dd142e0ad
  says: the account's runtime code fixes the verified implementation as its target
  for:
  - notes
- id: validate
  source: '0xbbcce35dd6530e563f57a58efc684a6dd142e0ad'
  file: contracts/SimpleAccount.sol
  lines:
  - 122
  - 145
  has: function validateUserOp(
  says: the signed function, whole body
  for:
  - evidence-1
  - justification
  - what
- id: sigfn
  source: '0xbbcce35dd6530e563f57a58efc684a6dd142e0ad'
  file: contracts/SimpleAccount.sol
  lines:
  - 278
  - 293
  has: function _validateSignature(
  says: the signature check, whole body
  for:
  - justification
  - what
- id: recover
  source: '0xbbcce35dd6530e563f57a58efc684a6dd142e0ad'
  file: contracts/SimpleAccount.sol
  line: 285
  has: address recovered = hash.recover(userOp.signature);
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0xbbcce35dd6530e563f57a58efc684a6dd142e0ad'
  file: contracts/SimpleAccount.sol
  line: 288
  has: if (recovered != owner()) {
  says: the recovered address must equal owner()
  for:
  - evidence-1
  - what
- id: direct
  source: '0xbbcce35dd6530e563f57a58efc684a6dd142e0ad'
  file: contracts/SimpleAccount.sol
  lines:
  - 153
  - 159
  has: function execute(
  says: execute is a direct call path, whole body
  for:
  - action
  - justification
  - what
- id: directmod
  source: '0xbbcce35dd6530e563f57a58efc684a6dd142e0ad'
  file: contracts/SimpleAccount.sol
  lines:
  - 66
  - 71
  has: modifier onlyEntryPointOrOwner() {
  says: execute accepts the owner as caller
  for:
  - action
  - justification
  - what
- id: owner
  call: '0x15d390a71fbd656173bf75943ea3f830545640cc'
  fn: owner()(address)
  is: '0x1db6686b64b9aa8dfc4c9220a8eee3688fff4456'
  says: the owner at the block
  for:
  - action
  - what
- id: ownercode
  code: '0x1db6686b64b9aa8dfc4c9220a8eee3688fff4456'
  is: empty
  says: the owner account holds no code
  for:
  - what
- id: ownernonce
  nonce: '0x1db6686b64b9aa8dfc4c9220a8eee3688fff4456'
  min: 1
  says: the owner account has sent transactions
  for:
  - notes
- id: paused
  call: '0x15d390a71fbd656173bf75943ea3f830545640cc'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: nonce
  call: '0x15d390a71fbd656173bf75943ea3f830545640cc'
  fn: getNonce()(uint256)
  is: 1
  says: getNonce() reads 1
  for:
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x15d390a71fbd656173bf75943ea3f830545640cc'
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x15d390a7, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-108, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PQ-19 INFORMATIONAL, moved to signed-shortcut-lost: the account''s validateUserOp accepts an ECDSA
    signature from owner() and the owner can call execute directly for the same act; the refuter agreed with no
    objections.'
- who: "reader-108"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp (SimpleAccount.sol:122-145) -> _validateSignature (278-293) recovers via ECDSA and requires owner(); execute (153-159) accepts the owner via onlyEntryPointOrOwner (66-71)."
  claims: "b11b264e532a90d0573072b14a355927f119788b359615c3449717b1cf7565d5"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery in validateUserOp compares ECDSA with the stored owner; the signer is not the sender and its code cannot run first, so unfixed no-vouch holds, and the direct path keeps working"
  claims: "fa211706949ccbba79f707ccb9c0d8b20614cd79ab3e1117151fac7fd7c961a9"
related: []
---

## What happens

validateUserOp recovers a signer with ecrecover and accepts it only if it equals owner(); the owner can also call execute directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6: its wallet runs first and vouches, so the signature still counts.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xbbcce35dd6530e563f57a58efc684a6dd142e0ad#code) recovers with ecrecover and compares the result to owner().

## Reviewer notes

### Mechanism

validate and sigfn show the signed function and its signature check, whole bodies; recover and cmp show the recovered address compared with owner(). direct and directmod show execute open to the owner. clone shows the account is a fixed clone of the verified code. owner, ownercode, ownernonce, paused and nonce read the state.

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: sigfn shows the whole signature check body: it has no ERC-1271 branch.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
