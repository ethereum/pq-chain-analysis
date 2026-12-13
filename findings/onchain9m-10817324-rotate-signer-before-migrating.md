---
id: onchain9m-10817324-rotate-signer-before-migrating
format: 2
title: Onchain9m claim signer must be replaced before it moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a future claim signer moves to real code; the owner can replace that signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10817324d6236ea91ef68ae919fc80ef36f44549'
  name: Onchain9m
  code: verified
  code_url: https://etherscan.io/address/0x10817324d6236ea91ef68ae919fc80ef36f44549#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8b3f6f5c62ff1d8b66dc04ba3cc309e260bc4693'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 4604
impact: liveness
action: Replace the claim signer with setClaimSigner before its account takes real code, if a signer is ever set.
evidence_level: source
checks:
- id: recover
  source: '0x10817324d6236ea91ef68ae919fc80ef36f44549'
  file: src/Onchain9m.sol
  lines:
  - 967
  - 968
  has: recovered != claimSigner
  says: the signature is recovered with ECDSA and must equal the stored claimSigner
  for:
  - evidence-1
  - justification
  - what
- id: claim-gate
  source: '0x10817324d6236ea91ef68ae919fc80ef36f44549'
  file: src/Onchain9m.sol
  line: 849
  has: if (claimSigner == address(0)) revert BadClaimSigner();
  says: self-mint claims revert while no signer is set
  for:
  - what
- id: sponsored-gate
  source: '0x10817324d6236ea91ef68ae919fc80ef36f44549'
  file: src/Onchain9m.sol
  line: 659
  has: if (claimSigner != address(0)) {
  says: sponsored mints check the signer's authorization only when a signer is set
  for:
  - what
- id: setter
  source: '0x10817324d6236ea91ef68ae919fc80ef36f44549'
  file: src/Onchain9m.sol
  lines:
  - 1067
  - 1070
  has: function setClaimSigner(address newSigner) external onlyOwner {
  says: the owner sets or replaces the claim signer unless the claim path is finalized
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-unset
  call: '0x10817324d6236ea91ef68ae919fc80ef36f44549'
  fn: claimSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no claim signer is set at the block
  for:
  - evidence-2
  - what
- id: not-final
  call: '0x10817324d6236ea91ef68ae919fc80ef36f44549'
  fn: claimMintingFinalized()(bool)
  is: false
  says: the claim path is not finalized, so setClaimSigner still works
  for:
  - action
  - what
- id: owner
  call: '0x10817324d6236ea91ef68ae919fc80ef36f44549'
  fn: owner()(address)
  is: '0x8b3f6f5c62ff1d8b66dc04ba3cc309e260bc4693'
  says: the owner that can call setClaimSigner
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0x8b3f6f5c62ff1d8b66dc04ba3cc309e260bc4693'
  min: 322
  says: the owner is an account that has sent 322 transactions
  for:
  - action
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10817324, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-56, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: 0x10817324 is OnChain9M (verified): self-mint claims, and sponsored mints once a signer is set,
    need an ECDSA signature recovering to the stored claimSigner, with no ERC-1271 path. At the block no signer
    is set and claim minting is not finalized, so the path is dormant but restartable: the owner, a live EOA, can
    call setClaimSigner. PQ-17, INFORMATIONAL (re-rated from LOW). Refuter agrees; no corrections.'
- who: "reader-56"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: Node checks settle every claim: ECDSA recovery must equal the stored claimSigner (967-968), no signer is set, and onlyOwner setClaimSigner is live (not finalized) to rotate first."
  claims: "315d6be3f70c34fae0b87bf2cfd8a225cf543fbc2f65b44badae6dc8950ce11e"
related: []
---

## What happens

This NFT checks an ECDSA signature from one stored claim signer for self-mint claims, and for sponsored mints once a signer is set. No signer is set today, so the path is dormant; the owner can set one. A signer whose account takes real code would stop those mints.

## Evidence

- The [verified source](https://etherscan.io/address/0x10817324d6236ea91ef68ae919fc80ef36f44549#code) recovers the signer with ECDSA and requires it to equal the stored claim signer.
- The [owner](https://etherscan.io/address/0x8b3f6f5c62ff1d8b66dc04ba3cc309e260bc4693) can set or replace the claim signer with setClaimSigner; no signer is set at this block.

## Reviewer notes

### Mechanism

_requireSigner (lines 960-971) recovers the EIP-712 digest with OpenZeppelin ECDSA.tryRecover and reverts unless the result equals claimSigner. It is reached from claimStreak and claimStreakBatch (via _verifyClaim/_verifyBatch, which revert while claimSigner is zero or self-mint is off) and from the minter's mintStreak/batchMintStreak through _mintSponsored, which checks a SponsoredAuth only when claimSigner is nonzero (line 659). At block 26,438,999 claimSigner is zero, selfMintEnabled is false and claimMintingFinalized is false, so no recovery runs today and the minter's sponsored mints run without signatures. setClaimSigner (onlyOwner, line 1067) can set a signer while the claim path is not finalized; the owner is an EOA with nonce 322. Once a signer is set and its account takes real code, claims and sponsored mints revert BadClaimSignature until the owner replaces or clears it. ownerMint is not signed.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _requireSigner calls only ECDSA.tryRecover (lines 967-968).
- Ruled out: a path closed for good: claimMintingFinalized is false and the owner, an EOA with 322 transactions, can call setClaimSigner.
- Ruled out: a break with nobody migrating: no recovery runs at this block (signer unset), and the dossier lists no replays or recoveries for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
