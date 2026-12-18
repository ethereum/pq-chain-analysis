---
id: orbiterresolverv2-486edc2e-rotate-signer-before-migrating
format: 2
title: Resolver's signed answers stop if its signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks when the signer's account takes real code; the owner can replace the key with setSigner first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x486edc2e94926fd50398e2129089648b8b9e3d3a'
  name: OrbiterResolverV2
  code: verified
  code_url: https://etherscan.io/address/0x486edc2e94926fd50398e2129089648b8b9e3d3a#code
  copies: 1
  admin: '0xfa0155caa52113921cf31ccd9b908533f1f1d526'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Call setSigner with a new key before the current signing account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x486edc2e94926fd50398e2129089648b8b9e3d3a'
  file: src/SignatureVerifier.sol
  line: 32
  has: address signer = ECDSA.recover(
  says: the reply's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x486edc2e94926fd50398e2129089648b8b9e3d3a'
  file: src/OrbiterResolverV2.sol
  line: 166
  has: 'require(_signer == signer, "SignatureVerifier: Invalid sigature");'
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: offchain
  source: '0x486edc2e94926fd50398e2129089648b8b9e3d3a'
  file: src/OrbiterResolverV2.sol
  lines:
  - 95
  - 96
  has: return resolveOffchain(name, data);
  says: a contenthash query with no record in this resolver goes to the off-chain lookup
  for:
  - what
- id: setter
  source: '0x486edc2e94926fd50398e2129089648b8b9e3d3a'
  file: src/OrbiterResolverV2.sol
  line: 210
  has: function setSigner(address _signer) external onlyOwner {
  says: the owner can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x486edc2e94926fd50398e2129089648b8b9e3d3a'
  fn: owner()(address)
  is: '0xfa0155caa52113921cf31ccd9b908533f1f1d526'
  says: the owner who can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x486edc2e94926fd50398e2129089648b8b9e3d3a'
  fn: signer()(address)
  is: '0x1fafc6e4105843783cfa75b375ec1b923cc617bc'
  says: the stored signer key
  for:
  - evidence-3
- id: signer-code
  code: '0x1fafc6e4105843783cfa75b375ec1b923cc617bc'
  is: empty
  says: the signer's account has no code at the block
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-486edc2e, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Resolver''s signed answers stop if its signer moves to real code. This ENS resolver answers contenthash
    lookups that have no record stored in it with a reply signed off-chain by one stored key. If that signer''s
    account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace
    the key with setSigner. Call setSigner with a new key before the current signing account moves to real code.
    INFORMATIONAL PQ-17 (confirmed), kept from the old entry. Refuter agree.'
related: []
---

## What happens

This ENS resolver answers contenthash lookups that have no record stored in it with a reply signed off-chain by one stored key. If that signer's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. The owner can replace the key with setSigner.

## Evidence

- [resolveWithProof](https://etherscan.io/address/0x486edc2e94926fd50398e2129089648b8b9e3d3a#code) accepts a reply only if the ECDSA signer it recovers equals the stored signer.
- [setSigner](https://etherscan.io/address/0x486edc2e94926fd50398e2129089648b8b9e3d3a#code) lets the owner replace the key.
- At the block the signer is an [account](https://etherscan.io/address/0x1fafc6e4105843783cfa75b375ec1b923cc617bc) with no code.

## Reviewer notes

### Mechanism

resolve (OrbiterResolverV2.sol, lines 74-111): a contenthash query with no record stored in this resolver goes to resolveOffchain, which reverts with OffchainLookup and the callback resolveWithProof. resolveWithProof (lines 158-168) calls SignatureVerifier.verify, which recovers the signer with OpenZeppelin ECDSA.recover (SignatureVerifier.sol line 32), and requires it to equal the stored signer (line 166). A signer whose account takes real code no longer recovers, so every such reply fails until setSigner (line 210, onlyOwner) installs another key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 or any code-size branch: resolveWithProof and SignatureVerifier.verify (lines 158-168; 29-35) only recover and compare, no second path.
- Ruled out: key unset: signer() is a non-zero account, nonce 0, no code at the block; it has never sent a transaction, so it is presumed live.
- Ruled out: owner unable to act: owner() is an account without code that has sent 3 transactions; setSigner is onlyOwner.
- Ruled out: fixed gas: the recovery is OpenZeppelin ECDSA.recover with no gas amount fixed in the code, so nothing breaks by itself under the change.
- Ruled out: direct path: a contenthash stored in this resolver is answered on chain first (resolve, lines 90-93), and the one call in 90 days is setContenthash (selector 0x304e6ade) with no recovery; this is a way to avoid the signed path for a name, not a replacement for the signer.
- Ruled out: copies: none; the dossier lists no other address with this code and no dependents.
- Ruled out: who relies on it (names resolved here) cannot be read without logs, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
