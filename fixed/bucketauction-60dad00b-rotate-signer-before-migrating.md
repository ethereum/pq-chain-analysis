---
id: bucketauction-60dad00b-rotate-signer-before-migrating
format: 2
title: Public-mint cosigner must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Public mints need the cosigner's signature; the live owner can replace the cosigner before it takes
  real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  name: BucketAuction
  code: verified
  code_url: https://etherscan.io/address/0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053#code
  copies: 1
  upgradeable: 'no'
  admin: '0xef59f379b48f2e92abd94adcbf714d170967925d'
value:
  usd: 4
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the cosigner with setCosigner, or give its new code ERC-1271, before it takes real code, if public
  minting reopens.
evidence_level: source
checks:
- id: cosign-required
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: contracts/ERC721M.sol
  lines:
  - 422
  - 424
  has: assertValidCosign(msg.sender, qty, timestamp, signature);
  says: while a cosigner is set, every mint checks the cosign signature
  for:
  - justification
  - what
- id: cosign-call
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: contracts/ERC721M.sol
  lines:
  - 586
  - 592
  has: SignatureChecker.isValidSignatureNow(
  says: assertValidCosign checks the signature with SignatureChecker against the stored _cosigner
  for:
  - evidence-1
  - justification
  - what
- id: checker-version
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: v4.9.0
  says: the SignatureChecker is OpenZeppelin v4.9.0
  for:
  - evidence-1
- id: checker-ecdsa-or-1271
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 25
  - 28
  has: (error == ECDSA.RecoverError.NoError && recovered == signer) ||
  says: ECDSA is tried first; ERC-1271 is asked only when it does not return the signer
  for:
  - action
  - evidence-1
  - what
- id: checker-1271-full
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 43
  - 45
  has: abi.encodeWithSelector(IERC1271.isValidSignature.selector, hash, signature)
  says: the ERC-1271 fallback calls the signer's isValidSignature
  for:
  - what
- id: cosigner-stored
  call: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  fn: getCosigner()(address)
  is: '0x194Ea7ce80b510d6B872B1D221C6230eBF83bFF9'
  says: a cosigner is set at the block
  for:
  - what
- id: setter
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: contracts/ERC721M.sol
  lines:
  - 124
  - 126
  has: function setCosigner(address cosigner) external onlyOwner {
  says: the owner can replace the cosigner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  fn: owner()(address)
  is: '0xef59F379B48f2E92aBD94ADcBf714D170967925D'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: owner-live
  nonce: '0xef59f379b48f2e92abd94adcbf714d170967925d'
  is: 270
  says: the owner has sent 270 transactions
  for:
  - action
  - justification
  - what
- id: mintable
  call: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  fn: getMintable()(bool)
  is: 'false'
  says: minting is off at the block
  for:
  - what
- id: canmint
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: contracts/ERC721M.sol
  lines:
  - 86
  - 89
  has: if (!_mintable) revert NotMintable();
  says: mints revert while minting is off
  for:
  - what
- id: set-mintable
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: contracts/ERC721M.sol
  lines:
  - 234
  - 237
  has: function setMintable(bool mintable) external onlyOwner {
  says: the owner can turn minting on
  for:
  - what
- id: bid
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: contracts/BucketAuction.sol
  lines:
  - 164
  - 177
  has: function bid() external payable isAuctionActive nonReentrant {
  says: the ETH held comes from bidders' contributions
  for:
  - notes
- id: users
  call: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  fn: getTotalUsers()(uint256)
  is: '1'
  says: one bidder has contributed
  for:
  - whose
- id: public-entry
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: contracts/ERC721M.sol
  lines:
  - 376
  - 383
  has: _mintInternal(qty, msg.sender, proof, timestamp, signature);
  says: the public mint goes through _mintInternal, which checks the cosign
  for:
  - justification
  - what
- id: stage0
  call: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  data: '0xa3759f600000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000000000000000000000000000002386f26fc10000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006490ec010000000000000000000000000000000000000000000000000000000064b8790100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'getStageInfo(0): the stage ran from 1687219201 to 1689811201 (2023-06-20 to 2023-07-20)'
  for:
  - what
- id: stages
  call: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  fn: getNumberStages()(uint256)
  is: '1'
  says: there is one mint stage
  for:
  - what
- id: stage-check
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: contracts/ERC721M.sol
  lines:
  - 604
  - 612
  has: revert InvalidStage();
  says: a mint outside every stage window reverts
  for:
  - what
- id: set-stages
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: contracts/ERC721M.sol
  line: 182
  has: function setStages(MintStageInfo[] calldata newStages) external onlyOwner {
  says: the owner can set new stages
  for:
  - what
- id: withdraw
  source: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  file: contracts/ERC721M.sol
  lines:
  - 487
  - 492
  has: function withdraw() external onlyOwner {
  says: the owner can withdraw the contract's whole ETH balance
  for:
  - whose
- id: owner-bid
  call: '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  data: '0xffc9896b000000000000000000000000ef59f379b48f2e92abd94adcbf714d170967925d'
  is: '0x00000000000000000000000000000000000000000000000000071afd498d000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  says: 'getUserData(owner): the owner contributed 0.002 ETH (2e15 wei)'
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053'
  is: '2000000000000000'
  says: the contract holds 0.002 ETH, the owner's bid
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-60dad00b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: the $4 (0.002 ETH) is the owner''s own bid, the only bid, and the owner can withdraw()
    it; the card should say operator, not users (the card was edited after this answer)'
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BucketAuction: public mints need the stored cosigner''s signature via OpenZeppelin 4.9 SignatureChecker
    (ECDSA first, ERC-1271 only on mismatch); the live owner can replace it with setCosigner. PQ-17, INFORMATIONAL
    (re-rated from LOW), confirmed. The not-affected draft was overturned per LESSONS.md 2026-12-09; narrowed to
    public mints (second refuter); whose set to operator (third refuter: the only bid is the owner''s, withdraw
    is onlyOwner).'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint/crossmint call assertValidCosign (ERC721M.sol 422-424, 586-592) via OZ SignatureChecker v4.9.0, ECDSA first then ERC-1271; owner-only setCosigner (124-126); owner live"
  claims: "15a24dd6dfbf1c38a0b7d105a1e9120b5f4e52704ee630a8abece742f931517a"
related: []
---

## What happens

Public mints need a signature of the stored cosigner, checked with ECDSA first. If the cosigner's account takes real code that does not answer ERC-1271, public mints are refused; an EIP-7702 delegation keeps working. Minting is off and the only stage ended in July 2023; the owner can reopen it.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053#code) checks the cosigner's signature with ECDSA, and asks ERC-1271 only when that fails.
- [setCosigner](https://etherscan.io/address/0x60dad00b6e7d8b0849ff7e2a9589e1e07bcb1053#code) lets the owner replace the cosigner.

## Reviewer notes

### Mechanism

The public entry points mint and crossmint (ERC721M.sol 376-407) call _mintInternal (412-427), which, while _cosigner is set, calls assertValidCosign (586-592). That uses OpenZeppelin SignatureChecker v4.9.0: isValidSignatureNow (25-28) accepts if ECDSA tryRecover returns the cosigner, else calls the cosigner's isValidSignature with the full signature (43-45). Under EIP-8151 a cosigner with real code recovers nothing, so only an ERC-1271 answer from its new code keeps public mints working. setCosigner (124-126) is onlyOwner; the owner is a live account. canMint (86-89) requires _mintable, false at the block; setMintable (234-237) is onlyOwner. The one stage ended at 1689811201 (2023-07-20) and getActiveStageFromTimestamp (598-613) reverts outside a stage; setStages (182) and updateStage (325-335) are onlyOwner. Auction mints need no signature: claimTokensAndRefund (BucketAuction.sol 331-356, gated by claimable) and the owner's sendTokens* and ownerMint mint through _internalMint (213-219) or _safeMint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not-affected through the ERC-1271 fallback: SignatureChecker v4.9.0 tries ECDSA first and asks ERC-1271 only on a mismatch, so a cosigner whose new code does not answer ERC-1271 is refused.
- Ruled out: a rated issue: no gas amount is fixed for the recovery and no replay exists for this code; nothing breaks unless the cosigner migrates.
- Ruled out: a cosigner already with code: the cosigner has no code at the block.
- Ruled out: auction claims and owner mints: claimTokensAndRefund, sendTokens* and ownerMint mint with no cosign (BucketAuction.sol 213-219, 331-356; ERC721M.sol 476-482), so only public mints are affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
