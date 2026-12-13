---
id: erc721cmroyalties-f43e3fb9-rotate-signer-before-migrating
format: 2
title: Kaisar NFT mint cosigner must answer ERC-1271 or rotate before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a cosigner the owner sets moves to real code without ERC-1271; the owner can replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772'
  name: ERC721CMRoyalties
  code: verified
  code_url: https://etherscan.io/address/0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772#code
  copies: 2
  family: 9c3d0f272d00bd8439f2cdd91a050e68
  upgradeable: 'no'
  admin: '0xff6c88c863ec370a81608c70f018c875c6eb51f6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 164
impact: liveness
action: Give any cosigner you set ERC-1271 support, or replace it with setCosigner, before that account moves to
  real code.
evidence_level: source
checks:
- id: oz-version
  source: '0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v5.0.0
  says: the SignatureChecker compiled in is OpenZeppelin 5.0.0
  for:
  - evidence-1
  - what
- id: ecdsa-first
  source: '0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 22
  - 27
  has: ECDSA.tryRecover(hash, signature)
  says: isValidSignatureNow tries ECDSA first and asks ERC-1271 only when it does not match
  for:
  - evidence-1
  - justification
  - what
- id: erc1271
  source: '0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 36
  - 47
  has: abi.encodeCall(IERC1271.isValidSignature, (hash, signature))
  says: the fallback asks the signer's isValidSignature and accepts the ERC-1271 magic value
  for:
  - action
  - what
- id: cosign
  source: '0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772'
  file: contracts/ERC721CM.sol
  lines:
  - 576
  - 581
  has: SignatureChecker.isValidSignatureNow(
  says: the mint cosign is checked through SignatureChecker against the stored cosigner
  for:
  - evidence-1
  - what
- id: gate
  source: '0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772'
  file: contracts/ERC721CM.sol
  lines:
  - 382
  - 386
  has: if (_cosigner != address(0)) {
  says: mints check a cosign only when a cosigner is set
  for:
  - what
- id: unset
  call: '0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772'
  fn: getCosignDigest(address,uint32,uint64)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - 1
  reverts_with: '0xa77a9f66'
  says: the cosigner is unset at the block (CosignerNotSet)
  for:
  - evidence-2
  - what
- id: setter
  source: '0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772'
  file: contracts/ERC721CM.sol
  lines:
  - 126
  - 128
  has: function setCosigner(address cosigner) external onlyOwner {
  says: the owner can set or replace the cosigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772'
  fn: owner()(address)
  is: '0xff6c88c863ec370a81608c70f018c875c6eb51f6'
  says: the owner is set
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0xff6c88c863ec370a81608c70f018c875c6eb51f6'
  is: empty
  says: the owner is a plain key account
  for:
  - notes
- id: owner-nonce
  nonce: '0xff6c88c863ec370a81608c70f018c875c6eb51f6'
  min: 318
  says: 'the owner key has sent 318 transactions: live'
  for:
  - justification
- id: mintable
  call: '0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772'
  fn: getMintable()(bool)
  is: true
  says: minting is open at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f43e3fb9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: OZ SignatureChecker here is v5.0.0, which tries ECDSA first and falls back to ERC-1271 only on
    a mismatch: a cosigner whose new code does not answer ERC-1271 is refused, so this is a PQ-17 migration notice,
    not not-affected; the unset cosigner is dormancy, not closure: the live EOA owner can call setCosigner while
    minting is open; the card should be an INFORMATIONAL notice that states the cosigner is unset at the block and
    tells the team to give any cosigner it sets ERC-1271 support or rotate it (the card was edited after this answer)'
- who: reader-64, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Kaisar (ERC721CMRoyalties, verified): the mint cosign uses OpenZeppelin SignatureChecker v5.0.0
    (lines 22-27), which tries ECDSA first and asks ERC-1271 only on a mismatch, so a cosigner whose new code does
    not answer ERC-1271 blocks mints. The cosigner is unset at the block, but the live owner can call setCosigner
    while minting is open, so the path is dormant, not closed. PQ-17, INFORMATIONAL (re-rated from LOW), confirmed.
    Correction: the author first proposed a removal; the refuter objected (LESSONS 2026-12-09, SignatureChecker
    5.0), the reader agreed, and the author rewrote it as this notice.'
- who: "reader-64"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks hold at block 26438999: _mintInternal gates on _cosigner (ERC721CM.sol:382), OZ 5.0 SignatureChecker tries ECDSA then ERC-1271, cosigner unset, owner live EOA with setCosigner"
  claims: "602d4c908da75625cf4a624d62040527d623d33018161f0806d4f7c6a0f7e53c"
related: []
---

## What happens

This NFT checks a cosigner's signature on mints when a cosigner is set; none is set now, and the owner can set one. The check tries ECDSA first and asks the cosigner through ERC-1271 only on a mismatch, so a cosigner whose account takes real code without ERC-1271 blocks mints.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772#code) checks the cosign with OpenZeppelin 5.0 SignatureChecker, which tries ECDSA before ERC-1271.
- [setCosigner](https://etherscan.io/address/0xf43e3fb929b8c2627c9f2546cdbfe44e669c4772#code) lets the owner set a new cosigner; no cosigner is set at this block.

## Reviewer notes

### Mechanism

mint, mintWithLimit and crossmint call _mintInternal (ERC721CM.sol). When _cosigner is not zero (line 382) it calls assertValidCosign (lines 570-582), which calls SignatureChecker.isValidSignatureNow(_cosigner, digest, signature). That library is OpenZeppelin 5.0.0: it runs ECDSA.tryRecover first and, if the recovered address is not the cosigner, calls isValidSignature on the cosigner (ERC-1271, lines 36-47). Under EIP-8151 a cosigner whose account has real code no longer recovers, so only an ERC-1271 answer keeps its cosigns valid; an EIP-7702 delegation still recovers. At the block the cosigner is zero (getCosignDigest reverts CosignerNotSet), so mints skip the check; minting is open and the owner, a live key account, can set a cosigner with setCosigner (lines 126-128).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: removal on the ERC-1271 fallback: the library is OpenZeppelin 5.0.0, which asks ERC-1271 only after ECDSA fails, so a cosigner whose new code does not answer ERC-1271 loses the path.
- Ruled out: path closed for good: the cosigner is unset, but the owner is a live key account that can call setCosigner while minting is open.
- Ruled out: other recoveries: assertValidCosign is the only signature check in the verified source; the unnamed call in the bytecode is the ERC-1271 staticcall.
- Ruled out: the transfer validator is a separate contract; this code recovers nothing for it.
- Ruled out: the second address in the code family runs the same code; its cosigner state was not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
