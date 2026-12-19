---
id: arrakispass-dc1fe4ff-rotate-signer-before-migrating
format: 2
title: Arrakis Pass allowlist mint stops if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: The signer's signatures stop counting if it moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  name: ArrakisPass
  code: verified
  code_url: https://etherscan.io/address/0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6ba15fc535edcae3142859b93e31a1416b79b695'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Swap the signer key with addSigner and removeSigner before its account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  file: '@divergencetech/ethier/contracts/crypto/SignatureChecker.sol'
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the signature is recovered with ECDSA and the address must be in the stored signer set
  for:
  - evidence-1
  - justification
  - what
- id: allowlist
  source: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  file: contracts/ArrakisPass.sol
  lines:
  - 108
  - 119
  has: signers.requireValidSignature(
  says: mintAllowlist, in the allowlist phase, requires a valid signature from the signer set before the purchase
  for:
  - evidence-1
  - what
- id: add
  source: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  file: '@divergencetech/ethier/contracts/crypto/SignerManager.sol'
  line: 24
  has: function addSigner(address signer) external onlyOwner {
  says: the owner can add a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: remove
  source: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  file: '@divergencetech/ethier/contracts/crypto/SignerManager.sol'
  line: 31
  has: function removeSigner(address signer) external onlyOwner {
  says: the owner can remove a signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setphase
  source: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  file: contracts/ArrakisPass.sol
  line: 164
  has: function setMintPhase(MintPhase _mintPhase) external onlyOwner {
  says: the owner sets the mint phase
  for:
  - evidence-2
  - what
- id: enum
  source: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  file: contracts/ArrakisPass.sol
  lines:
  - 28
  - 34
  has: PAUSED,
  says: mint phase 1 is PAUSED, 2 is ALLOWLIST_SALE
  for:
  - what
- id: phase
  call: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  fn: mintPhase()(uint8)
  is: 1
  says: the mint phase at the block is 1, PAUSED
  for:
  - what
- id: owner
  call: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  fn: owner()(address)
  is: '0x6ba15fc535edcae3142859b93e31a1416b79b695'
  says: the owner that can change signers and the phase
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x6ba15fc535edcae3142859b93e31a1416b79b695'
  is: empty
  says: the owner is an account with no code
  for:
  - evidence-2
- id: setlen
  storage: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  slot: '0x17'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the stored signer set (slot 23) holds one address
  for:
  - what
- id: signer
  storage: '0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43'
  slot: '0xc624b66cc0138b8fabc209247f72d758e1cf3343756d543badbf24212bed8c15'
  is: '0x000000000000000000000000ff9fdc9ce5229ddc3d770283fc399782f4b52e15'
  says: the one signer in the set is 0xff9f...2e15
  for:
  - what
- id: signercode
  code: '0xff9fdc9ce5229ddc3d770283fc399782f4b52e15'
  is: empty
  says: the signer is an account with no code at the block
  for:
  - what
- id: signernonce
  nonce: '0xff9fdc9ce5229ddc3d770283fc399782f4b52e15'
  is: 0
  says: the signer has never sent a transaction, so it is presumed live
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-dc1fe4ff, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Arrakis Pass allowlist mint stops if its signer moves to real code. ArrakisPass mints to allowlisted
    buyers when a stored signer key signs with ECDSA. The mint is paused, so that path is closed until the owner
    reopens it. If the only signer moves to real code, it stops counting until the owner swaps the key. An EIP-7702
    delegation keeps working. Swap the signer key with addSigner and removeSigner before its account moves to real
    code. INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose
    set to null (no check shows whose money it is).'
related: []
---

## What happens

ArrakisPass mints to allowlisted buyers when a stored signer key signs with ECDSA. The mint is paused, so that path is closed until the owner reopens it. If the only signer moves to real code, it stops counting until the owner swaps the key. An EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0xdc1fe4ff1a6f9f850dd3939781cd4bffb2bc3a43#code) checks the mint signature with ECDSA against a stored signer set.
- The [owner](https://etherscan.io/address/0x6ba15fc535edcae3142859b93e31a1416b79b695) can add or remove signers and set the mint phase.

## Reviewer notes

### Mechanism

mintAllowlist (ArrakisPass.sol 108-120) runs in the ALLOWLIST_SALE phase only and calls signers.requireValidSignature, which returns signers.contains(ECDSA.recover(message, signature)) (SignatureChecker.sol 78). The set sits in storage slot 23 and holds one address at the block, 0xff9f...2e15, an account with no code that has never sent a transaction. addSigner and removeSigner (SignerManager.sol 24, 31) are onlyOwner; the owner is an account with no code. setMintPhase is onlyOwner. The mint phase is PAUSED (1). Who holds the signer key is not shown on chain.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: SignatureChecker.validSignature recovers and checks membership only (line 78).
- Ruled out: a direct path: mintPublic needs the PUBLIC_SALE phase and does not use the allowlist, so it is an alternative only after the owner changes the phase (ArrakisPass.sol 125-130).
- Ruled out: a path closed for good: setMintPhase is onlyOwner and the owner is an account with no code whose key can still call it (a key that cannot be shown dead is presumed live), so the phase can change.
- Ruled out: a rated issue: no recovery here fails under the change with nobody migrating; the only ecrecover use is the one in the signed mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
