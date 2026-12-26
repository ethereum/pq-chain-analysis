---
id: contract-3d429d67-rotate-signer-before-migrating
format: 2
title: Smart-account owners must hand over this validator before taking real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an owner's address takes real code; the account can first move ownership to a new
  key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  code: bytecode
  code_url: https://etherscan.io/address/0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18#code
  copies: 4
  family: 40bee7cfbfba411e0eca992cf4d451b8
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Move each account's owner to a new key with proposeOwner and acceptOwner before the old owner's address
  takes real code.
evidence_level: bytecode
checks:
- id: ecrec
  bytecode: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  has: 60015afa
  says: the code calls the ecrecover precompile with all remaining gas (PUSH1 1, GAS, STATICCALL)
  for:
  - evidence-1
  - justification
  - what
- id: seluo
  selector: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32)
  says: validateUserOp is in the deployed code
  for:
  - evidence-1
  - what
- id: sel1271
  selector: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  fn: isValidSignatureWithSender(address,bytes32,bytes)
  says: isValidSignatureWithSender is in the deployed code
  for:
  - what
- id: selpropose
  selector: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  fn: proposeOwner(address)
  says: proposeOwner is in the deployed code
  for:
  - action
  - evidence-1
  - justification
- id: selaccept
  selector: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  fn: acceptOwner(address)
  says: acceptOwner is in the deployed code
  for:
  - action
  - evidence-1
  - justification
- id: ismod
  call: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  fn: isModuleType(uint256)(bool)
  args:
  - '1'
  is: 'true'
  says: the module declares itself an ERC-7579 validator
  for:
  - what
- id: owner
  call: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  fn: ownerOf(address)(address)
  args:
  - '0x2e5f96e33303f9b830feb725359ceb33a233f836'
  is: '0x11B89263196047a04B9faB34024353668F8b3a16'
  says: the owner stored for the account that installed it
  for:
  - evidence-2
  - justification
  - what
  - whose
- id: pending
  call: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  fn: pendingOwnerOf(address)(address)
  args:
  - '0x2e5f96e33303f9b830feb725359ceb33a233f836'
  is: '0x0000000000000000000000000000000000000000'
  says: no handover is pending for that account
  for:
  - action
- id: ownereoa
  code: '0x11b89263196047a04b9fab34024353668f8b3a16'
  is: empty
  says: that owner is an ordinary account with no code at the block
  for:
  - evidence-2
  - what
- id: acct
  code: '0x2e5f96e33303f9b830feb725359ceb33a233f836'
  is: contract
  says: the account that installed it is a smart account
  for:
  - whose
- id: install
  tx: '0x4cdaa80267930646c89c551090e616cff46f28a369572fdfb384ff834f8c9326'
  to: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  ok: true
  says: the EntryPoint transaction that created the account and installed the module succeeded
  for:
  - evidence-2
  - whose
- id: installlog
  logs: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  topic: '0x381c0d11398486654573703c51ee8210ce9461764d133f9f0e53b6a539705331'
  from: 26238286
  to: 26238286
  count: 1
  says: the module emitted OwnerChanged in that transaction's block
  for:
  - evidence-2
- id: validate-sel
  bytecode: '0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18'
  has: '97003203'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x2e5f96e33303f9b830feb725359ceb33a233f836'
  fn: entryPoint()(address)
  is: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  says: "account 0x2e5f96e3..., whose operations this module validates, trusts EntryPoint v0.8"
  for: [what]
- id: handleops-open
  call: '0x4337084d9e255ff0702461cf8895ce9e3b5ff108'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.8 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r76-3d429d67, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-76, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: PQ-17; ERC-7579 validator approves an account''s operations only with ECDSA
    from the stored owner; the account can hand over with proposeOwner/acceptOwner. In use by 0x2e5f96e3. Bytecode,
    candidate. Refuter agrees.'
- who: "reader-76"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode validator compares recovery with per-account stored owner, no 1271; proposeOwner/acceptOwner; installed by an account (tx cited)"
  claims: "0f63bba198a5f7fcb37b935f83540bee80a590d5ae2f5b86ddee2a167b43647f"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the module's validateUserOp recovers the stored owner key in the bundler's transaction, before the key's code can run, so no vouch can be set; unfixed no-vouch holds."
  claims: "2fc63d190a4d4fd381ef31ff1148e31e8b4b74731da4063889361d3259a1647a"
related: []
---

## What happens

This validator module approves a smart account's operations and signatures when they are signed with ECDSA by the one owner it stores for that account. If the owner's account takes real code, it can send its own operation to EntryPoint v0.8: its wallet runs first and vouches.

## Evidence

- The [unverified code](https://etherscan.io/address/0x3d429d67eb0d1d5f11bd19e1939ed5903442ca18#code) recovers the signer with ECDSA and has proposeOwner and acceptOwner to replace an account's owner.
- [An account installed it](https://etherscan.io/tx/0x4cdaa80267930646c89c551090e616cff46f28a369572fdfb384ff834f8c9326) with an ordinary account as its owner.

## Reviewer notes

### Mechanism

Unverified ERC-7579 validator (isModuleType(1) is true). It keeps one owner per account in a mapping keyed by the calling account. onInstall sets it and emits OwnerChanged; onUninstall clears it. validateUserOp requires userOp.sender to be the caller and the nonce key to name this validator, strips a 20-byte prefix equal to this address from the signature, recovers the raw userOpHash with OpenZeppelin-style tryRecover (precompile 1 called with all remaining gas) and returns 0 only when the result equals the stored owner. isValidSignatureWithSender does the same and returns 0x1626ba7e. proposeOwner, called by the account itself, records a pending owner; acceptOwner(account), called by that pending owner, makes it the owner. Read from the bytecode and a decompilation, and confirmed by eth_call at the block with a state override that set a test account's owner to a test key: a matching signature returned 0 from validateUserOp and 0x1626ba7e from isValidSignatureWithSender; a wrong one returned 1 and 0xffffffff.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: the only external call in the code is the STATICCALL to precompile 1, so the owner is never asked.
- Ruled out: a fixed gas amount: the recovery is called with all remaining gas (GAS before STATICCALL), so nothing breaks under EIP-8151 with nobody migrating.
- Ruled out: an unused address: account 0x2e5f96e33303f9b830feb725359ceb33a233f836 installed it at block 26,238,286 and its owner is set at the block; three more addresses run the same code (dossier), not named in the dossier and not reviewed here.
- Ruled out: a lock of the account's funds: that account validated the installing operation through another validator (0xe6baf179…), so a second path may exist per account; not shown in general, so impact is liveness.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.8 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
