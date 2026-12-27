---
id: hcaownerandsessionvalidator-a818428e-signed-shortcut-lost
format: 2
title: HCA account owners with real code lose signed operations, not direct control
status: confirmed
severity: INFORMATIONAL
justification: 'Breaks only if the owner''s account takes real code; anyone may send the signed call, so its own wallet can, and vouch.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa818428ed2f3f949bdc71b8a15bdd7b5d27ce938'
  name: HCAOwnerAndSessionValidator
  label: 'ENS: HCA Owner And Session Validator'
  code: verified
  code_url: https://etherscan.io/address/0xa818428ed2f3f949bdc71b8a15bdd7b5d27ce938#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 8128
impact: liveness
action: Use executeByOwner from the owner's account directly once it has real code; signed and session operations
  stop for it.
evidence_level: source
checks:
- id: owner-cmp
  source: '0xa818428ed2f3f949bdc71b8a15bdd7b5d27ce938'
  file: src/hca/HCAOwnerAndSessionValidator.sol
  lines:
  - 237
  - 241
  has: if (HCASignatureLib.recover(hash, data) != expectedOwner) {
  says: a 65-byte signature must recover to the owner the calling account reports, else the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-read
  source: '0xa818428ed2f3f949bdc71b8a15bdd7b5d27ce938'
  file: src/hca/HCAOwnerAndSessionValidator.sol
  line: 300
  has: try IStandaloneHCAOwner(account).ownerAndSessionNonce() returns (
  says: the owner is read from the calling account, not stored here
  for:
  - evidence-1
  - what
- id: userop
  source: '0xa818428ed2f3f949bdc71b8a15bdd7b5d27ce938'
  file: src/hca/HCAOwnerAndSessionValidator.sol
  lines:
  - 262
  - 264
  has: HCASignatureLib.isValidUserOpSignature(expectedOwner, userOpHash, userOp.signature)
  says: a UserOperation is valid only if its signature recovers to the account's owner
  for:
  - what
- id: userop-lib
  source: '0xa818428ed2f3f949bdc71b8a15bdd7b5d27ce938'
  file: src/hca/libraries/HCASignatureLib.sol
  lines:
  - 109
  - 110
  has: return signer != address(0) && signer == expectedSigner;
  says: the UserOperation check compares the ecrecover result with the owner and asks nothing else
  for:
  - what
- id: ecrecover
  source: '0xa818428ed2f3f949bdc71b8a15bdd7b5d27ce938'
  file: src/hca/libraries/HCASignatureLib.sol
  line: 68
  has: return ecrecover(digest, v, r, s);
  says: recovery is the ecrecover precompile
  for:
  - what
- id: acct-impl
  storage: '0x6cd56cb635ba5215d4476ec499d94f842addf2fb'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000116f462fa078ec0009e9b25dcd60309e70aac4f4'
  says: the sampled HCA account runs implementation 0x116f462f
  for:
  - evidence-1
- id: impl-fixes
  bytecode: '0x116f462fa078ec0009e9b25dcd60309e70aac4f4'
  has: a818428ed2f3f949bdc71b8a15bdd7b5d27ce938
  says: the HCA implementation's code holds this validator's address
  for:
  - evidence-1
- id: acct-owner
  call: '0x6cd56cb635ba5215d4476ec499d94f842addf2fb'
  fn: ownerAndSessionNonce()(address,uint96)
  is:
  - '0x75253ce53f83d5c42b0338a9b2f459cf4f31dba0'
  - 0
  says: the sampled account reports owner 0x75253ce5
  for:
  - evidence-2
- id: owner-code
  code: '0x75253ce53f83d5c42b0338a9b2f459cf4f31dba0'
  is: empty
  says: 'that owner has no code at the block: a plain key'
  for:
  - evidence-2
- id: impl-has-exec
  bytecode: '0x116f462fa078ec0009e9b25dcd60309e70aac4f4'
  has: 63f9056eaa
  says: the HCA implementation dispatches executeByOwner((address,uint256,bytes)[])
  for:
  - action
  - evidence-2
- id: owner-direct-ok
  call: '0x6cd56cb635ba5215d4476ec499d94f842addf2fb'
  data: '0xf9056eaa00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000075253ce53f83d5c42b0338a9b2f459cf4f31dba0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x75253ce53f83d5c42b0338a9b2f459cf4f31dba0'
  is: ''
  says: the owner's direct executeByOwner call succeeds without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: nonowner-direct-refused
  call: '0x6cd56cb635ba5215d4476ec499d94f842addf2fb'
  data: '0xf9056eaa00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000002000000000000000000000000075253ce53f83d5c42b0338a9b2f459cf4f31dba0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x5cd83192'
  says: 'the same call from a non-owner reverts CallerNotOwner: the gate is the owner as caller'
  for:
  - evidence-2
  - what
- id: owner-call-runs
  call: '0x6cd56cb635ba5215d4476ec499d94f842addf2fb'
  data: '0xf9056eaa000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000a818428ed2f3f949bdc71b8a15bdd7b5d27ce9380000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000041234567800000000000000000000000000000000000000000000000000000000'
  from: '0x75253ce53f83d5c42b0338a9b2f459cf4f31dba0'
  reverts: true
  says: 'executeByOwner from the owner really makes the call: a call to a target without that function makes it
    revert'
  for:
  - action
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: "open-sender"
  call: "0x000000000004598d17aad017bf0734a364c5588b"
  data: "0x00000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000c80000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000014000000000050a4bbbc2e57804395a0c209353e1c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000b8000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000007c9280836c742bf21897a78e2c98cc5f5c5473a370a081e5611b3671bf0000000000000000000000001dc6ba4346d3a90222777d8a1132d1253bf20722000000000000000000000000116f462fa078ec0009e9b25dcd60309e70aac4f40000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000a244035b7b10000000000000000000000000000000000000000000000000000000000000080000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000582f3d9700000000000000000000000000118f4200000000000000000000000000010b3500000000000000000000000065f075baf6587c4dc1f562eba43440de02ac0f1e0002adb87ce637fbf1de62c4df2ad9c11bf23d15d44c99ef3540e315a4fb5276000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000005c0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000004e20201000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000002e000000000000000000000000000000000000000000000000000000000000003e0000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000044095ea7b30000000000000000000000001d7df6ddc7328ac827eb4d7f171c60afb7f9a5990000000000000000000000000000000000000000000000000000000000118f4200000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e4d505accf0000000000000000000000001dc6ba4346d3a90222777d8a1132d1253bf2072200000000000000000000000065f075baf6587c4dc1f562eba43440de02ac0f1e0000000000000000000000000000000000000000000000000000000001b57d78000000000000000000000000000000000000000000000000000000006b297f69000000000000000000000000000000000000000000000000000000000000001b5aadb0682db329bec66bfaa3cff903baef97dd02c2845cff2f6acc77b36aab7973946d8f3b9ddeae93cbf75c7dd5ae03d8e0472a12aa71a7f60942e9c0990afb00000000000000000000000000000000000000000000000000000000000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000006423b872dd0000000000000000000000001dc6ba4346d3a90222777d8a1132d1253bf2072200000000000000000000000065f075baf6587c4dc1f562eba43440de02ac0f1e0000000000000000000000000000000000000000000000000000000001b57d7800000000000000000000000000000000000000000000000000000000000000000000000000000000d6d8369e55c94ae8afa714e6cf7ab5be54d5cc81000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000024f14fcbc8d9b4cb10cb0d9772cc7712be4b899907f4da145ccf81a004a3913e13c38b56430000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003ae000000000000000000000000000000000000000005ee5c2f408d64f313bccb0fc2e1df968971d48ab173e968a22821e3e1f6d96ab147273f63c3ce4f94559f5e3d043c83a89ded15fb00006b2ac2ab000000000000000000000000031b250d21152581278a04044a5553e627ee002ca0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000004a817c80000000007a120000000000000000005f5e10000010000000000000001744aeaae839bc113c87b949e525521424cbbca031ed217b755c0f33fc10923e62b1f496399b4cafa45b485b6282f923de534e3e814aec0fc4f1fe4018eb8e894268e91ed1ef97fbc0fd025a0648a39a07394404f8dc9d124251fe48980e479281c0002adb87ce637fbf1de62c4df2ad9c11bf23d15d44c99ef3540e315a4fb5276a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000000000000000582f3d97000000000000000000118f42000000010b35020104a0b86991c6218b36c1d19d4a2e9eb0ce3606eb48000044095ea7b30000000000000000000000001d7df6ddc7328ac827eb4d7f171c60afb7f9a5990000000000000000000000000000000000000000000000000000000000118f42a0b86991c6218b36c1d19d4a2e9eb0ce3606eb480000e4d505accf0000000000000000000000001dc6ba4346d3a90222777d8a1132d1253bf2072200000000000000000000000065f075baf6587c4dc1f562eba43440de02ac0f1e0000000000000000000000000000000000000000000000000000000001b57d78000000000000000000000000000000000000000000000000000000006b297f69000000000000000000000000000000000000000000000000000000000000001b5aadb0682db329bec66bfaa3cff903baef97dd02c2845cff2f6acc77b36aab7973946d8f3b9ddeae93cbf75c7dd5ae03d8e0472a12aa71a7f60942e9c0990afba0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800006423b872dd0000000000000000000000001dc6ba4346d3a90222777d8a1132d1253bf2072200000000000000000000000065f075baf6587c4dc1f562eba43440de02ac0f1e0000000000000000000000000000000000000000000000000000000001b57d78d6d8369e55c94ae8afa714e6cf7ab5be54d5cc81000024f14fcbc8d9b4cb10cb0d9772cc7712be4b899907f4da145ccf81a004a3913e13c38b5643c173fcf2758f0aba6ad529d517650a80e42d43a8b944fed7d0c6370d781e741e17ad62fbe26a17464111846cf64c975819f4d0144affd41d0f26260ea79ff1d42000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004172af221dcf771f9947ad8285c3b3b8322931fc330dd82eff87c373e6752c0c9f6a61fcaf193dfac4561f974e313648ef7b21d20ae51c1753325f9bbb8b8e74501b00000000000000000000000000000000000000000000000000000000000000"
  from: "0xca11bde05977b3631167028862be2a173976ca11"
  at: 26680586
  is: "0x"
  says: "a real signed call also succeeds when another account, one with code, sends it"
  for:
  - what
  - justification
- id: "real-tx"
  tx: "0xc3d4f3580ddfc94ca4cf25f18f451494e61f18ad8d626ef7891e4e8e122b28af"
  to: "0x000000000004598d17aad017bf0734a364c5588b"
  ok: true
  says: "that transaction succeeded on chain"
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a818428e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: HCAOwnerAndSessionValidator (verified): owner checks compare an ECDSA recovery with the account''s
    owner, with no ERC-1271 path, but the owner keeps direct control through executeByOwner (a non-owner gets CallerNotOwner).
    So this is a signed-shortcut notice, PQ-19, INFORMATIONAL (was LOW, filed under PQ-17): the first draft''s refuter
    showed the direct path, the row was redone, and the second refuter agreed.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Owner ecrecover gate at HCAOwnerAndSessionValidator.sol:237-241 and :262-264 (no ERC-1271 or code branch); the node shows the owner's direct executeByOwner succeeds and a non-owner's reverts"
  claims: "9b9494cdd77a7815e8b93a0413ab0e4e86633bf1ed603fd7081fd968de852ea8"
- who: "skylenet:T-01a28ad9-f050-7679-8599-57d56b924c76, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the recovery runs in validateUserOp or validatePaymasterUserOp before any code of the signer, so no vouch can be set there"
  claims: "4d64a43845cd2a85227514ff7c3847eba26650be302af8bf28c370c37ee1da47"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "fixed: anyone may send the signed call, so the signer's own wallet can send it and vouch first."
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks pass. Any account, also one with code, may send the signed call (open-sender), so the signer's own wallet can send it and vouch first: covered."
  claims: "717e1f1edd60e4b745b491ac75b1d068f15480a4d271b87ed180a84d091b2b42"
related: []
---

## What happens

This validator approves an HCA account's signed and session operations only when they recover to the account's owner. An owner whose account takes real code can send such an operation itself, so its wallet runs first and vouches. It can also act directly through executeByOwner.

## Evidence

- [isValidSignatureWithSender](https://etherscan.io/address/0xa818428ed2f3f949bdc71b8a15bdd7b5d27ce938#code) recovers the signature with ECDSA and requires the owner the calling account reports.
- On a sampled [account](https://etherscan.io/address/0x6cd56cb635ba5215d4476ec499d94f842addf2fb), its owner's direct executeByOwner call succeeds; another sender's reverts CallerNotOwner.

## Reviewer notes

### Mechanism

isValidSignatureWithSender (lines 229-246): only the IntentExecutor may present a hash; a 65-byte signature is recovered with HCASignatureLib.recover (plain ecrecover, line 68 of the library) and must equal the owner returned by ownerAndSessionNonce() of msg.sender, the calling account (lines 238-239, 300). Longer data is a session envelope: the owner's ECDSA signature over a multi-chain session authorization must recover to the same owner (HCASmartSessionLib lines 114-117), and the session key's signature must recover to the session key named in the proof (line 408). validateUserOp (lines 254-267) checks a UserOperation signature with isValidUserOpSignature, which recovers raw and EIP-191 digests with ecrecover and compares with the owner (library lines 77-111). The module stores nothing: the owner lives in each HCA account. The sampled account 0x6cd56cb6 is a clone whose EIP-1967 slot points to 0x116f462f, whose runtime code embeds this validator's address; its owner is 0x75253ce5, an address without code at the block. The implementation also dispatches executeByOwner((address,uint256,bytes)[]) (0xf9056eaa), gated on the owner as caller with no signature: called from the owner it runs the given calls (a call to a target that reverts makes it revert), from anyone else it reverts CallerNotOwner. Any account may send a signed intent to the IntentExecutor, so the owner's own wallet can send it and vouch first.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for an owner or session key with real code: none in isValidSignatureWithSender (lines 229-246), validateUserOp (lines 254-267) or HCASignatureLib (lines 31-111).
- Ruled out: a refusal of the owner: execute(bytes32,bytes) from the owner reverts AccountAccessUnauthorized (0xac52ccbe), but executeByOwner from the owner succeeds, so the owner keeps a direct path and only signed operations through this validator are lost.
- Ruled out: a signature checked later by another party (PQ-15): every signature is checked in the call that uses it.
- Ruled out: the session key: it is named in each owner-signed session proof, so the owner picks another key for a new session; it is not a stored key.
- Ruled out: a tight gas limit on a signed UserOperation at the new recovery price: not settled, no replay exists for this code; recovery forwards all gas, so any failure would be a sender's gas limit, a separate issue from this notice.
- Ruled out: replacing an account's owner: not established; the implementation shows no owner setter by selector and its source was not read. The action does not depend on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5010: re-judged by the owner's rulings of 2026-12-23 and moved to fixed/.
