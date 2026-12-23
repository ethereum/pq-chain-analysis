---
id: erc1155collectionassetsimpl-0e16dbd2-rotate-signer-before-migrating
format: 2
title: Mint signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed mints stop if the signer key moves to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e16dbd210d61c8934b36961e42577269c4c6162'
  name: ERC1155CollectionAssetsImpl
  code: verified
  code_url: https://etherscan.io/address/0x12b52a7e0d26bdab7f9324bb6600b4298fcf5263#code
  proxy_of: '0x12b52a7e0d26bdab7f9324bb6600b4298fcf5263'
  copies: 12
  family: cad53f4b959ed6a303e48572d21d1e11
  upgradeable: 'yes'
  admin: '0x587f2564196890ea71fcf7b62eab7e4855246c56'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the mint signer with updateSigner before that signer's account moves to real code.
evidence_level: source
checks:
- id: signmint
  source: '0x12b52a7e0d26bdab7f9324bb6600b4298fcf5263'
  file: ERC1155CollectionAssetsImpl.sol
  lines:
  - 3219
  - 3230
  has: withValidSignature(mintToken, signature)
  says: signMint mints only after the signature check passes
  for:
  - what
- id: recover
  source: '0x12b52a7e0d26bdab7f9324bb6600b4298fcf5263'
  file: ERC1155CollectionAssetsImpl.sol
  line: 2720
  has: return ECDSAUpgradeable.recover(digest, _signature);
  says: the mint request's signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x12b52a7e0d26bdab7f9324bb6600b4298fcf5263'
  file: ERC1155CollectionAssetsImpl.sol
  line: 2699
  has: return (signer == signerAddress, signer);
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x12b52a7e0d26bdab7f9324bb6600b4298fcf5263'
  file: ERC1155CollectionAssetsImpl.sol
  lines:
  - 3111
  - 3112
  has: function updateSigner(address _signerAddress) public onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x0e16dbd210d61c8934b36961e42577269c4c6162'
  fn: signerAddress()(address)
  is: '0x7A717F6c24dFff9293252A0E46A717093b145a4F'
  says: a signer key is set at the block
  for:
  - what
- id: owner
  call: '0x0e16dbd210d61c8934b36961e42577269c4c6162'
  fn: owner()(address)
  is: '0x587f2564196890eA71fcF7B62EaB7e4855246C56'
  says: the owner is a live account at the block
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0e16dbd2-rota, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-40, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: signMint (lines 3219-3230) runs withValidSignature, which calls verify (lines 2693-2700): _recoverAddress
    builds the EIP-712 digest of the mint request and calls ECDSAUpgradeable.recover (line 2720); the result must
    equal the stored signerAddress. updateSigner (lines 3111-3113, onlyOwner) replaces signerAddress. At the block,
    signerAddress() returns 0x7a717f6c24dfff9293252a0e46a717093b145a4f (no code) and owner() returns 0x587f2564196890ea71fcf7b62eab7e4855246c56
    (no code, nonce 80). INFORMATIONAL PQ-17 (was LOW), as the author found and the refuter agrees.'
- who: "reader-40"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source checks show signMint accepts only an ECDSA signature recovered to the stored signerAddress, which the owner can replace with updateSigner; the node confirms the signer and the owner are set and live (no code). PQ-17 as an INFORMATIONAL migration notice with liveness impact follows the rules."
  claims: "3db787466097e392e4f1a7a9b5529a6828176bff874fe0ad7dd4df2ca4241f07"
related: []
---

## What happens

This ERC-1155 collection mints tokens in signMint only when the request is signed with ECDSA by one stored signer key. If that signer's account moves to real code, signed mints stop; an EIP-7702 delegation keeps working. The owner can set a new signer.

## Evidence

- [verify](https://etherscan.io/address/0x12b52a7e0d26bdab7f9324bb6600b4298fcf5263#code) recovers the signer with ECDSA and compares it with signerAddress; updateSigner (owner only) replaces it.

## Reviewer notes

### Mechanism

signMint (lines 3219-3230) runs withValidSignature, which calls verify (lines 2693-2700): _recoverAddress builds the EIP-712 digest of the mint request and calls ECDSAUpgradeable.recover (line 2720); the result must equal the stored signerAddress. updateSigner (lines 3111-3113, onlyOwner) replaces signerAddress. At the block, signerAddress() returns 0x7a717f6c24dfff9293252a0e46a717093b145a4f (no code) and owner() returns 0x587f2564196890ea71fcf7b62eab7e4855246c56 (no code, nonce 80).

### Checks

- Header facts: this address alone, at block 26,438,999; 12 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: verify only compares the ECDSA result (lines 2693-2700).
- Ruled out: a fixed gas amount: recovery uses the Solidity ecrecover call, which forwards gas (line 2428).
- Ruled out: an unset key: signerAddress() is nonzero at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
