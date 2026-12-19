---
id: cyberhornetsanimus-6c37f6cf-rotate-signer-before-migrating
format: 2
title: NFT presale signer must rotate its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer takes real code with the check on; the owner can replace the key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf'
  name: CyberHornetsAnimus
  code: verified
  code_url: https://etherscan.io/address/0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4cf609fc3fd878b34c7ea3d63f732248fd7a5b4c'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Call setSigner to replace the signer key before that account takes real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf'
  file: contracts/Blimpie/Signed.sol
  line: 33
  has: return hash.toEthSignedMessageHash().recover( signature );
  says: the signer of a signed hash is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf'
  file: contracts/Blimpie/Signed.sol
  line: 37
  has: return extracted == _signer;
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf'
  file: contracts/Blimpie/Signed.sol
  lines:
  - 23
  - 25
  has: function setSigner( address signer ) external onlyOwner{
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: presale
  source: '0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf'
  file: contracts/CyberHornetsAnimus/CyberAnimus.sol
  lines:
  - 119
  - 129
  has: verifySignature(quantity.toString(), signature);
  says: presale minting verifies the signature only when isVerified is true
  for:
  - what
- id: setverified
  source: '0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf'
  file: contracts/CyberHornetsAnimus/CyberAnimus.sol
  lines:
  - 234
  - 236
  has: function setVerified(bool verified_) external onlyDelegates {
  says: a delegate switches the signature check on or off
  for:
  - evidence-2
  - what
- id: owner
  call: '0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf'
  fn: owner()(address)
  is: '0x4cF609fc3fd878b34c7Ea3D63f732248fd7a5B4c'
  says: the owner is the address that can call setSigner
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0x4cf609fc3fd878b34c7ea3d63f732248fd7a5b4c'
  is: empty
  says: the owner is an account with no code
  for:
  - notes
- id: delegate
  storage: '0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf'
  slot: '0x3583c3ba9e8a4dd8644e28d9393ea121c024f8035299bbeb4016ff0792caadbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the owner is a delegate, so it can call setVerified
  for:
  - evidence-2
- id: flag
  storage: '0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf'
  slot: '0x10'
  is: '0x0000000000000000000000000000000000000000000000000000000000000200'
  says: isVerified (lowest byte) is false and saleState (next byte) is 2, Public
  for:
  - justification
  - what
- id: signer
  storage: '0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf'
  slot: '0x8'
  is: '0x0000000000000000000000003f8f07823e20da54bae50023667c1674d45df834'
  says: the stored signer is 0x3f8f07823e20da54bae50023667c1674d45df834
  for:
  - notes
- id: signercode
  code: '0x3f8f07823e20da54bae50023667c1674d45df834'
  is: delegation
  target: '0x82e66b04a2647b6a955c3f9a688a7e70e6200a70'
  says: the stored signer holds an EIP-7702 delegation, not real code
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6c37f6cf, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT presale signer must rotate its key before its account takes real code. Presale minting can require
    a signature from one stored signer key, checked with ECDSA. The check is switched off at the block. A signer
    whose account takes real code stops counting once it is switched on; an EIP-7702 delegation, which this signer
    has, keeps working. Call setSigner to replace the signer key before that account takes real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

Presale minting can require a signature from one stored signer key, checked with ECDSA. The check is switched off at the block. A signer whose account takes real code stops counting once it is switched on; an EIP-7702 delegation, which this signer has, keeps working.

## Evidence

- [verifySignature](https://etherscan.io/address/0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf#code) recovers the signer with ECDSA and compares it with one stored address.
- [setSigner](https://etherscan.io/address/0x6c37f6cfe665c22b8a407430651e9ee31d71d1cf#code) is owner-only; the owner is a delegate and can also switch the check on with setVerified.

## Reviewer notes

### Mechanism

mintPresale (CyberAnimus.sol, lines 111-129) calls verifySignature(quantity, signature) only when isVerified is true, for Knights and for buyers who send a signature of 32 bytes or more. verifySignature (Signed.sol, lines 40-43) recovers the signer of the eth-signed hash with ECDSA and requires it to equal the stored _signer (slot 8). setSigner (owner only) replaces it; setVerified (any delegate; the owner is one) switches the check. At the block isVerified is false (slot 16 byte 0), the sale is Public, and the stored signer is an EIP-7702 delegation, which EIP-8151 still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: Signed.sol has none (its TODO says so, lines 10 and 40-43).
- Ruled out: a direct path: a buyer who is not a Knight and sends a signature shorter than 32 bytes needs a Cyber Hornets token instead (lines 125-126), and the public mint needs no signature; a Knight or a buyer who sends a longer signature has no such path
- Ruled out: signer already real code: the stored signer holds an EIP-7702 delegation, which still recovers; it counts only if it later moves to real code.
- Ruled out: path closed for good: setVerified (delegates) and setSigner (owner) can reopen it, and the owner is a live account with no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
