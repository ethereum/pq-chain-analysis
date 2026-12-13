---
id: digidaigakudragonessence-5434e17e-rotate-signer-before-migrating
format: 2
title: Dragon Essence signed mints stop if the approval key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the approval key's account takes real code; the owner can set a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  name: DigiDaigakuDragonEssence
  project: limit-break
  code: verified
  code_url: https://etherscan.io/address/0x5434e17e9f4aa9521f85e57932b884d45037f071#code
  copies: 1
  upgradeable: 'no'
  admin: '0x5a8cf09274938a0967d95908d9bfa0ba49b3586d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 81
impact: liveness
action: Replace the approval signer with setSigner before moving that key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  file: lib/limit-break-contracts/contracts/utils/tokens/SignedApprovalMint.sol
  line: 98
  has: if (_approvalSigner != ECDSA.recover(hash, signature)) {
  says: the approval is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: wallet
  source: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  file: lib/limit-break-contracts/contracts/utils/tokens/SignedApprovalMint.sol
  lines:
  - 88
  - 95
  has: keccak256("Approved(address wallet,uint256 quantity)"),
  says: the signed approval names the caller's wallet and a quantity
  for:
  - what
  - whose
- id: mintto
  source: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  file: lib/limit-break-contracts/contracts/utils/tokens/SignedApprovalMint.sol
  line: 112
  has: _safeMintToken(_msgSender(), tokenIdToMint + i);
  says: the tokens are minted to the user who calls
  for:
  - what
  - whose
- id: signer
  call: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  fn: approvalSigner()(address)
  is: '0x6217154c927f943ac0b744d73c41ef667f367224'
  says: one signer key is set at the block
  for:
  - evidence-1
  - what
- id: signercode
  code: '0x6217154c927f943ac0b744d73c41ef667f367224'
  is: empty
  says: the signer key has no code at the block
  for:
  - justification
- id: minted
  call: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  fn: mintedAmount()(uint256)
  is: '45'
  says: 45 tokens have been minted by signed approval
  for:
  - what
- id: cap
  call: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  fn: maxQuantityMintable()(uint256)
  is: '7900'
  says: signed approvals can mint up to 7,900 tokens
  for:
  - what
- id: capcheck
  source: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  file: lib/limit-break-contracts/contracts/utils/tokens/SignedApprovalMint.sol
  line: 82
  has: if (newTotal > _maxQuantityMintable) {
  says: a signed mint reverts past the cap
  for:
  - what
- id: active
  source: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  file: lib/limit-break-contracts/contracts/utils/tokens/SignedApprovalMint.sol
  line: 79
  has: _requireSignedClaimsActive();
  says: a signed mint reverts once approvals are decommissioned
  for:
  - what
- id: decom
  call: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  fn: signedClaimsDecommissioned()(bool)
  is: 'false'
  says: signed approvals are not decommissioned at the block
  for:
  - action
  - what
- id: setsigner
  source: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  file: lib/limit-break-contracts/contracts/utils/tokens/SignedApprovalMint.sol
  lines:
  - 156
  - 163
  has: _approvalSigner = newSigner;
  says: setSigner, owner only, replaces the signer while approvals are not decommissioned
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  fn: owner()(address)
  is: '0x5a8cf09274938a0967d95908d9bfa0ba49b3586d'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe
  call: '0x5a8cf09274938a0967d95908d9bfa0ba49b3586d'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a Safe that needs 2 signatures
  for:
  - evidence-2
  - justification
  - what
- id: claimsclosed
  call: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  fn: isClaimPeriodOpen()(bool)
  is: 'false'
  says: holder claims are closed at the block
  for:
  - what
- id: claimsend
  call: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  fn: getClaimPeriodClosingTimestamp()(uint256)
  is: '1679641140'
  says: holder claims closed at 2023-03-24 06:59 UTC
  for:
  - what
- id: openclaims
  source: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  file: lib/limit-break-contracts/contracts/utils/tokens/ClaimPeriodBase.sol
  line: 37
  has: function openClaims(uint256 claimPeriodClosingTimestamp_) external onlyOwner {
  says: the owner can open a new claim period
  for:
  - what
- id: team
  source: '0x5434e17e9f4aa9521f85e57932b884d45037f071'
  file: src/DigiDaigakuDragonEssence.sol
  line: 10
  has: '@author Limit Break, Inc.'
  says: the verified source names Limit Break as its author
  for:
  - project
- id: safe-threshold
  call: '0x5a8cf09274938a0967d95908d9bfa0ba49b3586d'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner Safe needs 2 signatures
  for:
  - evidence-2
- id: safe-owners
  call: '0x5a8cf09274938a0967d95908d9bfa0ba49b3586d'
  fn: getOwners()(address[])
  says: the owner Safe has 3 owners
  is:
  - '0x0ead5ba549a6ca66150a2d1484d90c3f15f992fd'
  - '0xe5b265fd6a08c98580c07f2537051775c943061f'
  - '0xc58be29e4dd270967d5edca91c451e8aff7a8656'
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5434e17e, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-68, the reader who settled the row (also its author)
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Digidaigaku Dragon Essence: signed mints need an ECDSA approval from stored key 0x6217…7224, with
    no ERC-1271 path; the owner, a 2-of-3 Safe 1.3.0, can replace it with setSigner. Confirmed INFORMATIONAL PQ-17,
    live: 45 of 7,900 tokens minted and approvals on. whose users: mints go to the caller. The refuter agreed. After
    the verifier''s notes, added getThreshold and getOwners checks for the Safe and said tokens, not mints.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimSignedMint requires ECDSA.recover == stored _approvalSigner (SignedApprovalMint.sol:98), setSigner (156-163) owner-only; live: signer set, not decommissioned, 45/7900"
  claims: "50a2d05a5c7546caa9f1d1424b75afb5305117e9c9e6a749e91282a1a4efbd29"
related: []
---

## What happens

This NFT mints to a wallet holding an ECDSA approval from one stored key. The path is open: 45 of 7,900 tokens minted by approval, not switched off. If that key's account takes real code, signed mints stop until the owner sets a new key. Holder claims closed in 2023; the owner can reopen them.

## Evidence

- [claimSignedMint](https://etherscan.io/address/0x5434e17e9f4aa9521f85e57932b884d45037f071#code) recovers the approval with ECDSA and requires the stored signer.
- The [owner](https://etherscan.io/address/0x5a8cf09274938a0967d95908d9bfa0ba49b3586d), a 2-of-3 Safe, can replace the signer with setSigner.

## Reviewer notes

### Mechanism

claimSignedMint (SignedApprovalMint.sol 70-115) reverts if the caller already minted, if the signer is zero, if approvals are decommissioned, or if the total would pass maxQuantityMintable; it then hashes Approved(wallet=msg.sender, quantity) under EIP-712, requires ECDSA.recover (OpenZeppelin, ecrecover, no ERC-1271) to equal the stored _approvalSigner, and mints to the caller. setSigner (156-163, onlyOwner) replaces the key unless approvals are decommissioned; decommissionSignedApprovals (122) is owner-only and permanent. initializeSigner (135) only works while the signer is zero, so the owner could also set the signer to zero and then set a new key and a new cap. The owner is a Safe 1.3.0 with threshold 2 of 3 owners. The signer 0x6217…7224 has no code and nonce 0 at the block; it is the only address the dossier saw recovered (45 recoveries, last at block 16,914,573), matching mintedAmount 45.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: ECDSA.recover only calls ecrecover (ECDSA.sol line 171) and claimSignedMint asks nothing else.
- Ruled out: a closed path: signer set, not decommissioned, 7,855 of the cap left; the guards are open at the block.
- Ruled out: an owner mint without signature: the source has none; holder claims (claimBatch) need the claim period, closed since 2023-03-24, which only the owner reopens with openClaims.
- Ruled out: a rated issue: no fixed gas (OpenZeppelin recover forwards all gas) and approvals are checked in the same call that uses them; nothing fails unless the key's account takes real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
