---
id: sharkbombom-fdd2a1f0-rotate-signer-before-migrating
format: 2
title: Shark Bom Bom mint signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Minting and merging stop only if the signer account moves to real code; the owner can replace the
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  name: SharkBomBom
  code: verified
  code_url: https://etherscan.io/address/0xfdd2a1f00ef081707c1251bb0fcf911460abef53#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f3c3957db7e3b3ed46ea3c7a456c9486ab847f9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer key with setRootSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  file: contracts/SharkBomBom.sol
  line: 232
  has: return hash.recover(signature) == rootSigner;
  says: the signature is recovered with ECDSA and compared only with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: mint-sig
  source: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  file: contracts/SharkBomBom.sol
  line: 35
  has: require(isValidSignature(msgHash, _signature), "Not authorized");
  says: mintCards (through onlyBackendVerified) requires the signer's signature
  for:
  - evidence-1
  - what
- id: merge-sig
  source: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  file: contracts/SharkBomBom.sol
  line: 261
  has: require(isValidSignature(msgHash, signature), "Not authorized");
  says: mergeCards requires the signer's signature
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  file: contracts/SharkBomBom.sol
  lines:
  - 118
  - 120
  has: function setRootSigner(address _newRootSigner) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
- id: signer
  storage: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  slot: '0xb'
  is: '0x000000000000000000000000717775236da99c770693d648759baccd5152768b'
  says: the stored signer is set to an account
  for:
  - what
- id: signer-code
  code: '0x717775236da99c770693d648759baccd5152768b'
  is: empty
  says: the signer account has no code at the block
  for:
  - notes
- id: owner
  call: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  fn: owner()(address)
  is: '0x8f3c3957db7e3b3ed46ea3c7a456c9486ab847f9'
  says: the owner is an account, not zero
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0x8f3c3957db7e3b3ed46ea3c7a456c9486ab847f9'
  min: 28
  says: the owner has sent transactions
  for:
  - action
  - evidence-2
  - justification
- id: init
  call: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  fn: initialized()(bool)
  is: 'true'
  says: the sale is initialized
  for:
  - what
- id: phase-cap
  call: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  fn: currentPhaseMaxSupply()(uint256)
  is: '228'
  says: the current phase allows 228 mints
  for:
  - what
- id: phase-claimed
  call: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  fn: totalClaimedCountForCurrentPhase(string)(uint256)
  args:
  - Public Mint II
  is: '0'
  says: none of the current phase is claimed
  for:
  - what
- id: per-address
  call: '0xfdd2a1f00ef081707c1251bb0fcf911460abef53'
  fn: currentPhaseMaxMintPerAddress()(uint256)
  is: '10'
  says: each address may mint up to 10 in the current phase, so minting is open
  for:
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
- who: r-fdd2a1f0, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Shark Bom Bom: minting and merging cards need an ECDSA signature from one stored signer, no ERC-1271
    path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL: it breaks only if that key''s account takes real
    code, and the owner (live, 28 transactions) can replace it with setRootSigner. The sale phase Public Mint II
    is open at the block. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature (SharkBomBom.sol:232) gates mintCards (35) and mergeCards (261) on rootSigner; setRootSigner (118) is onlyOwner, owner live (nonce 28); phase open"
  claims: "a6eb38c9475f5a2f746efdd89c1b85ad94663e430641a4a53241234cfa080b89"
related: []
---

## What happens

This NFT sale lets users mint and merge cards only with a signature from one stored signer key, checked with ECDSA. If that key's account moves to real code, those signatures fail and both stop; an EIP-7702 delegation keeps working. A public phase is open.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xfdd2a1f00ef081707c1251bb0fcf911460abef53#code) compares the ECDSA-recovered address with the stored signer; mintCards and mergeCards require it.
- [setRootSigner](https://etherscan.io/address/0xfdd2a1f00ef081707c1251bb0fcf911460abef53#code) lets the owner, an account that has sent transactions, replace the signer.

## Reviewer notes

### Mechanism

mintCards (lines 235-241) runs onlyBackendVerified (lines 31-37), which hashes name(), msg.sender and the phase name and requires isValidSignature; mergeCards (lines 243-277) requires isValidSignature over the sender and the three card ids. isValidSignature (lines 227-233) returns hash.recover(signature) == rootSigner, with OpenZeppelin ECDSA, which reverts when recovery fails. rootSigner (storage slot 11) is 0x717775236da99c770693d648759baccd5152768b at the block, an account with no code and nonce 0, presumed live. setRootSigner (lines 118-120) is onlyOwner; the owner 0x8f3c3957db7e3b3ed46ea3c7a456c9486ab847f9 has no code and nonce 28. At the block the contract is initialized, the phase is 'Public Mint II' with a cap of 228 and 0 claimed, 10 per address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only compares the recovered address (line 232).
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA, which calls the precompile with all remaining gas.
- Ruled out: a direct path for users: mintCardsForAddress (lines 279-299) mints without a signature but only for the owner; no direct path exists for merging.
- Ruled out: a closed path: initialized is true and the current phase has 228 open slots at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
