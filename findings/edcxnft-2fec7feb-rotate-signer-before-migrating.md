---
id: edcxnft-2fec7feb-rotate-signer-before-migrating
format: 2
title: EDCX NFT minting stops if its platform signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the platform signer moves to real code, and the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fec7febed2868fe005ba616f2a3f9154fc16e85'
  name: EDCXNFT
  code: verified
  code_url: https://etherscan.io/address/0x2fec7febed2868fe005ba616f2a3f9154fc16e85#code
  copies: 3
  family: 8e941c2b2f42dce805deeb3575d37c84
  upgradeable: 'no'
  admin: '0x9d46b73efcbd97629bb8933385455d3a19afb423'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the minting signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2fec7febed2868fe005ba616f2a3f9154fc16e85'
  file: contracts/EDCXNFT.sol
  line: 65
  has: address recoveredSigner = ethSignedHash.recover(signature);
  says: mint recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x2fec7febed2868fe005ba616f2a3f9154fc16e85'
  file: contracts/EDCXNFT.sol
  line: 66
  has: require(recoveredSigner == signer, "Invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0x2fec7febed2868fe005ba616f2a3f9154fc16e85'
  file: contracts/EDCXNFT.sol
  lines:
  - 82
  - 85
  has: function setSigner(address newSigner) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: platform
  source: '0x2fec7febed2868fe005ba616f2a3f9154fc16e85'
  file: contracts/EDCXNFT.sol
  line: 23
  has: 平台签名地址
  says: the source describes the signer as the platform's signing address
  for:
  - action
  - what
- id: signer
  call: '0x2fec7febed2868fe005ba616f2a3f9154fc16e85'
  fn: signer()(address)
  is: '0xd6f812c3971f510878a8d476de92bf8e3b65866b'
  says: the stored signer at the block
  for:
  - what
- id: signer-eoa
  code: '0xd6f812c3971f510878a8d476de92bf8e3b65866b'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: owner
  call: '0x2fec7febed2868fe005ba616f2a3f9154fc16e85'
  fn: owner()(address)
  is: '0x9d46b73efcbd97629bb8933385455d3a19afb423'
  says: the owner that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x9d46b73efcbd97629bb8933385455d3a19afb423'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-2fec7feb, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-109, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: refuter agrees: EDCX NFT mints only on an ECDSA signature from one stored signer; the owner,
    an account with no code, can replace it with setSigner; INFORMATIONAL notice'
- who: "reader-109"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (contracts/EDCXNFT.sol:65-66) requires the ECDSA-recovered address to equal the stored signer, a codeless key; the codeless owner can replace it with setSigner (lines 82-87)."
  claims: "213531efd6f26e66f9b26a50fddab799782af3809959f42a60d9020ce3d5b7a3"
related: []
---

## What happens

EDCX NFT mints a token to the caller only with a signature from the platform's stored signer key, recovered with ECDSA. If that key's account moves to real code, every mint fails; an EIP-7702 delegation keeps working. The owner can replace the key.

## Evidence

- [mint](https://etherscan.io/address/0x2fec7febed2868fe005ba616f2a3f9154fc16e85#code) recovers the signature with ECDSA and requires the result to equal the stored signer.
- [setSigner](https://etherscan.io/address/0x2fec7febed2868fe005ba616f2a3f9154fc16e85#code) lets the owner, an account without code, install a new signer.

## Reviewer notes

### Mechanism

mint (EDCXNFT.sol, lines 49-76) hashes tokenId, tokenURI, msg.sender and a nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 65) and requires it to equal the stored signer (line 66), then marks the nonce used and mints to the caller. There is no other mint path and no ERC-1271 branch. setSigner (lines 82-87, onlyOwner) replaces the stored signer with any non-zero address. At the block the signer is 0xd6f812c3971f510878a8d476de92bf8e3b65866b, an account without code that has never sent a transaction (it signs off-chain for the platform backend, per the comments at lines 15 and 23), and the owner is 0x9d46b73efcbd97629bb8933385455d3a19afb423, an account without code.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: mint uses ECDSA.recover only (line 65), no SignatureChecker.
- Ruled out: a path that breaks without anyone migrating: setSigner is a direct owner call with no signature, and no gas amount is fixed for the recovery.
- Ruled out: an owner mint without a signature: the contract has none; minting needs the signer.
- Ruled out: copies: the row names 3 addresses with this code, but copies_at_block.tsv lists none for this address; they were not checked and need rows of their own.
- Ruled out: a changed signer: signer() returns the same address at deployment block 25,409,830 and at the block, and the owner's nonce is 3 at both.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
