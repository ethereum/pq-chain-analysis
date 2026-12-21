---
id: dzapdiamond-f708e11a-rotate-signer-before-migrating
format: 2
title: DZap fee-signed swaps stop if the fee validator's account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the fee validator key moves to real code; the owner can set a new validator first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf708e11a7c94abde8f6217b13e6fe39c8b9cc0a6'
  name: DZapDiamond
  project: dzap
  code: verified
  code_url: https://etherscan.io/address/0xf708e11a7c94abde8f6217b13e6fe39c8b9cc0a6#code
  copies: 1
  admin: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Set a new fee validator with setFeeValidator before the current validator's account moves to real code.
evidence_level: source
checks:
- id: swapcall
  source: '0x2d69dd366f185deaafb3292683fc3eef95b0e0d2'
  file: contracts/Swap/Facets/SwapFacetV2.sol
  lines:
  - 42
  - 50
  has: LibValidator.handleFeeVerification(
  says: a swap first verifies the fee signature
  for:
  - evidence-1
  - what
- id: stored
  source: '0x2d69dd366f185deaafb3292683fc3eef95b0e0d2'
  file: contracts/Shared/Libraries/LibValidator.sol
  line: 132
  has: address validator = LibGlobalStorage.getFeeValidator();
  says: the expected signer is the fee validator kept in storage
  for:
  - evidence-1
  - what
- id: verify
  source: '0x2d69dd366f185deaafb3292683fc3eef95b0e0d2'
  file: contracts/Shared/Libraries/LibValidator.sol
  line: 148
  has: if (ECDSA.recover(digest, _signature) != _signer) revert UnauthorizedSigner();
  says: the signature is recovered with ECDSA and must equal the validator
  for:
  - evidence-1
  - justification
  - what
- id: deposit
  source: '0x2d69dd366f185deaafb3292683fc3eef95b0e0d2'
  file: contracts/Swap/Facets/SwapFacetV2.sol
  line: 53
  has: LibAsset.deposit(msg.sender, _inputTokens.token, _inputTokens.amount, _inputTokens.permit);
  says: the tokens swapped are the caller's own
  for:
  - whose
- id: validator
  call: '0xf708e11a7c94abde8f6217b13e6fe39c8b9cc0a6'
  fn: getFeeValidator()(address)
  is: '0xd370bd3170d1adfe7d376b4c009dc00f84360efb'
  says: the fee validator at the block
  for:
  - what
- id: valcode
  code: '0xd370bd3170d1adfe7d376b4c009dc00f84360efb'
  is: empty
  says: the validator's account has no code at the block
  for:
  - notes
- id: setter
  source: '0x8ab20647b268561a5b50d492706bb14dbc54702d'
  file: contracts/Shared/Facets/GlobalConfigFacet.sol
  lines:
  - 41
  - 47
  has: gs.feeValidator = _feeValidator;
  says: setFeeValidator replaces the stored fee validator
  for:
  - action
  - evidence-2
  - justification
  - what
- id: guard
  source: '0x8ab20647b268561a5b50d492706bb14dbc54702d'
  file: contracts/Shared/Helpers/AuthorizationGuard.sol
  line: 14
  has: if (msg.sender != LibDiamond.contractOwner()) LibAccess.enforceAccessControl();
  says: the diamond owner, or an address granted access, can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setterfacet
  call: '0xf708e11a7c94abde8f6217b13e6fe39c8b9cc0a6'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xa42ac52c'
  is: '0x8ab20647b268561a5b50d492706bb14dbc54702d'
  says: setFeeValidator is routed to that facet in this diamond
  for:
  - evidence-2
- id: owner
  call: '0xf708e11a7c94abde8f6217b13e6fe39c8b9cc0a6'
  fn: owner()(address)
  is: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
  says: the diamond's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownerlive
  nonce: '0x45679cdf728abdcdfce0f03a8f1d22ba49babc72'
  is: 177
  says: the owner is a live account that has sent transactions
  for:
  - notes
- id: paused
  call: '0xf708e11a7c94abde8f6217b13e6fe39c8b9cc0a6'
  fn: getPaused()(bool)
  is: false
  says: the router is not paused at the block
  for:
  - notes
- id: usetx
  tx: '0x6964663387315332649dbcf776f267df1babe6b2fff1bdf5e76b86b3b7753398'
  to: '0xf708e11a7c94abde8f6217b13e6fe39c8b9cc0a6'
  ok: true
  says: a swap sent to this router succeeded
  for:
  - evidence-3
- id: swaplog
  logs: '0xf708e11a7c94abde8f6217b13e6fe39c8b9cc0a6'
  topic: '0x247ededb7c64e43522ee8e8356d61630dfd566c20710e93ab33d5ae4d8a4ab8a'
  from: 26438666
  to: 26438666
  min: 1
  says: the router logged a completed swap at block 26,438,666
  for:
  - evidence-3
- id: team
  source: '0x2d69dd366f185deaafb3292683fc3eef95b0e0d2'
  file: contracts/Swap/Facets/SwapFacetV2.sol
  line: 19
  has: '@author DZap'
  says: the verified source names DZap as its author
  for:
  - project
- id: plainfacet
  call: '0xf708e11a7c94abde8f6217b13e6fe39c8b9cc0a6'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xbad9a133'
  is: '0xdffd3a88dbf0c2e2fadd5cd61fcb8ae50aeb7b27'
  says: a swap selector of this router runs SwapFacet
  for:
  - what
- id: plainswap
  source: '0xdffd3a88dbf0c2e2fadd5cd61fcb8ae50aeb7b27'
  file: contracts/Swap/Facets/SwapFacet.sol
  lines:
  - 38
  - 43
  has: _executeSwap(_transactionId, msg.sender, _integrator, _swapData, _swapExecutionData, false);
  says: SwapFacet's swap deposits the caller's tokens and swaps with no fee signature
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f708e11a-2, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The DZap diamond: swaps through SwapFacetV2 (selector 0x50d52584) need an ECDSA signature from
    the fee validator kept in the diamond''s storage, an account with no code; the live owner can replace it with
    setFeeValidator. Re-rated from HIGH to INFORMATIONAL (PQ-17, migration notice): fee-signed swaps stop only if
    the validator''s account takes real code, and the owner can rotate it first. The first refuter showed that unsigned
    swaps (selector 0xbad9a133, SwapFacet 0xdffd3a88) stay open, so the author narrowed the card to fee-signed swaps;
    that answer is kept as refute-before-edit.json. The second refuter agrees and notes BridgeFacet 0x8191d009 checks
    the same signature, which the card does not claim either way. Users'' funds.'
- who: "reader-18"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok: SwapFacetV2 recovers the fee signature with ECDSA against the stored validator (LibValidator line 148), the validator has no code, setFeeValidator is routed in the diamond and guarded by the owner, a live account; unsigned swaps through SwapFacet stay open; the project rests on the verified @author line. PQ-17 INFORMATIONAL fits: it breaks only if the validator's account moves to real code, and the owner can rotate it first."
  claims: "e4e84bfe6d027d964f661ab0f3d02132c70fc9a5e71c18bfc0100aa66d79bd60"
related: []
---

## What happens

DZap's router runs swaps that carry a fee signature from a fee validator key kept in its storage, checked with ECDSA. If that key's account moves to real code, those swaps fail until the owner sets a new validator; unsigned swaps keep working, and an EIP-7702 delegation keeps working.

## Evidence

- The [fee-signed swap code](https://etherscan.io/address/0x2d69dd366f185deaafb3292683fc3eef95b0e0d2#code) recovers the fee signature with ECDSA and reverts unless it is the stored validator.
- The [owner](https://etherscan.io/address/0x45679cdf728abdcdfce0f03a8f1d22ba49babc72) can replace the validator with [setFeeValidator](https://etherscan.io/address/0x8ab20647b268561a5b50d492706bb14dbc54702d#code).
- A [swap](https://etherscan.io/tx/0x6964663387315332649dbcf776f267df1babe6b2fff1bdf5e76b86b3b7753398) through this router succeeded shortly before the block.

## Reviewer notes

### Mechanism

The diamond delegates the three swap selectors (0x50d52584, 0x8d44ea24, 0x8de34776) to SwapFacetV2 at 0x2d69dd36. Each swap calls LibValidator.handleFeeVerification, which reads feeValidator from the diamond's global storage (namespace dzap.storage.library.global), builds an EIP-712 digest over the transaction id, user, user nonce, deadline, fee data and swap data, and requires ECDSA.recover(digest, signature) == feeValidator, else reverts UnauthorizedSigner. There is no ERC-1271 path. GlobalConfigFacet (0x8ab20647) setFeeValidator replaces the validator; onlyAuthorized lets the diamond owner, or an address granted the selector through LibAccess, call it. A second swap facet, SwapFacet at 0xdffd3a88 (selector 0xbad9a133 among others), takes the caller's tokens and swaps them with no fee signature, so it is not affected. At the block the validator is 0xd370bd31...0efb, an account with no code and nonce 0 (it signs off chain), the owner is 0x45679cdf...bc72, an account with no code and nonce 177, and the router is not paused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the validator: _verifySignature compares the ECDSA recovery only (LibValidator line 148).
- Ruled out: a gas amount fixed in the code: OpenZeppelin ECDSA.recover uses Solidity's ecrecover, which forwards the gas it needs.
- Ruled out: a dormant or closed path: the router is not paused at the block and a swap through the same selector succeeded at block 26,438,666.
- Ruled out: a key nobody can replace: setFeeValidator is callable by the owner, an account with no code that has sent 177 transactions.
- Ruled out: user signature paths of other facets (gasless swaps and bridges that recover the user's own signature) are separate issues and are not covered by this card.
- Ruled out: that every swap stops: SwapFacet (0xdffd3a88), routed for selector 0xbad9a133, swaps without any fee-validator check (SwapFacet.sol lines 32-44); only the fee-signed swaps of SwapFacetV2 are affected. Bridge facets were not read and the card claims nothing about them.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
