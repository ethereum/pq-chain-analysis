---
id: contract-e62bfa51-signer-upgrade-only
format: 2
title: Smart account locks if its owner's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe62bfa514a90fae2a6af82d5dc8a39cd7b76493d'
  code: bytecode
  code_url: https://etherscan.io/address/0xe62bfa514a90fae2a6af82d5dc8a39cd7b76493d#code
  proxy_of: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: funds-locked
action: Before moving the owner's account to real code, sign an operation that upgrades this account to logic that
  can replace the owner.
evidence_level: bytecode
checks:
- id: validate-owner
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b60015462010000900473ffffffffffffffffffffffffffffffffffffffff90811691161461236b5760019150
  says: the recovered address is compared with the owner in slot 1 and validation returns failure (1) when it differs
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature is recovered by a static call to the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: ep-execute
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d2789161461196a576040517f7ea4b59f
  says: execute reverts unless the caller is the EntryPoint 0x5ff1...2789
  for:
  - action
  - evidence-2
  - what
- id: ep-batch
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 3373ffffffffffffffffffffffffffffffffffffffff7f0000000000000000000000005ff137d4b0fdcd49dca30c7cf57e578a026d27891614610cf2576040517f7ea4b59f
  says: executeBatch reverts unless the caller is the EntryPoint 0x5ff1...2789
  for:
  - evidence-2
  - what
- id: self-upgrade
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b333014610c5a576040517fedccfee7
  says: the upgrade authorisation reverts with ACCOUNT__NOTOWNER unless the caller is the account itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-write
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b600180547fffffffffffffffffffff0000000000000000000000000000000000000000ffff166201000073ffffffffffffffffffffffffffffffffffffffff84811682029290921792839055
  says: the one place that writes the owner bytes of slot 1, reached from initialize
  for:
  - action
  - what
- id: initializer
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 496e697469616c697a61626c653a20636f6e747261637420697320616c726561
  says: 'initialize is behind the ''Initializable: contract is already initialized'' guard'
  for:
  - what
- id: no-transfer-ownership
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: transferOwnership(address)
  absent: true
  says: the implementation has no transferOwnership
  for:
  - action
  - what
- id: no-set-owner
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: setOwner(address)
  absent: true
  says: the implementation has no setOwner
  for:
  - action
  - what
- id: owner-slot
  storage: '0xe62bfa514a90fae2a6af82d5dc8a39cd7b76493d'
  slot: '0x1'
  is: '0x00000000000000000000c2618b067ddbbe569ef42b176be33277c1fb50580001'
  says: the account is initialized (low byte 1) and its owner is 0xc2618b067ddbbe569ef42b176be33277c1fb5058
  for:
  - evidence-3
  - what
  - whose
- id: owner-code
  code: '0xc2618b067ddbbe569ef42b176be33277c1fb5058'
  is: empty
  says: the owner has no code at the block, so its signatures still recover
  for:
  - evidence-3
  - justification
- id: owner-nonce
  nonce: '0xc2618b067ddbbe569ef42b176be33277c1fb5058'
  is: 0
  says: the owner has never sent a transaction of its own; it is presumed live
  for:
  - notes
- id: ep-nonce
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xe62bfa514a90fae2a6af82d5dc8a39cd7b76493d'
  - '0'
  is: '4'
  says: the EntryPoint has validated four operations of this account
  for:
  - notes
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe62bfa514a90fae2a6af82d5dc8a39cd7b76493d'
  is: '157313417581793'
  says: the account holds about 0.00016 ETH
  for:
  - whose
- id: pull-selector
  selector: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  fn: pullSplitPay(address,uint256)
  says: the implementation dispatches pullSplitPay
  for:
  - what
- id: pull-no-guard
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 5b3360009081526006602052604090205480158061184857508082115b1561187f
  says: pullSplitPay reads the caller's allowance in slot 6 and reverts only if too small, with no EntryPoint or
    self check
  for:
  - what
- id: pull-call
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: 60405160009073ffffffffffffffffffffffffffffffffffffffff85169084908381818185875af1
  says: after lowering the allowance, pullSplitPay sends the amount as ETH to the given address with all gas
  for:
  - what
- id: owner-split
  call: '0xe62bfa514a90fae2a6af82d5dc8a39cd7b76493d'
  fn: getSplitPay(address)(uint256)
  args:
  - '0xc2618b067ddbbe569ef42b176be33277c1fb5058'
  is: '0'
  says: the owner holds no split-pay allowance
  for:
  - what
- id: validate-sel
  bytecode: '0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec'
  has: '3a871cdd'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: entrypoint-used
  call: '0xe62bfa514a90fae2a6af82d5dc8a39cd7b76493d'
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
  rating: HIGH
  pattern: PQ-17
reviews:
- who: r-e62bfa51, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/direct-path: pullSplitPay lets any caller holding an allowance the account granted earlier
    take ETH with no signature; the card should say the account moves funds only for the EntryPoint, apart from
    split-pay allowances it granted itself before (the card was edited after this answer)'
- who: reader-17, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ERC-4337 account proxy (unverified, bytecode): calls only for the EntryPoint on a signature recovering
    its one owner 0xc261...5058; owner written only from initialize; only a self-sent upgrade replaces it. Refuter
    objected that the card omitted pullSplitPay (allowance holders pull ETH without a signature): corrected by the
    reader, with checks added; the owner''s allowance is 0. About 0.00016 ETH plus an EntryPoint deposit. Candidate.
    PQ-17, INFORMATIONAL.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ERC-4337 account proxy (unverified, bytecode): calls only for the EntryPoint on a signature recovering its one owner 0xc261...5058; owner written only from initialize; only a self-sent upgrade repl..."
  claims: "772ee22eb8b18a54e7ca5c08788beb0f82e6ea88f10d2766151f02d96ac124ec"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "1866c832b648716bde86d9473186483576040b3d79a69eb8d3ac360956aa24f2"
- who: "parithosh:01a25f3a-cd7a, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim's check re-ran ok at the block. validateUserOp (EntryPoint-only) recovers the owner's ECDSA signature and compares it with the stored owner; no ERC-1271 selector, execute and executeBatch take only the EntryPoint, the upgrade and settings take only the account itself, the owner write sits in the spent initializer, so the key is never recovered where the owner's code could have run first and no vouch can be set: unfixed no-vouch holds."
  claims: "382ca1b5ef8726188d6a2157064b4be1729948c99888207864a29c3e0eb32265"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.6 itself; its own wallet runs first in that transaction and vouches for its signature."
related: []
---

## What happens

This account runs calls only for the EntryPoint on a signature recovering its one stored owner. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet runs first and vouches; a wallet that can't vouch leaves the ETH locked.

## Evidence

- [validateUserOp](https://etherscan.io/address/0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec#code) recovers the signature with ECDSA and fails the operation unless it matches the stored owner.
- [execute and executeBatch](https://etherscan.io/address/0xc19640f7f8c8df37df43894a38cf87c3dc97f0ec#code) accept only the EntryPoint, and an upgrade only a call from the account itself.
- [The owner](https://etherscan.io/address/0xc2618b067ddbbe569ef42b176be33277c1fb5058) is an account without code at the block.

## Reviewer notes

### Mechanism

EIP-1967 proxy to unverified 0xc196...f0ec (judged from bytecode). validateUserOp (0x3a871cdd) requires CALLER == EntryPoint 0x5ff1...2789, hashes the userOpHash as an eth-signed message, recovers it with OpenZeppelin ECDSA (precompile with all gas, 0x2a32-0x2a48) and compares the result with the owner (slot 1, bytes 2-21, 0x2339); a mismatch returns 1 (validation failed). execute (0x18fb) and executeBatch (0x0c83) revert with 0x7ea4b59f unless CALLER is the EntryPoint. _authorizeUpgrade (0x1f72, reached from upgradeTo and upgradeToAndCall) and the other account settings require CALLER == the account itself (ACCOUNT__NOTOWNER, 0xedccfee7), so an upgrade is reachable only through an EntryPoint operation the owner signs. The owner bytes of slot 1 are written only at 0x24ea, whose only jump source (0x1b51) follows the Initializable guard of initialize; slot 1 shows initialized = 1. The owner 0xc261...5058 has no code and nonce 0 (presumed live); the EntryPoint nonce of this account is 4, so its operations have run. The account holds about 0.00016 ETH and a deposit of about 0.000016 ETH at the EntryPoint, which only the account itself can withdraw.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: the implementation has no 0x1626ba7e; its static calls go to a token balanceOf, proxiableUUID and the ecrecover precompile only.
- Ruled out: a direct path for the owner: no code compares CALLER with the owner; execute and executeBatch take only the EntryPoint, settings and upgrades only the account itself.
- Ruled out: a setter for the owner (reader note 7): no transferOwnership or setOwner selector, and the owner write sits behind the initializer guard; so this is signer-upgrade-only, not rotate-signer-before-migrating.
- Ruled out: a break with nobody migrating: the precompile call forwards GAS (no fixed amount); the dossier lists no replays.
- Ruled out: unused address: this proxy is initialized with its own owner and its EntryPoint nonce is 4; the dossier lists no copies or dependents.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
