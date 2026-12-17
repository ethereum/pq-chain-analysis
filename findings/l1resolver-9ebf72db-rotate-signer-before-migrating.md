---
id: l1resolver-9ebf72db-rotate-signer-before-migrating
format: 2
title: facet.eth resolver rejects gateway answers if a signer moves to real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks unless a gateway signer's account takes real code, and the owner can approve a new
  key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9ebf72db09cb24c50e9268acfcfdba5169c5c600'
  name: L1Resolver
  project: facet
  code: verified
  code_url: https://etherscan.io/address/0x9ebf72db09cb24c50e9268acfcfdba5169c5c600#code
  copies: 1
  upgradeable: 'no'
  admin: '0x75deb70b12689e9caef4b316edd04f213af06127'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve a new gateway key with addSigners and drop the old one before that signer's account moves to real
  code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9ebf72db09cb24c50e9268acfcfdba5169c5c600'
  file: contracts/lib/SignatureVerifier.sol
  line: 32
  has: address signer = ECDSA.recover(makeSignatureHash(address(this), expires, request, result), sig);
  says: the gateway's answer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x9ebf72db09cb24c50e9268acfcfdba5169c5c600'
  file: contracts/L1Resolver.sol
  lines:
  - 192
  - 193
  has: if (!signers[signer]) revert InvalidSigner();
  says: resolveWithProof reverts unless the recovered address is an approved signer
  for:
  - evidence-1
  - justification
  - what
- id: add
  source: '0x9ebf72db09cb24c50e9268acfcfdba5169c5c600'
  file: contracts/L1Resolver.sol
  lines:
  - 107
  - 109
  has: function addSigners(address[] calldata signers_) external onlyOwner {
  says: the owner can approve new signers
  for:
  - action
  - justification
- id: remove
  source: '0x9ebf72db09cb24c50e9268acfcfdba5169c5c600'
  file: contracts/L1Resolver.sol
  lines:
  - 119
  - 121
  has: delete signers[signer];
  says: the owner can remove a signer
  for:
  - action
- id: owner
  call: '0x9ebf72db09cb24c50e9268acfcfdba5169c5c600'
  fn: owner()(address)
  is: '0x75deb70b12689e9caef4b316edd04f213af06127'
  says: the owner at the block
  for:
  - action
  - justification
- id: ownercode
  nonce: '0x75deb70b12689e9caef4b316edd04f213af06127'
  is: 250
  says: the owner is a live account that has sent 250 transactions
  for:
  - action
  - justification
- id: ensres
  call: '0x00000000000c2e074ec69a0dfb2997ba6c7d2e1e'
  fn: resolver(bytes32)(address)
  args:
  - '0x989e4539d443b3938e18a18fedbb006a952f3b42bb47004fe1bfd15da58728e1'
  is: '0x9ebf72db09cb24c50e9268acfcfdba5169c5c600'
  says: the ENS registry names this address the resolver of facet.eth (its namehash)
  for:
  - evidence-2
  - what
- id: url
  call: '0x9ebf72db09cb24c50e9268acfcfdba5169c5c600'
  fn: url()(string)
  is: https://domain-resolver.facet.org/{sender}/{data}.json
  says: the gateway clients are sent to is Facet's
  for:
  - what
- id: team
  source: '0x9ebf72db09cb24c50e9268acfcfdba5169c5c600'
  file: contracts/L1Resolver.sol
  line: 21
  has: /// @author Facet
  says: the verified source names Facet as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-9ebf72db, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: the facet.eth L1Resolver accepts subname gateway answers only on a plain
    ECDSA signature from an approved signer (no ERC-1271); the owner can swap signers with addSigners and removeSigner.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: resolveWithProof (L1Resolver.sol 191-193) accepts only an ECDSA.recover signer in signers; owner-only addSigners/removeSigner can rotate; owner 0x75de\u2026 has no code"
  claims: "07fe81f0f429956d651835b30ef12c7da92e0a92883f8c1bb146c39150bb95b1"
related: []
---

## What happens

This is the ENS resolver of facet.eth. Answers for its subnames come from Facet's gateway and count only if an approved signer signed them with ECDSA. A signer whose account moves to real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x9ebf72db09cb24c50e9268acfcfdba5169c5c600#code) recovers the gateway's signature with ECDSA and reverts unless the address is an approved signer.
- The [ENS registry](https://etherscan.io/address/0x00000000000C2E074eC69A0dFb2997BA6C7d2e1e#readContract) names this address the resolver of facet.eth.

## Reviewer notes

### Mechanism

resolve (L1Resolver.sol 164-174) answers facet.eth itself from rootResolver without a signature and reverts with OffchainLookup for any other name, pointing clients at the stored gateway url. resolveWithProof (191-195) calls SignatureVerifier.verify (SignatureVerifier.sol 29-34), which decodes (result, expires, sig), checks the expiry and recovers the signer with Solady ECDSA.recover (a staticcall to the precompile with all gas). The recovered address must be true in the signers mapping, else InvalidSigner. Under EIP-8151 a signer whose account has real code recovers nothing, so its answers are refused and subname resolution fails for clients. addSigners (107-112) and removeSigner (119-124) are onlyOwner; the owner at the block is an account without code that has sent 250 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: verify uses only ECDSA.recover (SignatureVerifier.sol 32) and resolveWithProof checks only the signers mapping (L1Resolver.sol 193).
- Ruled out: a fixed gas amount: Solady ECDSA.recover forwards gas() to the precompile (ECDSA.sol 74-81).
- Ruled out: upgradeability: the code has no proxy slots or delegatecall; the fix is the owner's addSigners and removeSigner, not an upgrade.
- Ruled out: a lost resolution of facet.eth itself: resolve answers it from rootResolver without a signature (L1Resolver.sol 166-168); only subnames depend on the signature.

### Questions

- Which addresses are approved signers at block 26,438,999? Only the AddedSigners and RemovedSigner logs of this address show them; please give the signer set with a check, and whether any of them already has real code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
