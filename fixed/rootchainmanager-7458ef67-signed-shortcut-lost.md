---
id: rootchainmanager-7458ef67-signed-shortcut-lost
format: 2
title: Unconfigured bridge manager drops relayed calls for accounts with real code
status: candidate
severity: INFORMATIONAL
justification: Only a user who moves to real code loses the relayed path; direct calls stay open to that user.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  name: RootChainManager
  code: verified
  code_url: https://etherscan.io/address/0x7458ef67c595f3036a6715242bd12e8e4c466b84#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: verify
  source: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  file: contracts/RootChainManager.sol
  lines:
  - 1390
  - 1399
  has: signer ==
  says: verify requires the address recovered with ecrecover to equal the user named in the call, with no other
    way to sign
  for:
  - evidence-1
  - justification
  - what
- id: meta-call
  source: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  file: contracts/RootChainManager.sol
  lines:
  - 1354
  - 1358
  has: abi.encodePacked(functionSignature, userAddress)
  says: after the signature check the contract calls itself with the user's address appended, so the call acts for
    that user
  for:
  - evidence-1
  - justification
  - what
- id: direct
  source: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  file: contracts/RootChainManager.sol
  lines:
  - 2303
  - 2313
  has: _depositFor(user, rootToken, depositData);
  says: depositFor is external, takes no signature and runs the same deposit for a direct caller
  for:
  - justification
  - what
- id: state-sender-unset
  call: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  fn: stateSenderAddress()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no state sender is set at the block
  for:
  - evidence-2
  - what
- id: sync-call
  source: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  file: contracts/RootChainManager.sol
  lines:
  - 2364
  - 2368
  has: _stateSender.syncState(
  says: every deposit ends by calling the state sender, which reverts while it is the zero address
  for:
  - evidence-2
- id: set-state-sender
  source: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  file: contracts/RootChainManager.sol
  lines:
  - 2104
  - 2110
  has: _stateSender = IStateSender(newStateSender);
  says: the admin role can set the state sender
  for:
  - notes
- id: admin-count
  call: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: one account holds the admin role at the block
  for:
  - notes
- id: admin-member
  call: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0'
  is: '0x60dc9d38c6785d4ab07a5cbbeec918883f23fc56'
  says: the admin role is held by 0x60dc9d38c6785d4ab07a5cbbeec918883f23fc56
  for:
  - what
- id: admin-code
  code: '0x60dc9d38c6785d4ab07a5cbbeec918883f23fc56'
  is: contract
  says: the admin is a contract
  for:
  - notes
- id: inited
  storage: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the initializer flag is set at this address
  for:
  - notes
- id: not-mapped
  call: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  fn: depositFor(address,address,bytes)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - 0x
  reverts_with: 'RootChainManager: TOKEN_NOT_MAPPED'
  says: a deposit of the token 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2 reverts because that token is not mapped
    here
  for:
  - what
- id: bttc-impl
  call: '0xd06029b23e9d4cd24bad01d436837fa02b8f0dd9'
  fn: implementation()(address)
  args: []
  is: '0x07573ec6a0c0f1b04e73cc60f2d1054bfe2f6525'
  says: the proxy 0xd06029b23e9d4cd24bad01d436837fa02b8f0dd9 runs other code, not this address
  for:
  - notes
- id: proxy-owner
  call: '0xd06029b23e9d4cd24bad01d436837fa02b8f0dd9'
  fn: proxyOwner()(address)
  args: []
  is: '0x4fb08a8288f39d4fece57e881ab0740202d26b9b'
  says: the proxy 0xd06029b23e9d4cd24bad01d436837fa02b8f0dd9 is owned by 0x4fb08a8288f39d4fece57e881ab0740202d26b9b
  for:
  - notes
- id: bttc-admin-not-here
  call: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x4fb08a8288f39d4fece57e881ab0740202d26b9b'
  is: 'false'
  says: that proxy's admin holds no admin role here
  for:
  - notes
- id: child-zero
  call: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  fn: childChainManagerAddress()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no child chain manager is set
  for:
  - what
- id: checkpoint-zero
  call: '0x7458ef67c595f3036a6715242bd12e8e4c466b84'
  fn: checkpointManagerAddress()(address)
  args: []
  is: '0x0000000000000000000000000000000000000000'
  says: no checkpoint manager is set, so exits cannot be proven
  for:
  - what
- id: admin-hashgate
  bytecode: '0x60dc9d38c6785d4ab07a5cbbeec918883f23fc56'
  has: 409b7bf81fec160cf770baf160e83a7c03c11bd2ff1570123b9f68faaad66a15
  says: the admin's batch-call functions compare keccak of the caller with a fixed hash (revert 'not admin' otherwise)
  for:
  - notes
- id: admin-no-threshold
  selector: '0x60dc9d38c6785d4ab07a5cbbeec918883f23fc56'
  fn: getThreshold()(uint256)
  absent: true
  says: the admin has no getThreshold function; its answer comes from a fallback
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7458ef67, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-3: setting a state sender alone does not make deposits work; no token is mapped and the
    child chain and checkpoint managers are zero, so it should say the contract is unconfigured and deposits and
    exits revert until its admin configures it; setter/admin: the admin 0x60dc..fc56 is a hash-gated call executor
    controlled by one unknown caller, not a Safe; its getThreshold()=1 is a fallback artifact (the card was edited
    after this answer)'
- who: reader-120, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RootChainManager copy: executeMetaTransaction runs a relayed call when ECDSA recovers the user
    (no ERC-1271); depositFor stays a direct path. LOW to INFORMATIONAL PQ-19, a candidate with one open question:
    who controls the only admin, 0x60dc9d38, a call executor gated by a caller hash. Correction after the refuter:
    the card said setting a state sender would make deposits work; no token is mapped and no child chain or checkpoint
    manager is set, so it now says deposits and exits revert until the admin configures it, and the question no
    longer calls the admin a Safe.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block and the header facts match the node. The signed path recovers with ECDSA only, with no ERC-1271 path, and a direct or admin path remains (or the pattern says what remains). An author and a refuter agreed, and the reader settled it. INFORMATIONAL fits a migration notice."
  claims: "afecaff835f13344ab2823344d530f192a8b64d942f873032d8db16a50a33844"
related: []
---

## What happens

This bridge manager runs a relayed call for a user whose ECDSA signature it recovers; the user can also call deposit directly. A user whose account takes real code loses the relayed path. It is unconfigured: deposits and exits revert until its admin maps tokens and sets its managers.

## Evidence

- [executeMetaTransaction](https://etherscan.io/address/0x7458ef67c595f3036a6715242bd12e8e4c466b84#code) requires the ECDSA signer it recovers to be the user named in the call.
- [stateSenderAddress](https://etherscan.io/address/0x7458ef67c595f3036a6715242bd12e8e4c466b84#readContract) returns the zero address, and every deposit ends with a call to it.

## Reviewer notes

### Mechanism

executeMetaTransaction builds the typed hash of (nonce, userAddress, functionSignature), and verify requires userAddress to be non-zero and equal to ecrecover of that hash (lines 1383-1399). It then calls this contract with the user's address appended (lines 1354-1358); msgSender reads that address when the caller is the contract itself (lines 1975-1985), so depositFor locks the user's tokens as if the user had called. There is no pause flag or deadline on the relayed path; depositEnabled, the request limit, the token mapping and a registered predicate apply to deposits on either path. depositFor and depositEtherFor are external and take no signature (lines 2292-2313), so the same deposit stays open by a direct call; exit takes a proof and no signature. Under EIP-8151 ecrecover returns nothing for a user whose account has real code, so verify fails for that user. At the block the state sender and checkpoint manager are unset (both read the zero address), the token 0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2 is not mapped (depositFor reverts TOKEN_NOT_MAPPED), and one account holds the admin role; that role can set the state sender, the checkpoint manager, predicates and mappings (lines 2104-2191).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for users whose accounts have real code: verify compares the ecrecover result only (lines 1390-1399).
- Ruled out: an implementation never initialized: the initializer flag in slot 0 is set and one account holds the admin role here, which can still configure the contract, so the path is not closed for good.
- Ruled out: this being the live implementation of the proxy 0xd06029b23e9d4cd24bad01d436837fa02b8f0dd9: that proxy's implementation() returns 0x07573ec6a0c0f1b04e73cc60f2d1054bfe2f6525, whose runtime code differs from this address's; the proxy's admin 0x4fb08a8288f39d4fece57e881ab0740202d26b9b holds no admin role here.
- Ruled out: a rated issue: no fixed gas amount is given to the precompile (the call is a plain Solidity ecrecover), and no signature another party holds is rechecked later.

### Questions

- Who controls 0x60dc9d38c6785d4ab07a5cbbeec918883f23fc56, the only admin here? It is a call executor that only one caller, fixed by a hash in its code, can use; that caller is not established, so the team that would act is not either.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
