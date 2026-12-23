---
id: testnft-57a8b21a-fixed-signer
format: 2
title: NFT mint vouchers fail if the fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code, and no function can replace that key.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57a8b21a7a7f79d5927139b11ca10f14bcc53c01'
  name: TestNFT
  code: verified
  code_url: https://etherscan.io/address/0x57a8b21a7a7f79d5927139b11ca10f14bcc53c01#code
  copies: 1
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the signer key's account free of real code while vouchers are redeemed; only a new deployment changes
  the key.
evidence_level: source
checks:
- id: recover
  source: '0x57a8b21a7a7f79d5927139b11ca10f14bcc53c01'
  file: contracts/TestNFT.sol
  line: 87
  has: return ecrecover(ethSignedMessageHash, v, r, s);
  says: the voucher's signer is recovered with ecrecover
  for:
  - evidence-1
  - what
- id: compare
  source: '0x57a8b21a7a7f79d5927139b11ca10f14bcc53c01'
  file: contracts/TestNFT.sol
  lines:
  - 25
  - 31
  has: ) == lisaSigner,
  says: mint requires the recovered address to equal lisaSigner, else reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setonly
  source: '0x57a8b21a7a7f79d5927139b11ca10f14bcc53c01'
  file: contracts/TestNFT.sol
  line: 18
  has: lisaSigner = lisaSigner_;
  says: lisaSigner is set in the constructor, the only write to it in the source
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x57a8b21a7a7f79d5927139b11ca10f14bcc53c01'
  file: contracts/TestNFT.sol
  line: 34
  has: _safeMint(msg.sender, tokenId);
  says: a passing voucher mints the token to the user who sends it
  for:
  - what
  - whose
- id: signer
  call: '0x57a8b21a7a7f79d5927139b11ca10f14bcc53c01'
  fn: lisaSigner()(address)
  is: '0x6ca17639104b5b06fad7a74e3315cc21eba3354f'
  says: the trusted signer at the block
  for:
  - what
- id: signercode
  code: '0x6ca17639104b5b06fad7a74e3315cc21eba3354f'
  is: empty
  says: the signer's account has no code at the block, so vouchers work today
  for:
  - justification
  - what
- id: supply
  call: '0x57a8b21a7a7f79d5927139b11ca10f14bcc53c01'
  fn: totalSupply()(uint256)
  is: 1
  says: one token has been minted by the block
  for:
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-57a8b21a, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-193, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: TestNFT: mints only on a voucher signed by lisaSigner, set only in the constructor with no setter
    or upgrade; users send mint (not payable, so no party relied on the signature with value: not PQ-15). PQ-17
    INFORMATIONAL with unfixed: third-party under the owner''s PQ-17 ruling of 2026-12-19. Refuter agrees; no corrections.'
- who: "reader-193"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at the block, the header facts match the tool and no other card covers this address and pattern. TestNFT: mints only on a voucher signed by lisaSigner, set only in the constructor with no setter or upgrade; users send mint (not payable, so no party relied on the signature with value: not PQ-15). PQ-17 INFORMATIONAL with unfixed: third-party under the owner's PQ-17 ruling of 2026-12-19. Refuter agrees; no corrections."
  claims: "516c6235f078c980173193b2ccd295e15adcb254a8b7f955822ee3017bba0dca"
related: []
---

## What happens

This contract mints an NFT to whoever sends a voucher signed by one key, set at deployment with no function to replace it. If that key's account takes real code, every voucher fails; the users who send them cannot make the key vouch. One token is minted.

## Evidence

- [mint](https://etherscan.io/address/0x57a8b21a7a7f79d5927139b11ca10f14bcc53c01#code) recovers the voucher's signer with ecrecover and requires it to equal lisaSigner, which only the constructor sets.

## Reviewer notes

### Mechanism

mint(pcd, lisaSignature) (TestNFT.sol, lines 22-37) hashes pcd, refuses a hash already minted, recovers the signer of the eth-signed hash with ecrecover (recoverSigner, line 87) and requires it to equal lisaSigner (lines 25-31); it then mints the next token id to msg.sender. lisaSigner is written only in the constructor (line 18); the source has no other write and no setter, owner or upgrade path. lisaSigner at the block is 0x6ca17639104b5b06fad7a74e3315cc21eba3354f, an account with no code and nonce 0 (presumed live). Under the amended EIP-8151 the vouch must come from the signer's own code in the transaction; the minter sends mint and cannot make the signer's account vouch, so a signer with real code blocks every voucher.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mint has none (lines 22-37).
- Ruled out: a setter or upgrade: lisaSigner is assigned only at line 18; the one DELEGATECALL byte the scaffold flagged lies in the trailing metadata of the runtime code (offset 7,412 of 7,455), not in reachable code; the EIP-1967 slots are empty.
- Ruled out: a key already unset or with code: lisaSigner() returns a nonzero address with no code at the block.
- Ruled out: a rated fault with nobody migrating: recoverSigner calls ecrecover with all remaining gas, no fixed amount; no replay of this contract exists in the dossier.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
