---
id: digidaigakumaskedvillains-812f5cf0-rotate-signer-before-migrating
format: 2
title: Masked Villains signed mints stop if the approval signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the approval signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x812f5cf0d10539ef9534929940f3aeede3d3d967'
  name: DigiDaigakuMaskedVillains
  code: verified
  code_url: https://etherscan.io/address/0x812f5cf0d10539ef9534929940f3aeede3d3d967#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a8cf09274938a0967d95908d9bfa0ba49b3586d'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 147
impact: liveness
action: Replace the approval signer with setSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x812f5cf0d10539ef9534929940f3aeede3d3d967'
  file: limit-break-contracts/contracts/utils/tokens/SignedApprovalMint.sol
  line: 95
  has: if (_approvalSigner != ECDSA.recover(hash, signature)) {
  says: the claim reverts unless the ECDSA-recovered address equals the stored approval signer
  for:
  - evidence-1
  - justification
  - what
- id: mintto
  source: '0x812f5cf0d10539ef9534929940f3aeede3d3d967'
  file: limit-break-contracts/contracts/utils/tokens/SignedApprovalMint.sol
  lines:
  - 88
  - 106
  has: _safeMintToken(_msgSender(), tokenIdToMint + i);
  says: the signed approval names the caller's wallet and quantity, and the tokens are minted to the caller
  for:
  - evidence-1
  - what
- id: setsigner
  source: '0x812f5cf0d10539ef9534929940f3aeede3d3d967'
  file: limit-break-contracts/contracts/utils/tokens/SignedApprovalMint.sol
  lines:
  - 150
  - 156
  has: function setSigner(address newSigner) public onlyOwner {
  says: the owner can replace the approval signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0x812f5cf0d10539ef9534929940f3aeede3d3d967'
  fn: approvalSigner()(address)
  is: '0xf180bbe5cacf66b501eb6b53ac4c10db3c0a9686'
  says: one stored approval signer is set
  for:
  - what
- id: signercode
  code: '0xf180bbe5cacf66b501eb6b53ac4c10db3c0a9686'
  is: empty
  says: the approval signer has no code at the block, so it can sign today
  for:
  - notes
- id: owner
  call: '0x812f5cf0d10539ef9534929940f3aeede3d3d967'
  fn: owner()(address)
  is: '0x5a8cf09274938a0967d95908d9bfa0ba49b3586d'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: threshold
  call: '0x5a8cf09274938a0967d95908d9bfa0ba49b3586d'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 owner signatures
  for:
  - evidence-2
- id: decom
  call: '0x812f5cf0d10539ef9534929940f3aeede3d3d967'
  fn: signedClaimsDecommissioned()(bool)
  is: 'false'
  says: signed claims have not been decommissioned
  for:
  - what
- id: max
  call: '0x812f5cf0d10539ef9534929940f3aeede3d3d967'
  fn: maxQuantityMintable()(uint256)
  is: '150'
  says: the cap on signed mints is 150
  for:
  - what
- id: minted
  call: '0x812f5cf0d10539ef9534929940f3aeede3d3d967'
  fn: mintedAmount()(uint256)
  is: '68'
  says: 68 signed mints have been used
  for:
  - what
- id: claimtx
  tx: '0x00c94a113524f86a40d7b1c86799a662865720dd14db1e214fe0b85955bbcee3'
  to: '0x812f5cf0d10539ef9534929940f3aeede3d3d967'
  ok: true
  says: a real signed claim succeeded at this address
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-812f5cf0, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-65, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: DigiDaigaku Masked Villains: signed mints need the stored approval signer''s ECDSA signature; the
    owner Safe (2 of 3) can replace it with setSigner, so INFORMATIONAL PQ-17 (the study''s LOW was lowered: it
    breaks only if the key holder migrates). Refuter agreed; check accepted.'
- who: "reader-65"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimSignedMint requires the ECDSA-recovered address to equal the stored signer (SignedApprovalMint.sol); owner Safe (threshold 2) replaces it with setSigner (150-156); claims open, 68 of 150 used"
  claims: "67fcc76e762fb2f7d25ffef5422af0bb075281f2e85b315901432bbcd8464a54"
related: []
---

## What happens

DigiDaigaku Masked Villains mints tokens to a wallet that shows an ECDSA approval signed by one stored signer key. Signed claims are still open: 68 of 150 are used. If the signer's account takes real code, every claim is refused; an EIP-7702 delegation keeps working.

## Evidence

- [claimSignedMint](https://etherscan.io/address/0x812f5cf0d10539ef9534929940f3aeede3d3d967#code) mints only when the recovered address equals the stored approval signer.
- [setSigner](https://etherscan.io/address/0x812f5cf0d10539ef9534929940f3aeede3d3d967#code) lets the owner, a Safe that needs two signatures, replace that signer.

## Reviewer notes

### Mechanism

claimSignedMint (SignedApprovalMint.sol, lines 67-109) requires the caller not to have claimed, a non-zero signer, signed claims not decommissioned, and the aggregate cap (maxQuantityMintable 150, mintedAmount 68 at the block). It hashes Approved(wallet=msg.sender, quantity) under EIP-712 and reverts unless ECDSA.recover returns the stored _approvalSigner (line 95), then mints to msg.sender. setSigner (lines 150-157) is onlyOwner and replaces the signer unless claims are decommissioned. The owner is a Safe 1.3.0 proxy with threshold 2 of 3 owners. The stored signer 0xf180bbe5... has no code and nonce 0 at the block; a real claim (tx 0x00c94a11...) succeeded with it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claimSignedMint uses only ECDSA.recover (line 95).
- Ruled out: path closed: signedClaimsDecommissioned() is false and 82 of the 150 signed mints remain, so the path is open (though the last recoveries the dossier lists are from 2023).
- Ruled out: a direct path for the same act: the other mints (whitelistMint by Merkle proof, claimBatch for root-collection holders) serve other users and need no signature; no owner mint exists.
- Ruled out: the key is unset or already real code: approvalSigner() is 0xf180bbe5cacf66b501eb6b53ac4c10db3c0a9686, which has no code at the block.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA through the precompile with all gas; no replay in the dossier fails.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
