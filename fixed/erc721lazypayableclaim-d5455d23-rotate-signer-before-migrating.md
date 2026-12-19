---
id: erc721lazypayableclaim-d5455d23-rotate-signer-before-migrating
format: 2
title: "Signature mints stop if a claim's signing address takes real code"
status: confirmed
severity: INFORMATIONAL
justification: "Breaks only if a claim's signing address takes real code; the collection's admin can update it."
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xd5455d23d2052e88c084039a495c51808817040e"
  name: "ERC721LazyPayableClaim"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xd5455d23d2052e88c084039a495c51808817040e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7ef0d682280193fb1fb8dc6174f8a0c5bc4f02b0"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Update each claim's signing address with updateClaim before that signer's account takes real code."
evidence_level: source
checks:
- id: recover
  source: "0xd5455d23d2052e88c084039a495c51808817040e"
  file: "contracts/lazyclaim/LazyPayableClaimCore.sol"
  lines: [269, 270]
  has: "if (message != expectedMessage || signer != signingAddress) revert ILazyPayableClaimCore.InvalidSignature();"
  says: "a mint signature must recover to the claim's signing address"
  for: [what, evidence-1]
- id: setter
  source: "0xd5455d23d2052e88c084039a495c51808817040e"
  file: "contracts/lazyclaim/ERC721LazyPayableClaimCore.sol"
  lines: [111, 114]
  has: "function updateClaim(address creatorContractAddress, uint256 instanceId, ClaimParameters memory claimParameters)"
  says: "the collection's admin rewrites a claim's parameters"
  for: [justification, action]
- id: per-claim
  source: "0xd5455d23d2052e88c084039a495c51808817040e"
  file: "contracts/lazyclaim/LazyPayableClaimCore.sol"
  lines: [206, 210]
  has: "function _validateMintSignature(uint48 startDate, uint48 endDate, bytes calldata signature, address signingAddress)"
  says: "the signing address is a per-claim parameter"
  for: [evidence-2]
sources:
- who: "skylenet:T-01a261d8-c4b5-75e2-b49c-bb2352083599 (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:01a257fe, Claude"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LazyPayableClaimCore.sol:269-270 requires the recovered signer to equal the claim signingAddress; updateClaim (ERC721LazyPayableClaimCore.sol:111-148) lets the creator admin rewrite it."
  claims: "868f72826cdd8ab5ca20d319315a5389bdb7afc5f7e0bd473a692297e485155d"
related: []
---

## What happens

This claim extension mints against a signature from the signing address each claim configures, recovered with ECDSA. If a claim's signing address takes real code, that claim's signature mints stop until the collection's admin updates the claim.

## Evidence

- [_validateMintSignature](https://etherscan.io/address/0xd5455d23d2052e88c084039a495c51808817040e#code) recovers the mint message and requires the claim's signing address.
- [updateClaim](https://etherscan.io/address/0xd5455d23d2052e88c084039a495c51808817040e#code) writes the claim's parameters, the signing address among them.

## Reviewer notes

### Mechanism

_validateMintSignature (206-215) recovers the signed message and requires it to equal the claim's signingAddress (269-270). updateClaim (111-151) is creatorAdminRequired and writes the claim parameters, signingAddress included. Under EIP-8151 a signer whose account has real code is not recovered.

### Checks

- Header facts at block 26,590,000; row 99 of the post-snapshot rows (#465, task #1436).
- The signing address is per claim; the extension holds nothing itself.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #1436, rows 501-600).
