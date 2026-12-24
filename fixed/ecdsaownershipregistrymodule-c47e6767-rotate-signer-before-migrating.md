---
id: ecdsaownershipregistrymodule-c47e6767-rotate-signer-before-migrating
format: 2
title: Biconomy account owners must replace their key before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; the owner can bundle its own operation, so its wallet vouches first."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc47e67676551bb74cabe6f1925172a8035955b82'
  name: EcdsaOwnershipRegistryModule
  project: biconomy
  code: verified
  code_url: https://etherscan.io/address/0xc47e67676551bb74cabe6f1925172a8035955b82#code
  copies: 5
  family: 2635f88c10446d6505b4abf1ac550119
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-locked
action: Have each account owner move ownership to a fresh EOA with transferOwnership before giving the owner's address
  real code.
evidence_level: source
checks:
- id: project
  source: '0xc47e67676551bb74cabe6f1925172a8035955b82'
  file: contracts/smart-account/modules/EcdsaOwnershipRegistryModule.sol
  line: 8
  has: ECDSA ownership Authorization module for Biconomy Smart Accounts.
  says: the verified source names Biconomy Smart Accounts as its users
  for:
  - project
  - what
- id: stored
  source: '0xc47e67676551bb74cabe6f1925172a8035955b82'
  file: contracts/smart-account/modules/EcdsaOwnershipRegistryModule.sol
  line: 165
  has: address expectedSigner = _smartAccountOwners[smartAccount];
  says: the expected signer is the owner stored for the smart account
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xc47e67676551bb74cabe6f1925172a8035955b82'
  file: contracts/smart-account/modules/EcdsaOwnershipRegistryModule.sol
  lines:
  - 169
  - 178
  has: if (expectedSigner == recovered) {
  says: the signature is recovered with ECDSA and accepted only if it equals the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: userop
  source: '0xc47e67676551bb74cabe6f1925172a8035955b82'
  file: contracts/smart-account/modules/EcdsaOwnershipRegistryModule.sol
  line: 96
  has: if (_verifySignature(userOpHash, cleanEcdsaSignature, userOp.sender)) {
  says: user operations of the account are validated by this signature check
  for:
  - what
- id: eoaonly
  source: '0xc47e67676551bb74cabe6f1925172a8035955b82'
  file: contracts/smart-account/modules/EcdsaOwnershipRegistryModule.sol
  line: 14
  has: Only EOA owners supported, no Smart Account Owners
  says: the module supports no owner with code
  for:
  - what
- id: rotate
  source: '0xc47e67676551bb74cabe6f1925172a8035955b82'
  file: contracts/smart-account/modules/EcdsaOwnershipRegistryModule.sol
  lines:
  - 56
  - 60
  has: _transferOwnership(msg.sender, owner);
  says: transferOwnership replaces the owner of the calling smart account only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: noteoa
  source: '0xc47e67676551bb74cabe6f1925172a8035955b82'
  file: contracts/smart-account/modules/EcdsaOwnershipRegistryModule.sol
  line: 57
  has: if (_isSmartContract(owner)) revert NotEOA(owner);
  says: a new owner with code is refused
  for:
  - action
  - evidence-2
- id: inittx
  tx: '0x07ae5d0c366b0b6ab2136afc7dfde30b16e70b8c9c3ce272c0f8c0b8fc86018c'
  to: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  ok: true
  says: an entry point transaction that deployed a smart account and registered its owner in this module
  for:
  - evidence-3
- id: inuse
  call: '0xc47e67676551bb74cabe6f1925172a8035955b82'
  fn: getOwner(address)(address)
  args:
  - '0xf80b2bab07c40c55e948eb1a816a9b63d2bb7437'
  is: '0x529c4a6074ce9ea052ecde1ac8e4b935fcd78539'
  says: the module holds an owner for smart account 0xf80b…7437
  for:
  - evidence-3
  - whose
- id: enabled
  call: '0xf80b2bab07c40c55e948eb1a816a9b63d2bb7437'
  fn: isModuleEnabled(address)(bool)
  args:
  - '0xc47e67676551bb74cabe6f1925172a8035955b82'
  is: true
  says: that smart account has this module enabled
  for:
  - evidence-3
  - whose
- id: modules
  call: '0xf80b2bab07c40c55e948eb1a816a9b63d2bb7437'
  fn: getModulesPaginated(address,uint256)(address[],address)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 10
  is:
  - - '0xc47e67676551bb74cabe6f1925172a8035955b82'
  - '0x0000000000000000000000000000000000000001'
  says: this module is the only module enabled on that account
  for:
  - evidence-3
- id: direct
  call: '0xf80b2bab07c40c55e948eb1a816a9b63d2bb7437'
  fn: execute(address,uint256,bytes)()
  args:
  - '0x529c4a6074ce9ea052ecde1ac8e4b935fcd78539'
  - 0
  - 0x
  from: '0x529c4a6074ce9ea052ecde1ac8e4b935fcd78539'
  reverts_with: '0xe6fce6a5000000000000000000000000529c4a6074ce9ea052ecde1ac8e4b935fcd78539'
  says: 'the owner cannot execute from the account directly: CallerIsNotEntryPoint'
  for:
  - what
- id: direct2
  call: '0xf80b2bab07c40c55e948eb1a816a9b63d2bb7437'
  fn: updateImplementation(address)()
  args:
  - '0x529c4a6074ce9ea052ecde1ac8e4b935fcd78539'
  from: '0x529c4a6074ce9ea052ecde1ac8e4b935fcd78539'
  reverts_with: '0x47762421000000000000000000000000529c4a6074ce9ea052ecde1ac8e4b935fcd78539'
  says: 'the owner cannot upgrade the account directly: CallerIsNotEntryPointOrSelf'
  for:
  - what
- id: entrypoint-used
  call: '0xf80b2bab07c40c55e948eb1a816a9b63d2bb7437'
  fn: entryPoint()(address)
  is: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  says: "account 0xf80b2bab..., whose operations this module validates, trusts EntryPoint v0.6"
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
reviews:
- who: r57-c47e6767, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Biconomy ECDSAOwnershipRegistryModule (verified): accepts only an ECDSA signature from the owner
    stored for each smart account, no ERC-1271 and no code-size branch; transferOwnership changes the caller account''s
    owner and refuses an owner with code. An owner whose address takes real code stops counting, so owners move
    ownership to a fresh key first. Re-rated LOW to INFORMATIONAL, PQ-17; impact funds-locked shown on sample account
    0xf80b...7437 (this module only; direct execute reverts). The old row''s 1,693 txs count all 5 copies; the dossier
    shows 0 calls here. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifySignature recovers and matches the stored owner, no 1271 (lines 160-180); transferOwnership by the account only, refuses code (line 57); in use"
  claims: "7daa6218f67d4e30ed414e71a51e16583610489743c57430c348575d2ed97650"
- who: "skylenet:T-01a27c65-fe75-7002-b991-21a8a5b6612c, DeepSeek"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovery runs with the EntryPoint as caller and the signer is not the sender; the signer's code cannot run first, so unfixed no-vouch holds."
  claims: "dcc3d5d868cf3a27a1be7d94c6873e31183d0b517407288e657a48af5809152d"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the signer of the operation sends it to EntryPoint v0.6 itself; its own wallet runs first in that transaction and vouches for its signature."
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "cd5914645d82354c969392009b2484e62dee38f07936ea318a44ba5c7e629ec7"
related: []
---

## What happens

This module lets a Biconomy account act when its stored owner signs with ECDSA. If the owner's account takes real code, it can send its own operation to EntryPoint v0.6, so its wallet runs first and vouches; a wallet that can't vouch locks an account that relies on this module alone.

## Evidence

- The [verified source](https://etherscan.io/address/0xc47e67676551bb74cabe6f1925172a8035955b82#code) recovers the signature with ECDSA and accepts it only if it matches the owner stored for the account.
- Only the smart account itself can [replace its owner](https://etherscan.io/address/0xc47e67676551bb74cabe6f1925172a8035955b82#code), and the new owner must be an address without code.
- A smart account [registered its owner](https://etherscan.io/tx/0x07ae5d0c366b0b6ab2136afc7dfde30b16e70b8c9c3ce272c0f8c0b8fc86018c) here through the ERC-4337 entry point and has no other module.

## Reviewer notes

### Mechanism

validateUserOp (line 96) and isValidSignature / isValidSignatureForAddress (lines 109-134) call _verifySignature (lines 160-180), which loads the owner stored for the smart account, recovers the signature with ECDSA over the personal_sign hash and then the raw hash, and accepts only a match. There is no ERC-1271 or code-size branch for an owner with code (line 14 says only EOA owners are supported). The owner is set by initForSmartAccount (lines 43-49) and changed only by transferOwnership or renounceOwnership (lines 56-68), both keyed on msg.sender, so only the smart account itself can rotate; transferOwnership refuses a new owner with code (line 57). Example account 0xf80b2bab07c40c55e948eb1a816a9b63d2bb7437 (SmartAccount 2.0.0 proxy) has this module as its only enabled module and owner 0x529c4a6074ce9ea052ecde1ac8e4b935fcd78539; at the block a direct execute or updateImplementation from that owner reverts (CallerIsNotEntryPoint, CallerIsNotEntryPointOrSelf), so such an account acts only through the entry point, which validates through this module. If its owner's address takes real code unrotated, nothing can authorize the account again.

### Checks

- Header facts: this address alone, at block 26,438,999; 5 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: _verifySignature has none (lines 160-180).
- Ruled out: a direct owner path on the example account: execute and updateImplementation called by the owner revert at the block.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA with all gas forwarded; the dossier lists no replays failing under the change alone.
- Ruled out: accounts that enable another module beside this one may still act through it; the card's lock applies to accounts that rely on this module alone.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.6 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: #5002: re-judged by the self-bundling ruling: covered.
