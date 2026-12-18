---
id: bucketauction-c9aa4ebd-rotate-signer-before-migrating
format: 2
title: Public mint cosigner key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Public mints stop only if the cosigner's account takes real code without ERC-1271; the owner can
  replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  name: BucketAuction
  code: verified
  code_url: https://etherscan.io/address/0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb4f51b3402e7083278a2a68c3645c1841b94051a'
value:
  usd: 4
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the cosigner with setCosigner, or make its new code answer ERC-1271, before the cosigner's account
  takes real code.
evidence_level: source
checks:
- id: oz-version
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v4.9.0
  says: the SignatureChecker is OpenZeppelin 4.9.0
  for:
  - evidence-1
- id: ecdsa-first
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 24
  - 25
  has: ECDSA.tryRecover(hash, signature);
  says: isValidSignatureNow tries ECDSA recovery first, with no check of the signer's code
  for:
  - evidence-1
  - justification
  - what
- id: checker
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 26
  - 28
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: ERC-1271 is asked only when ECDSA recovery fails or returns another address
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecdsa-zero
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns nothing is treated as a failed signature
  for:
  - what
- id: cosign-path
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: contracts/ERC721M.sol
  lines:
  - 425
  - 426
  has: assertValidCosign(msg.sender, qty, timestamp, signature);
  says: every mint checks the cosigner's signature when a cosigner is set
  for:
  - evidence-1
  - justification
  - what
- id: cosign
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: contracts/ERC721M.sol
  lines:
  - 589
  - 595
  has: SignatureChecker.isValidSignatureNow(
  says: assertValidCosign checks the stored cosigner's signature with SignatureChecker
  for:
  - evidence-1
  - what
- id: cosigner
  call: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  fn: getCosigner()(address)
  args: []
  is: '0x194Ea7ce80b510d6B872B1D221C6230eBF83bFF9'
  says: a cosigner is set
  for:
  - what
- id: cosigner-eoa
  code: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  is: empty
  says: the cosigner is an account with no code today
  for:
  - notes
- id: mintable
  call: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  fn: getMintable()(bool)
  args: []
  is: true
  says: minting is switched on at the block
  for:
  - what
- id: setter
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: contracts/ERC721M.sol
  lines:
  - 127
  - 130
  has: function setCosigner(address cosigner) external onlyOwner
  says: the owner can replace the cosigner
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  fn: owner()(address)
  args: []
  is: '0xb4F51B3402E7083278a2a68c3645C1841B94051a'
  says: the owner is set
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xb4f51b3402e7083278a2a68c3645c1841b94051a'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: owner-nonce
  nonce: '0xb4f51b3402e7083278a2a68c3645c1841b94051a'
  is: 152
  says: the owner account has sent 152 transactions
  for:
  - action
  - justification
- id: public-mint
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: contracts/ERC721M.sol
  lines:
  - 379
  - 386
  has: _mintInternal(qty, msg.sender, proof, timestamp, signature);
  says: the public mint goes through _mintInternal
  for:
  - what
- id: crossmint
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: contracts/ERC721M.sol
  lines:
  - 397
  - 410
  has: _mintInternal(qty, to, proof, timestamp, signature);
  says: crossmint goes through _mintInternal
  for:
  - what
- id: owner-mint
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: contracts/ERC721M.sol
  lines:
  - 479
  - 485
  has: _safeMint(to, qty);
  says: ownerMint mints without a cosign
  for:
  - what
- id: claim-path
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: contracts/BucketAuction.sol
  lines:
  - 331
  - 356
  has: _internalMint(to, n);
  says: auction claims and owner sends mint through _internalMint without a cosign
  for:
  - what
- id: send-tokens
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: contracts/BucketAuction.sol
  lines:
  - 213
  - 238
  has: _safeMint(to, numberOfTokens);
  says: _internalMint, used by sendTokens, mints without a cosign
  for:
  - what
- id: stage-open-now
  call: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  fn: getActiveStageFromTimestamp(uint64)(uint256)
  args:
  - 1798217999
  is: 1
  says: stage 1 is still open one second before 2026-12-25 17:00 UTC
  for:
  - what
- id: stage-ends
  call: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  fn: getActiveStageFromTimestamp(uint64)(uint256)
  args:
  - 1798218000
  reverts: true
  says: no stage is open from 2026-12-25 17:00 UTC on
  for:
  - what
- id: supply
  call: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  fn: totalSupply()(uint256)
  args: []
  is: 2
  says: 2 tokens exist
  for:
  - what
- id: max-supply
  call: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  fn: getMaxMintableSupply()(uint256)
  args: []
  is: 3000
  says: the cap is 3,000 tokens
  for:
  - what
- id: set-stages
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: contracts/ERC721M.sol
  line: 185
  has: function setStages(MintStageInfo[] calldata newStages) external onlyOwner
  says: the owner can replace the mint stages
  for:
  - what
- id: update-stage
  source: '0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c'
  file: contracts/ERC721M.sol
  lines:
  - 330
  - 338
  has: ) external onlyOwner {
  says: the owner can move a stage's window with updateStage
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c9aa4ebd, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-50, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BucketAuction: public mints and crossmints need the stored cosigner''s signature via OpenZeppelin
    4.9 SignatureChecker (ECDSA first, ERC-1271 only on mismatch), so a cosigner whose new code does not answer
    ERC-1271 loses it; the live owner can replace it with setCosigner. PQ-17, INFORMATIONAL (re-rated from LOW),
    confirmed. The author''s not-affected draft was overturned per LESSONS.md 2026-12-09; then narrowed to public
    mints and the stage end (2026-12-25) added; third refuter agrees.'
- who: "reader-50"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: assertValidCosign uses OZ 4.9.0 SignatureChecker (ECDSA first, lines 24-28) on the stored cosigner in _mintInternal (ERC721M.sol 425-426); owner can replace it via setCosigner (127-130)"
  claims: "8dae82301aedf8e07f2d8f16451763f5bad207cbe0eed0850927d78066928729"
related: []
---

## What happens

Public mints need a stored cosigner's signature, checked by ECDSA first; owner and auction mints do not. The only open stage ends 2026-12-25; 2 of 3,000 tokens exist. The owner can set new stages. A cosigner with real code but no ERC-1271 stops public mints; an EIP-7702 delegation keeps working.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c#code) checks the cosigner's signature on public mints with OpenZeppelin 4.9 SignatureChecker, which tries ECDSA before ERC-1271.
- [setCosigner](https://etherscan.io/address/0xc9aa4ebd654616d92180d8d3eab1c1917fd62f5c#code) lets the owner replace the cosigner key.

## Reviewer notes

### Mechanism

mint (ERC721M.sol 379-386) and crossmint (397-410) call _mintInternal, which, while a cosigner is set (0x194ea7ce..., no code, nonce 0), calls assertValidCosign (425-426, 583-596). It uses OpenZeppelin 4.9.0 SignatureChecker.isValidSignatureNow (24-29): ECDSA.tryRecover first, with no code check, and ERC-1271 with the full signature (43-48) only when recovery fails or mismatches. Under EIP-8151 recovery returns zero for a cosigner with real code (ECDSA.sol 139-141), so only ERC-1271 is left. ownerMint (479-485) and the auction's sendTokens and claimTokensAndRefund (BucketAuction.sol 213-238, 331-356) mint through _safeMint without a cosign. At the block minting is on; stage 1 is the only open stage and ends at 1798218000 (2026-12-25 17:00 UTC: getActiveStageFromTimestamp returns 1 one second before and reverts at it); totalSupply is 2 of a 3,000 cap; the study counts no call in the 90 days to the block. The owner (no code, 152 transactions) can open new windows with setStages (185) or updateStage (330-338) and replace the cosigner with setCosigner (127-130).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: not affected through the ERC-1271 fallback: SignatureChecker is OpenZeppelin 4.9.0 and tries ECDSA first (lines 24-28), so a cosigner whose new code lacks ERC-1271 is refused under EIP-8151.
- Ruled out: other recoveries: BucketAuction's own functions (bid, claimTokensAndRefund, the owner's send and refund functions) recover no signature.
- Ruled out: a proxy or copies running this code: the study lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
