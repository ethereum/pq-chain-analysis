---
id: bucketauctionoperatorfilterer-89a813dc-rotate-signer-before-migrating
format: 2
title: NFT mints stop if the cosigner key moves to real code before rotating
status: confirmed
severity: INFORMATIONAL
justification: Mints break only if the cosigner moves to real code; the owner can replace the cosigner or turn cosigning
  off.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  name: BucketAuctionOperatorFilterer
  code: verified
  code_url: https://etherscan.io/address/0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb4f51b3402e7083278a2a68c3645c1841b94051a'
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the cosigner with setCosigner before its account moves to real code, unless that code answers ERC-1271.
evidence_level: source
checks:
- id: gate
  source: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  file: contracts/ERC721M.sol
  lines:
  - 425
  - 426
  has: assertValidCosign(msg.sender, qty, timestamp, signature);
  says: a mint checks the cosign whenever a cosigner is set
  for:
  - justification
  - what
- id: cosign
  source: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  file: contracts/ERC721M.sol
  lines:
  - 589
  - 595
  has: SignatureChecker.isValidSignatureNow(
  says: the cosign is checked against the stored cosigner with SignatureChecker
  for:
  - evidence-1
  - what
- id: checker
  source: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 25
  - 28
  has: isValidERC1271SignatureNow(signer, hash, signature)
  says: ECDSA is tried first; ERC-1271 is asked only when the recovered address does not match
  for:
  - action
  - evidence-1
  - what
- id: version
  source: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v4.9.0
  says: the library is OpenZeppelin 4.9
  for:
  - evidence-1
- id: setter
  source: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  file: contracts/ERC721M.sol
  lines:
  - 127
  - 128
  has: function setCosigner(address cosigner) external onlyOwner {
  says: the owner can replace the cosigner, or set it to zero
  for:
  - action
  - evidence-1
  - justification
- id: cosigner
  call: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  fn: getCosigner()(address)
  is: '0x194Ea7ce80b510d6B872B1D221C6230eBF83bFF9'
  says: a cosigner is set at the block
  for:
  - what
- id: cosigner-eoa
  code: '0x194ea7ce80b510d6b872b1d221c6230ebf83bff9'
  is: empty
  says: the cosigner's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  fn: owner()(address)
  is: '0xb4F51B3402E7083278a2a68c3645C1841B94051a'
  says: the owner at the block
  for:
  - justification
- id: owner-eoa
  nonce: '0xb4f51b3402e7083278a2a68c3645c1841b94051a'
  is: 152
  says: the owner is a live account that has sent transactions
  for:
  - justification
- id: mintable
  call: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  fn: getMintable()(bool)
  is: true
  says: minting is enabled at the block
  for:
  - what
- id: stage
  call: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  fn: getStageInfo(uint256)((uint80,uint32,bytes32,uint24,uint64,uint64),uint32,uint256)
  args:
  - 1
  is:
  - - 0
    - 100
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0
    - 1671818400
    - 1798218000
  - 0
  - 0
  says: stage 1 is free, 100 per wallet, no allowlist, and ends at timestamp 1798218000, after the block
  for:
  - what
- id: supply
  call: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  fn: totalSupply()(uint256)
  is: 3
  says: 3 tokens are minted
  for:
  - what
- id: max
  call: '0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228'
  fn: getMaxMintableSupply()(uint256)
  is: 3000
  says: the supply cap is 3,000
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-89a813dc, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BucketAuctionOperatorFilterer (verified): each mint needs a signature from the stored cosigner
    via OpenZeppelin 4.9 SignatureChecker (ECDSA first, ERC-1271 only on failure); the owner, a live EOA, can replace
    the cosigner with setCosigner or set it to zero to disable the check. Minting is open at the block (stage 1).
    Migration notice, INFORMATIONAL (PQ-17), down from the study''s LOW. The refuter agreed. Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _mintInternal calls assertValidCosign when _cosigner is set (ERC721M.sol:425), which uses OZ 4.9 SignatureChecker (ECDSA then ERC-1271); setCosigner is onlyOwner; minting is live"
  claims: "1ed087faeb87f6a2c2c0131fd79f50420b678fc242e818a5a3cf0469b05f9ad0"
related: []
---

## What happens

Mints in this NFT collection need a signature from a stored cosigner key, checked with ECDSA first and then through ERC-1271. If that account moves to real code that does not answer ERC-1271, mints are refused; an EIP-7702 delegation keeps working. Minting is open: 3 of 3,000 tokens are minted.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0x89a813dc51b8e1bbefbd0dd2a11c98fad47cb228#code) checks each mint's cosign with OpenZeppelin 4.9's SignatureChecker; setCosigner lets the owner replace the key.

## Reviewer notes

### Mechanism

mint (ERC721M.sol 379-386) calls _mintInternal, which, when _cosigner is not zero, calls assertValidCosign (lines 425-429). assertValidCosign (583-596) passes the cosign digest and signature to SignatureChecker.isValidSignatureNow from OpenZeppelin 4.9 (SignatureChecker.sol 24-29): it runs ECDSA.tryRecover first and accepts when the recovered address equals _cosigner, else it calls isValidSignature on _cosigner (ERC-1271). Under EIP-8151 ecrecover returns nothing for a cosigner whose account has real code, so the mint passes only if that code answers ERC-1271. setCosigner (127-130) is onlyOwner and replaces the key; setting it to zero skips the cosign check (line 425). At the block the cosigner is an account with no code and nonce 0, the owner is an account with no code and nonce 152, minting is enabled and stage 1 (free, 100 per wallet, no allowlist) runs to timestamp 1798218000, after the block's timestamp 1794969479.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 as a disproof: OpenZeppelin 4.9 tries ECDSA first and asks ERC-1271 only as a fallback, so a cosigner whose new code does not answer ERC-1271 loses the path.
- Ruled out: a direct path without the cosign: ownerMint (lines 479-485) mints without a signature, but only for the owner; buyers have none while a cosigner is set.
- Ruled out: a closed path: minting is enabled and stage 1 is open at the block; the bucket auction ended in 2023 and its bid path has no signature.
- Ruled out: crossmint: the crossmint address is zero, so that entry point reverts; it would check the same cosign.
- Ruled out: something that breaks with nobody migrating: the recovery forwards all gas through the library, and no transaction called this address in the 90 days to the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
