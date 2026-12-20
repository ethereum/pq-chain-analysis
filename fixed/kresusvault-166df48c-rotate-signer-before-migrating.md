---
id: kresusvault-166df48c-rotate-signer-before-migrating
format: 2
title: Kresus account's trustee recovery fails if a signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the trustee or verifier moves to real code; the owner can replace the trustee first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x166df48ceb5149d6cf5c41994ebdb5bd0a3f620a'
  name: KresusVault
  code: verified
  code_url: https://etherscan.io/address/0xf9c0176ebc83816187729d0b160a700ba4bfc4d0#code
  proxy_of: '0xf9c0176ebc83816187729d0b160a700ba4bfc4d0'
  copies: 8
  family: 0b4508e967f18c546ac2990b4e4cd0f7
  upgradeable: 'yes'
  admin: '0x609f311831b35a7576cbb305c2de652746723039'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Replace the trustee with setTrustee before the trustee's account takes real code.
evidence_level: source
checks:
- id: recoverfn
  source: '0xf9c0176ebc83816187729d0b160a700ba4bfc4d0'
  file: contracts/KresusVault.sol
  lines:
  - 152
  - 166
  has: _transferOwnership(_TRUSTEE);
  says: transferOwnershipTrustee verifies two signatures, then makes the trustee the owner
  for:
  - evidence-1
  - what
- id: signers
  source: '0xf9c0176ebc83816187729d0b160a700ba4bfc4d0'
  file: contracts/KresusVault.sol
  lines:
  - 303
  - 305
  has: signers[1] = kresusconstants()._KRESUS_VERIFIER();
  says: the two signers are the stored trustee and the verifier from the constants contract
  for:
  - evidence-1
  - what
- id: tryrec
  source: '0xf9c0176ebc83816187729d0b160a700ba4bfc4d0'
  file: contracts/helpers/MultisigAuth.sol
  lines:
  - 33
  - 43
  has: recovered == signers[i]
  says: each signature is recovered with ECDSA and compared with its signer; both must match
  for:
  - evidence-1
  - justification
  - what
- id: settrustee
  source: '0xf9c0176ebc83816187729d0b160a700ba4bfc4d0'
  file: contracts/KresusVault.sol
  line: 134
  has: function setTrustee(address _trustee) external onlyAuthorized {
  says: setTrustee replaces the trustee and is onlyAuthorized
  for:
  - action
  - evidence-2
  - justification
  - what
- id: auth
  source: '0xf9c0176ebc83816187729d0b160a700ba4bfc4d0'
  file: contracts/common/BaseLightAccount.sol
  lines:
  - 123
  - 131
  has: '!_isFromOwner()'
  says: onlyAuthorized admits the entry point, the account itself or the owner
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: fromowner
  source: '0xf9c0176ebc83816187729d0b160a700ba4bfc4d0'
  file: contracts/KresusVault.sol
  line: 257
  has: return msg.sender == owner();
  says: the owner calling directly counts as authorized
  for:
  - what
  - whose
- id: execute
  source: '0xf9c0176ebc83816187729d0b160a700ba4bfc4d0'
  file: contracts/common/BaseLightAccount.sol
  lines:
  - 43
  - 49
  has: ) external virtual onlyAuthorized {
  says: execute moves the account's assets for the owner, the entry point or itself
  for:
  - whose
- id: erc1271
  source: '0xf9c0176ebc83816187729d0b160a700ba4bfc4d0'
  file: contracts/KresusVault.sol
  lines:
  - 342
  - 348
  has: _isValidContractOwnerSignatureNow(userOpHash, signature)
  says: a user operation of type CONTRACT is checked through the owner's ERC-1271
  for:
  - what
- id: owner
  call: '0x166df48ceb5149d6cf5c41994ebdb5bd0a3f620a'
  fn: owner()(address)
  is: '0x609f311831b35a7576cbb305c2de652746723039'
  says: the account's owner at the block
  for:
  - action
  - evidence-2
- id: trustee
  call: '0x166df48ceb5149d6cf5c41994ebdb5bd0a3f620a'
  fn: _TRUSTEE()(address)
  is: '0x61c92b5ad41431c5255d0a8e3abdda8adfd1eb2f'
  says: a trustee is set at the block
  for:
  - what
- id: verifier
  call: '0x594304fa9eb2b90f866fc212dbede58fba887017'
  fn: _KRESUS_VERIFIER()(address)
  is: '0x47eb0e10ad962225f5536cb7b5422a6354852180'
  says: the verifier the account's constants contract names
  for:
  - what
- id: consts
  call: '0x166df48ceb5149d6cf5c41994ebdb5bd0a3f620a'
  fn: _kConstants()(address)
  is: '0x594304fa9eb2b90f866fc212dbede58fba887017'
  says: the constants contract this account reads
  for:
  - what
- id: use
  tx: '0x01cb8b0761a54171ef82e3f1c342d970488ad66f6873c49822770b3633a71740'
  to: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  ok: true
  says: a handleOps transaction to the EntryPoint in which this account recovered its owner succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-166df48c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: KresusVault account proxy: transferOwnershipTrustee hands ownership over on plain ECDSA signatures
    from the stored trustee and Kresus''s verifier, with no ERC-1271 path; the owner replaces the trustee with setTrustee
    and keeps control by direct calls or ERC-1271. Migration notice, PQ-17, INFORMATIONAL (from LOW). Candidate:
    who can replace the verifier key in the unverified constants contract is open. Refuter agreed; no corrections
    by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MultisigAuth.sol 33-43 tryRecovers trustee and verifier with no ERC-1271; setTrustee is onlyAuthorized (owner, entry point, self); trustee and owner read at the block"
  claims: "93455411e60eaba993876dbb06344d1c1dc12a5766989c35fe945e0bc0396ef2"
- who: "casparschwa:T-01a289a5-377b-771f-bf53-5cdc1f1e73ed, Claude"
  date: 2026-12-19
  by: ai-assisted
  verdict: confirmed
  note: "fixed: the owner 0x609f...3039 (owner) calls setTrustee directly; onlyAuthorized admits it by the plain check msg.sender == owner() (settrustee, auth, fromowner), and the trustee is replaced without any signature being recovered. No check shows that the owner is live; this rests on the presumption that an admin is unable to act only when that is shown."
related: []
---

## What happens

This account hands ownership to its stored trustee when the trustee and Kresus's verifier both sign with ECDSA. If either moves its account to real code, that recovery fails; an EIP-7702 delegation keeps working. The owner can replace the trustee and keeps control by direct calls or ERC-1271.

## Evidence

- [transferOwnershipTrustee](https://etherscan.io/address/0xf9c0176ebc83816187729d0b160a700ba4bfc4d0#code) needs ECDSA signatures from the trustee and the verifier, with no ERC-1271 path.
- [setTrustee](https://etherscan.io/address/0xf9c0176ebc83816187729d0b160a700ba4bfc4d0#code) lets the owner, or a user operation it signs, replace the trustee.

## Reviewer notes

### Mechanism

The proxy runs KresusVault, an ERC-4337 account. transferOwnershipTrustee (KresusVault.sol 152-166) requires a stored trustee, calls _verifyThresholdSignatures (290-321), which builds the signer list [_TRUSTEE, constants._KRESUS_VERIFIER()] and requires both through validateThrusholdSignatures (MultisigAuth.sol 33-43): tryRecover only, compared with each signer. It then makes the trustee the owner. setTrustee (134-140) is onlyAuthorized: the entry point, the account itself or the owner (BaseLightAccount.sol 123-131). At the block the owner is 0x609f...3039 (an EOA, nonce 0, acting through user operations), the trustee is 0x61c9...eb2f (no code, nonce 0), and the constants contract 0x5943...7017 returns verifier 0x47eb...2180 (no code), held in its storage slot 1. The owner's own path: user operations of EOA type recover with ECDSA (326-341), but type CONTRACT asks the owner through ERC-1271 (204-214, 342-348), and the owner can call execute directly (_isFromOwner, 256-258).

### Checks

- Header facts: this address alone, at block 26,438,999; 8 addresses run this code.
- Ruled out: the owner as the affected key (the old placement): an owner with real code is still asked through ERC-1271 (signature type CONTRACT) and can call execute directly, so its control is not lost.
- Ruled out: a trustee that is unset: _TRUSTEE() returns 0x61c92b5ad41431c5255d0a8e3abdda8adfd1eb2f at the block.
- Ruled out: an address not in use: the dossier lists two handleOps transactions in the 90 days to the block in which this account recovered its owner; one is checked as a successful transaction to the EntryPoint.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA through a staticcall forwarding all gas.

### Questions

- Can the Kresus verifier key, held in storage slot 1 of the unverified constants contract 0x594304fa9eb2b90f866fc212dbede58fba887017, be replaced, and by whom? If not, a verifier that moves to real code ends trustee recovery for every account that reads these constants.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
- 2026-12-19: #3781: kept in fixed/: setTrustee replaces the key by a direct caller-checked call.
