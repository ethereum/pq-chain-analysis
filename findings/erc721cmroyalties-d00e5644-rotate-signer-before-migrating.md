---
id: erc721cmroyalties-d00e5644-rotate-signer-before-migrating
format: 2
title: Mint cosigner must be replaced or answer ERC-1271 before taking real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a cosigner set later moves to real code without ERC-1271; the owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  name: ERC721CMRoyalties
  code: verified
  code_url: https://etherscan.io/address/0xd00e564408752b68cfd41bfe79403fb11abca0ea#code
  copies: 7
  family: b30e96b972957b05b55dcf9f4333c609
  upgradeable: 'no'
  admin: '0x579d1a4061748dbc13f2b8ef9688a5493f632976'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 45
impact: liveness
action: Replace the cosigner with setCosigner, or give its new code ERC-1271, before the cosigner's account takes
  real code.
evidence_level: source
checks:
- id: cosign-call
  source: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  file: contracts/ERC721CM.sol
  lines:
  - 632
  - 635
  has: SignatureChecker.isValidSignatureNow(
  says: assertValidCosign checks the cosign signature through SignatureChecker.isValidSignatureNow against _cosigner
  for:
  - evidence-1
  - what
- id: sc-version
  source: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 2
  has: last updated v5.0.0
  says: the bundled SignatureChecker is OpenZeppelin v5.0.0
  for:
  - evidence-1
  - justification
  - what
- id: sc-ecdsa
  source: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  line: 23
  has: ECDSA.tryRecover(hash, signature)
  says: ECDSA recovery is tried first, for every signer
  for:
  - evidence-1
  - justification
  - what
- id: sc-1271
  source: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  file: '@openzeppelin/contracts/utils/cryptography/SignatureChecker.sol'
  lines:
  - 24
  - 26
  has: '|| isValidERC1271SignatureNow(signer, hash, signature)'
  says: ERC-1271 is asked only when ECDSA does not return the signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: cosign-gate
  source: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  file: contracts/ERC721CM.sol
  lines:
  - 428
  - 429
  has: if (_cosigner != address(0)) {
  says: a mint asks for the cosign signature only when a cosigner is set
  for:
  - evidence-2
  - what
- id: cosigner-unset
  call: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  fn: getCosignDigest(address,uint32,bool,uint64)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  - 1
  - true
  - 1
  reverts_with: '0xa77a9f66'
  says: 'no cosigner is set at the block: getCosignDigest reverts with CosignerNotSet'
  for:
  - what
- id: no-stage
  call: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  fn: getActiveStageFromTimestamp(uint64)(uint256)
  args:
  - 1794969479
  reverts_with: '0xe82a5329'
  says: 'no mint stage is open at the block''s timestamp: InvalidStage'
  for:
  - what
- id: set-stages
  source: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  file: contracts/ERC721CM.sol
  line: 195
  has: function setStages(MintStageInfo[] calldata newStages) external onlyOwner {
  says: the owner can open new mint stages
  for:
  - what
- id: setter
  source: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  file: contracts/ERC721CM.sol
  lines:
  - 137
  - 138
  has: function setCosigner(address cosigner) external onlyOwner {
  says: the owner can set or replace the cosigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0xd00e564408752b68cfd41bfe79403fb11abca0ea'
  fn: owner()(address)
  is: '0x579d1a4061748dbc13f2b8ef9688a5493f632976'
  says: the owner at the block is a nonzero address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x579d1a4061748dbc13f2b8ef9688a5493f632976'
  is: empty
  says: the owner is a plain account (presumed live; it has not sent a transaction)
  for:
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-d00e5644, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Redone after feedback. ERC721CM: the mint cosign uses OpenZeppelin 5.0.0 SignatureChecker, ECDSA
    first and ERC-1271 only on mismatch, so a cosigner whose new code does not answer ERC-1271 stops counting. Dormant:
    no cosigner and no open stage at the block, but the owner (no code, nonce 0, presumed live) can set both. Re-rated
    LOW to INFORMATIONAL, PQ-17; whose empty (holds nothing). Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ v5.0.0 SignatureChecker (line 2) tries ECDSA first (23), ERC-1271 only on mismatch (24-26); cosigner unset but owner can setCosigner and setStages"
  claims: "9091c39c559b23d2a1b39247759547ea841fea23cf0b3469160f5bbb96b71f9d"
related: []
---

## What happens

Mints can require a cosigner's ECDSA signature. At the block no cosigner is set and no mint stage is open; the owner can set both again. A cosigner whose account takes real code then counts only if that code answers ERC-1271; an EIP-7702 delegation keeps working.

## Evidence

- [assertValidCosign](https://etherscan.io/address/0xd00e564408752b68cfd41bfe79403fb11abca0ea#code) checks the cosign with OpenZeppelin 5.0's SignatureChecker: ECDSA first, ERC-1271 only when it does not match.
- [setCosigner](https://etherscan.io/address/0xd00e564408752b68cfd41bfe79403fb11abca0ea#code) lets the owner set or replace the cosigner; mints skip the cosign while none is set.

## Reviewer notes

### Mechanism

_mintInternal (ERC721CM.sol line 428), reached from mint, mintWithLimit, crossmint and authorizedMint, calls assertValidCosign only when _cosigner is nonzero. assertValidCosign (lines 626-662) calls SignatureChecker.isValidSignatureNow(_cosigner, digest, signature) for the fee-waived and normal digests. The bundled SignatureChecker is OpenZeppelin v5.0.0 (line 2): line 23 runs ECDSA.tryRecover first and lines 24-26 fall back to an ERC-1271 staticcall to the cosigner only when recovery does not return it. Under EIP-8151 recovery returns nothing for a cosigner with real code, so the cosign counts only if that code answers isValidSignature with the magic value for the server's signature. setCosigner (lines 137-139) and setStages (line 195) are onlyOwner. At block 26,438,999: getCosignDigest reverts CosignerNotSet (no cosigner), getActiveStageFromTimestamp at the block's timestamp reverts InvalidStage (both stages ended in 2024), getMintable is true, owner() is 0x579d1a40..., an account without code and with nonce 0, presumed live under AGENTS.md. So the signed path is dormant, and the owner can reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999; 7 addresses run this code.
- Ruled out: not affected through the ERC-1271 fallback (the earlier removal): the library is OpenZeppelin 5.0, which tries ECDSA first and asks ERC-1271 only as a fallback, so a cosigner whose new code does not answer ERC-1271 loses the path; that is a migration notice, not a removal.
- Ruled out: closed for good: the cosigner is unset and no stage is open, but the owner, an account presumed live, can call setCosigner and setStages again.
- Ruled out: a rated issue: nothing breaks under EIP-8151 with nobody migrating; the dossier lists no replays, the recent calls are setApprovalForAll, and the recovery forwards all gas through SignatureChecker.
- Ruled out: other recoveries: assertValidCosign (lines 633 and 648) is the only signature check in the contract's own sources.
- Ruled out: copies: the family has 7 addresses with this code; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
