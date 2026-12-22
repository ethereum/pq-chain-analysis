---
id: mythicseed-b5c6892d-rotate-signer-before-migrating
format: 2
title: MythicSeed's mint signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can replace the signer with setSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  name: MythicSeed
  code: verified
  code_url: https://etherscan.io/address/0xb5c6892d1a25b5a556951457ba308d31d2ba79e7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe0df109467001715658df05c95b10438e96b3616'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 455
impact: liveness
action: Replace the signer with setSigner before its account takes real code, and before the mint is reopened.
evidence_level: source
checks:
- id: ecdsa
  source: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  file: contracts/MythicSeed.sol
  line: 195
  has: address recoveredSigner = ECDSA.recover(digest, signature_);
  says: the mint request's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  file: contracts/MythicSeed.sol
  line: 196
  has: require(recoveredSigner == signer, "Unauthorized mint");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  file: contracts/MythicSeed.sol
  lines:
  - 89
  - 92
  has: signer = signer_;
  says: setSigner writes a new signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setter-owner
  source: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  file: contracts/MythicSeed.sol
  line: 90
  has: _requireCallerIsContractOwner();
  says: only the owner can call setSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: unpause
  source: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  file: contracts/MythicSeed.sol
  lines:
  - 118
  - 121
  has: _unpause();
  says: the owner can unpause the mint
  for:
  - what
- id: setmax
  source: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  file: contracts/Supply.sol
  lines:
  - 14
  - 17
  has: _maxSupply = maxSupply_;
  says: the owner can raise the supply cap
  for:
  - what
- id: owner
  call: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  fn: owner()(address)
  is: '0xe0df109467001715658df05c95b10438e96b3616'
  says: the owner that can replace the signer, unpause and raise the cap
  for:
  - action
  - justification
  - what
- id: owner-live
  nonce: '0xe0df109467001715658df05c95b10438e96b3616'
  min: 107
  says: the owner account has sent transactions
  for:
  - notes
- id: signer
  call: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  fn: signer()(address)
  is: '0x6a1564e5a692f425917ec9177d2b440b9148771b'
  says: the stored mint signer
  for:
  - notes
- id: signer-code
  code: '0x6a1564e5a692f425917ec9177d2b440b9148771b'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: paused
  call: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  fn: paused()(bool)
  is: 'true'
  says: minting is paused
  for:
  - evidence-2
  - what
- id: supply
  call: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  fn: totalSupply()(uint256)
  is: '5555'
  says: 5,555 tokens exist
  for:
  - evidence-2
  - what
- id: max
  call: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  fn: maxSupply()(uint256)
  is: '5555'
  says: the cap is 5,555, so the supply is at its cap
  for:
  - evidence-2
  - what
- id: tx
  tx: '0x166094cfe0e2f2c0a5c55ee2350a8c4fae84be2de01c498e3d318b0e59578a7b'
  to: '0xb5c6892d1a25b5a556951457ba308d31d2ba79e7'
  ok: true
  says: a signed mint (selector 0xfd4f6267) to this contract succeeded
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b5c6892d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MythicSeed: mint requests must recover to one stored signer key; the live owner (107+ txs) can replace
    it with setSigner. The signed mint is paused and fully minted (5,555) but the owner can unpause and raise the
    cap, so it is dormant, not closed. INFORMATIONAL PQ-17. Refuter agreed; no corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whenAuthorized (MythicSeed.sol:195-196) requires ECDSA.recover to equal the stored signer, with no ERC-1271 path; owner-only setSigner (89-92), unpause and setMaxSupply reopen it; node reads match"
  claims: "afa4c0749f59bfcf7baac5d79628e434d7923653c51b81a73e337d9a8a1c8f04"
related: []
---

## What happens

MythicSeed mints NFTs to a caller who shows a mint request signed with ECDSA by one stored signer key. Minting is paused and all 5,555 tokens exist; the owner can unpause it and raise the cap. If the signer's account takes real code, signed mints fail until the owner replaces the key.

## Evidence

- [mint](https://etherscan.io/address/0xb5c6892d1a25b5a556951457ba308d31d2ba79e7#code) recovers the request's signature with ECDSA and requires the stored signer; setSigner, owner only, replaces it.
- A [signed mint](https://etherscan.io/tx/0x166094cfe0e2f2c0a5c55ee2350a8c4fae84be2de01c498e3d318b0e59578a7b) succeeded; minting is now paused and the supply is at its cap of 5,555.

## Reviewer notes

### Mechanism

mint (MythicSeed.sol lines 65-87) runs the whenAuthorized modifier (lines 189-199): it hashes the MintRequest with EIP-712, recovers the signer with OpenZeppelin ECDSA.recover (line 195, the ecrecover precompile with all gas) and requires it to equal the stored signer (line 196), then whenNotPaused. setSigner (lines 89-92) replaces the signer; it calls _requireCallerIsContractOwner, which is Ownable's owner check. At block 26,438,999 the contract is paused and totalSupply equals maxSupply (5,555); the owner, an account without code that has sent 107 transactions, can unpause (lines 118-121) and raise the cap with setMaxSupply (Supply.sol lines 14-17). The signer 0x6a15...771b has no code and nonce 0: it signs off-chain only.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: whenAuthorized uses ECDSA.recover only (line 195).
- Ruled out: a closed path: paused and sold out, but the owner is a live account that can unpause and raise the cap, so the signed mint can reopen.
- Ruled out: a direct path for users: ownerMint (OwnerMint.sol lines 8-18) mints without a signature, but only for the owner.
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover as a builtin, forwarding all gas; the dossier lists no replay that fails under EIP-8151 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
