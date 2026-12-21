---
id: lifidiamond-8fe04acc-signer-upgrade-only
format: 2
title: Delora diamond refuses NEAR Intents quotes once its backend key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only when the backend key's account moves to real code; the owner can cut in a facet with
  a new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8fe04accd609b7aa08a03ef7cfa2b04e2a1a5d3d'
  name: LiFiDiamond
  project: delora
  code: verified
  code_url: https://etherscan.io/address/0x8fe04accd609b7aa08a03ef7cfa2b04e2a1a5d3d#code
  copies: 1
  upgradeable: 'yes'
  admin: '0xbeb8a2ad78e6ed6d61ab299a4a64180547bcae4f'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Cut in a NEAR Intents facet built with a new backend key before moving the backend key's account to real
  code.
evidence_level: source
checks:
- id: route-start
  call: '0x8fe04accd609b7aa08a03ef7cfa2b04e2a1a5d3d'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x5cf8113b'
  is: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  says: the diamond routes startBridgeTokensViaNEARIntents to NEARIntentsFacet at the block
  for:
  - evidence-1
  - what
- id: route-swap
  call: '0x8fe04accd609b7aa08a03ef7cfa2b04e2a1a5d3d'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x3110c7b9'
  is: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  says: the diamond routes swapAndStartBridgeTokensViaNEARIntents to NEARIntentsFacet at the block
  for:
  - what
- id: fallback
  source: '0x8fe04accd609b7aa08a03ef7cfa2b04e2a1a5d3d'
  file: src/LiFiDiamond.sol
  line: 50
  has: let result := delegatecall(gas(), facet, 0, calldatasize(), 0, 0)
  says: facet code runs inside the diamond by delegatecall
  for:
  - what
- id: verify-first
  source: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  file: src/Facets/NEARIntentsFacet.sol
  lines:
  - 163
  - 167
  has: _verifySignature(_bridgeData, _nearData);
  says: startBridgeTokensViaNEARIntents verifies the quote before taking the deposit
  for:
  - what
  - whose
- id: swap-verify-first
  source: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  file: src/Facets/NEARIntentsFacet.sol
  lines:
  - 189
  - 191
  has: _verifySignature(_bridgeData, _nearData);
  says: swapAndStartBridgeTokensViaNEARIntents verifies the quote before the deposit and swap
  for:
  - what
- id: deposit
  source: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  file: src/Facets/NEARIntentsFacet.sol
  lines:
  - 164
  - 167
  has: TokenHelper.depositToken(
  says: the route takes the caller's own tokens after the check
  for:
  - whose
- id: recover
  source: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  file: src/Facets/NEARIntentsFacet.sol
  line: 296
  has: address recoveredSigner = ECDSA.recover(digest, _nearData.signature);
  says: the quote signer is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  file: src/Facets/NEARIntentsFacet.sol
  lines:
  - 298
  - 300
  has: if (recoveredSigner != BACKEND_SIGNER) {
  says: the facet reverts unless the recovered signer equals the backend key
  for:
  - evidence-1
  - justification
  - what
- id: imm
  source: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  file: src/Facets/NEARIntentsFacet.sol
  line: 40
  has: address internal immutable BACKEND_SIGNER;
  says: the backend key is an immutable of the facet
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  file: src/Facets/NEARIntentsFacet.sol
  lines:
  - 106
  - 111
  has: BACKEND_SIGNER = _backendSigner;
  says: the key is set once, in the constructor
  for:
  - action
- id: key-imm
  bytecode: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  has: 7f000000000000000000000000386f0932f95ad19e2db7a9bd78c510448464748e
  says: the facet's code holds the backend key 0x386f0932f95ad19e2db7a9bd78c510448464748e
  for:
  - justification
  - what
- id: key-code
  code: '0x386f0932f95ad19e2db7a9bd78c510448464748e'
  is: empty
  says: the backend key's account has no code at the block
  for:
  - justification
  - what
- id: key-nonce
  nonce: '0x386f0932f95ad19e2db7a9bd78c510448464748e'
  is: 0
  says: the backend key's account has sent no transaction, an off-chain signing key
  for:
  - notes
- id: cut-route
  call: '0x8fe04accd609b7aa08a03ef7cfa2b04e2a1a5d3d'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0x04a203e581af223c35cb0db8ca4723f0dfed2aa3'
  says: diamondCut is routed to DiamondCutFacet
  for:
  - action
  - evidence-2
  - upgradeable
  - what
- id: cut-owner
  source: '0x04a203e581af223c35cb0db8ca4723f0dfed2aa3'
  file: src/Facets/DiamondCutFacet.sol
  lines:
  - 19
  - 26
  has: LibDiamond.enforceIsContractOwner();
  says: only the diamond's owner can cut facets in or out
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: owner
  call: '0x8fe04accd609b7aa08a03ef7cfa2b04e2a1a5d3d'
  fn: owner()(address)
  is: '0xbeb8a2ad78e6ed6d61ab299a4a64180547bcae4f'
  says: the diamond's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - upgradeable
  - what
- id: owner-eoa
  code: '0xbeb8a2ad78e6ed6d61ab299a4a64180547bcae4f'
  is: empty
  says: the owner is an account with no code
  for:
  - action
- id: owner-live
  nonce: '0xbeb8a2ad78e6ed6d61ab299a4a64180547bcae4f'
  min: 100
  says: the owner has sent over a hundred transactions, a live key
  for:
  - action
- id: team
  source: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  file: src/Facets/NEARIntentsFacet.sol
  line: 2
  has: Modifications © 2025 Delora
  says: the verified facet source names Delora as its maintainer
  for:
  - project
- id: team-ns
  source: '0x550b3e858066461c3a2aaf9e9b8696b84345845c'
  file: src/Facets/NEARIntentsFacet.sol
  line: 33
  has: com.delora.facets.nearintents
  says: the facet's storage namespace is Delora's
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-8fe04acc, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-22, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Delora LiFiDiamond: its NEAR Intents route (NEARIntentsFacet 0x550b3e85) accepts a deposit only
    with a quote signed by the immutable backend key 0x386f0932 (no code, nonce 0), ECDSA, all gas, no ERC-1271;
    only the owner 0xbeb8a2ad (live) can cut in a new facet. Moved from fixed-signer to signer-upgrade-only, PQ-17,
    INFORMATIONAL; project delora backed by the facet''s verified source line. Row added in review from the facet''s
    removal. Refuter agreed; no correction by the reader.'
- who: "reader-22"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delora LiFiDiamond: its NEAR Intents route (NEARIntentsFacet 0x550b3e85) accepts a deposit only with a quote signed by the immutable backend key 0x386f0932 (no code, nonce 0), ECDSA, all gas, no ER..."
  claims: "b797894dec4bd44b1a70dce0f37331f45773a4f175bcefe643504289012287bf"
related: []
---

## What happens

The diamond's NEAR Intents route takes a user's deposit only with a quote signed by one backend key, fixed in the facet's code and checked with ECDSA. If that key's account takes real code, every quote fails; an EIP-7702 delegation keeps working. Only the owner can fix it, by cutting in a new facet.

## Evidence

- [NEARIntentsFacet](https://etherscan.io/address/0x550b3e858066461c3a2aaf9e9b8696b84345845c#code) recovers the quote signer with ECDSA and reverts unless it equals the immutable BACKEND_SIGNER.
- [DiamondCutFacet](https://etherscan.io/address/0x04a203e581af223c35cb0db8ca4723f0dfed2aa3#code) lets only the diamond's owner replace facets.

## Reviewer notes

### Mechanism

The diamond's fallback delegatecalls the facet that its selector table names. At block 26,438,999 facetAddress returns NEARIntentsFacet 0x550b3e85 for startBridgeTokensViaNEARIntents, swapAndStartBridgeTokensViaNEARIntents and isQuoteConsumed. Both bridge entries call _verifySignature before taking the deposit (lines 163-164, 189-191). _verifySignature (lines 269-301) builds an EIP-712 digest whose domain names address(this), the diamond, recovers it with Solady ECDSA.recover and reverts InvalidSignature unless the result equals BACKEND_SIGNER, an immutable set once in the constructor (lines 40, 106-111). The runtime embeds 0x386f0932f95ad19e2db7a9bd78c510448464748e, an account with no code and nonce 0 at the block, so an off-chain signing key, presumed live. No ERC-1271 or code-size branch exists. The key can change only by a diamondCut that replaces the facet; DiamondCutFacet 0x04a203e5 calls LibDiamond.enforceIsContractOwner, and the owner at the block is 0xbeb8a2ad78e6ed6d61ab299a4a64180547bcae4f, an account with no code and nonce 124.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key stored in storage with a setter: BACKEND_SIGNER is an immutable written only in the constructor (lines 40, 106-111), so fixed-signer would say no fix exists, but the owner can replace the whole facet through diamondCut: a code upgrade, hence signer-upgrade-only.
- Ruled out: an ERC-1271 path or a direct path that skips the quote: both bridge entries call _verifySignature before the deposit and compare the ECDSA result directly with the immutable (lines 163, 189, 296-300).
- Ruled out: a fixed gas amount: Solady ECDSA.recover forwards all remaining gas to the precompile, so nothing fails with nobody migrating.
- Ruled out: the key unset or already real code: the constructor rejects the zero address, and the key's account is empty with nonce 0 at the block.
- Ruled out: the facet address itself: its own row was removed as not in use alone; this diamond is the address users call.
- Ruled out: other facets with the same key: of the 41 facets the diamond lists at the block, only NEARIntentsFacet's runtime contains 0x386f0932f95ad19e2db7a9bd78c510448464748e; other facets' own keys, if any, were not judged here.
- Ruled out: a dead owner: the owner is an account with no code that has sent 124 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
