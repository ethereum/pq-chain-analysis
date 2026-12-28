---
id: lifidiamond-1231deb6-signer-upgrade-only
format: 2
title: LI.FI diamond refuses signed quotes once its backend key takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, bridge users lose the quoted route and can''t make it vouch; only an upgrade replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  name: LiFiDiamond
  project: lifi
  code: verified
  code_url: https://etherscan.io/address/0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae#code
  copies: 1
  admin: '0x55117eccc867db72aeb25f728ccf57c3c3b4faee'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Cut in facets built with a new backend key before moving the backend key's account to real code.
evidence_level: source
checks:
- id: near-cmp
  source: '0x8f00e690a45e75d7a1a765163829ad33244a1c33'
  file: src/Facets/NEARIntentsFacet.sol
  line: 329
  has: if (recoveredSigner != BACKEND_SIGNER) {
  says: NEARIntentsFacet compares the ECDSA-recovered signer with its backend key
  for:
  - evidence-1
  - what
  - whose
- id: near-key
  bytecode: '0x8f00e690a45e75d7a1a765163829ad33244a1c33'
  has: 7f000000000000000000000000af4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5
  says: NEARIntentsFacet's code holds the backend key 0xaf4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5 as an immutable
  for:
  - what
- id: near-route
  call: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x4698f032'
  is: '0x8f00e690a45e75d7a1a765163829ad33244a1c33'
  says: the diamond routes NEARIntentsFacet's function 0x4698f032 to it at the block
  for:
  - what
- id: across-cmp
  source: '0x2beef67989a236e9ca97e8f731050bf7e8039e90'
  file: src/Facets/AcrossV4SwapFacet.sol
  line: 308
  has: if (recoveredSigner != BACKEND_SIGNER) {
  says: AcrossV4SwapFacet compares the ECDSA-recovered signer with its backend key
  for:
  - what
- id: across-key
  bytecode: '0x2beef67989a236e9ca97e8f731050bf7e8039e90'
  has: 7f000000000000000000000000af4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5
  says: AcrossV4SwapFacet's code holds the backend key 0xaf4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5 as an immutable
  for:
  - what
- id: across-route
  call: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x6a90d66e'
  is: '0x2beef67989a236e9ca97e8f731050bf7e8039e90'
  says: the diamond routes AcrossV4SwapFacet's function 0x6a90d66e to it at the block
  for:
  - what
- id: symb-cmp
  source: '0xa0353221443ca4e2e6a040f30a57b47f5a6d479d'
  file: src/Facets/SymbiosisFacet.sol
  line: 473
  has: if (ECDSA.recover(digest, _symbiosisData.signature) != backendSigner)
  says: SymbiosisFacet compares the ECDSA-recovered signer with its backend key
  for:
  - what
- id: symb-key
  bytecode: '0xa0353221443ca4e2e6a040f30a57b47f5a6d479d'
  has: 7f000000000000000000000000af4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5
  says: SymbiosisFacet's code holds the backend key 0xaf4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5 as an immutable
  for:
  - what
- id: symb-route
  call: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xe23b7a08'
  is: '0xa0353221443ca4e2e6a040f30a57b47f5a6d479d'
  says: the diamond routes SymbiosisFacet's function 0xe23b7a08 to it at the block
  for:
  - what
- id: layer-cmp
  source: '0x04e051d8e3627a79785f8e210b1d61a877aa737a'
  file: src/Facets/LayerSwapFacet.sol
  line: 267
  has: if (recoveredSigner != BACKEND_SIGNER) {
  says: LayerSwapFacet compares the ECDSA-recovered signer with its backend key
  for:
  - what
- id: layer-key
  bytecode: '0x04e051d8e3627a79785f8e210b1d61a877aa737a'
  has: 7f000000000000000000000000af4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5
  says: LayerSwapFacet's code holds the backend key 0xaf4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5 as an immutable
  for:
  - what
- id: layer-route
  call: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xb48fae2f'
  is: '0x04e051d8e3627a79785f8e210b1d61a877aa737a'
  says: the diamond routes LayerSwapFacet's function 0xb48fae2f to it at the block
  for:
  - what
- id: unit-cmp
  source: '0x989a7efabb9be76ac3424b940862d9cf55334873'
  file: src/Facets/UnitFacet.sol
  line: 206
  has: if (recoveredSigner != BACKEND_SIGNER) {
  says: UnitFacet compares the ECDSA-recovered signer with its backend key
  for:
  - what
- id: unit-key
  bytecode: '0x989a7efabb9be76ac3424b940862d9cf55334873'
  has: 7f000000000000000000000000af4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5
  says: UnitFacet's code holds the backend key 0xaf4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5 as an immutable
  for:
  - what
- id: unit-route
  call: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x64261d58'
  is: '0x989a7efabb9be76ac3424b940862d9cf55334873'
  says: the diamond routes UnitFacet's function 0x64261d58 to it at the block
  for:
  - what
- id: eco-cmp
  source: '0x1221db5424dc22df9f426ec38a4f31950f6a5600'
  file: src/Facets/EcoFacet.sol
  line: 457
  has: if (recoveredSigner != BACKEND_SIGNER) {
  says: EcoFacet compares the ECDSA-recovered signer with its backend key
  for:
  - what
- id: eco-key
  bytecode: '0x1221db5424dc22df9f426ec38a4f31950f6a5600'
  has: 7f000000000000000000000000af4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5
  says: EcoFacet's code holds the backend key 0xaf4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5 as an immutable
  for:
  - what
- id: eco-route
  call: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x0ff754ea'
  is: '0x1221db5424dc22df9f426ec38a4f31950f6a5600'
  says: the diamond routes EcoFacet's function 0x0ff754ea to it at the block
  for:
  - what
- id: near-recover
  source: '0x8f00e690a45e75d7a1a765163829ad33244a1c33'
  file: src/Facets/NEARIntentsFacet.sol
  line: 327
  has: address recoveredSigner = ECDSA.recover(digest, _nearData.signature);
  says: the quote signature is recovered with ECDSA only
  for:
  - evidence-1
  - what
- id: near-imm
  source: '0x8f00e690a45e75d7a1a765163829ad33244a1c33'
  file: src/Facets/NEARIntentsFacet.sol
  line: 39
  has: address internal immutable BACKEND_SIGNER;
  says: the backend key is an immutable of the facet
  for:
  - evidence-1
  - justification
  - what
- id: near-ctor
  source: '0x8f00e690a45e75d7a1a765163829ad33244a1c33'
  file: src/Facets/NEARIntentsFacet.sol
  line: 126
  has: BACKEND_SIGNER = _backendSigner;
  says: the key is set once, in the constructor
  for:
  - action
  - what
- id: near-deposit
  source: '0x8f00e690a45e75d7a1a765163829ad33244a1c33'
  file: src/Facets/NEARIntentsFacet.sol
  lines:
  - 190
  - 192
  has: LibAsset.depositAsset(
  says: after the signature check the user's deposit is taken and bridged
  for:
  - whose
- id: gas-all
  source: '0x8f00e690a45e75d7a1a765163829ad33244a1c33'
  file: lib/solady/src/utils/ECDSA.sol
  line: 63
  has: gas(), // Amount of gas left for the transaction.
  says: the recovery forwards all remaining gas, no fixed amount
  for:
  - notes
- id: fallback
  source: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  file: src/LiFiDiamond.sol
  line: 50
  has: let result := delegatecall(gas(), facet, 0, calldatasize(), 0, 0)
  says: facet code runs inside the diamond by delegatecall
  for:
  - what
- id: key-empty
  code: '0xaf4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5'
  is: empty
  says: the backend key's account has no code at the block
  for:
  - justification
  - what
- id: cut-route
  call: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  fn: facetAddress(bytes4)(address)
  args:
  - '0x1f931c1c'
  is: '0xf7993a8df974ad022647e63402d6315137c58abf'
  says: diamondCut is routed to DiamondCutFacet
  for:
  - action
  - evidence-2
- id: cut-owner
  source: '0xf7993a8df974ad022647e63402d6315137c58abf'
  file: src/Facets/DiamondCutFacet.sol
  lines:
  - 14
  - 21
  has: LibDiamond.enforceIsContractOwner();
  says: only the diamond's owner can cut facets in or out
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  fn: owner()(address)
  is: '0x55117eccc867db72aeb25f728ccf57c3c3b4faee'
  says: the diamond's owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: tl-name
  source: '0x55117eccc867db72aeb25f728ccf57c3c3b4faee'
  file: src/Security/LiFiTimelockController.sol
  line: 18
  has: contract LiFiTimelockController is TimelockController {
  says: the owner is LI.FI's timelock controller
  for:
  - action
  - evidence-2
- id: tl-delay
  call: '0x55117eccc867db72aeb25f728ccf57c3c3b4faee'
  fn: getMinDelay()(uint256)
  is: '10800'
  says: the timelock's minimum delay is three hours
  for:
  - evidence-2
  - what
- id: tl-diamond
  call: '0x55117eccc867db72aeb25f728ccf57c3c3b4faee'
  fn: diamond()(address)
  is: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  says: the timelock names this diamond
  for:
  - notes
- id: symb-gate
  source: '0xa0353221443ca4e2e6a040f30a57b47f5a6d479d'
  file: src/Facets/SymbiosisFacet.sol
  lines:
  - 194
  - 195
  has: if (_symbiosisData.viaOnchainSwapV3)
  says: Symbiosis verifies the backend signature only on its OnchainSwapV3 path
  for:
  - what
- id: symb-metarouter
  source: '0xa0353221443ca4e2e6a040f30a57b47f5a6d479d'
  file: src/Facets/SymbiosisFacet.sol
  line: 289
  has: _startBridgeViaMetaRouter(_bridgeData, _symbiosisData);
  says: otherwise it bridges through the MetaRouter without a backend signature
  for:
  - notes
- id: across-gate
  source: '0x2beef67989a236e9ca97e8f731050bf7e8039e90'
  file: src/Facets/AcrossV4SwapFacet.sol
  lines:
  - 279
  - 284
  has: return;
  says: AcrossV4Swap skips the signature for targets other than SpokePool and SpokePoolPeriphery
  for:
  - what
- id: across-plain-route
  call: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  fn: facetAddress(bytes4)(address)
  args:
  - '0xa1f1ce43'
  is: '0xad3f1634a917924cbb54a0f76e43ca035d2b6bcd'
  says: startBridgeTokensViaAcrossV4 is routed to AcrossFacetV4
  for:
  - notes
- id: across-plain-nosig
  source: '0xad3f1634a917924cbb54a0f76e43ca035d2b6bcd'
  file: src/Facets/AcrossFacetV4.sol
  lines:
  - 96
  - 112
  has: LibAsset.depositAsset(
  says: AcrossFacetV4 deposits and bridges with no signature check
  for:
  - notes
- id: near-all
  source: '0x8f00e690a45e75d7a1a765163829ad33244a1c33'
  file: src/Facets/NEARIntentsFacet.sol
  lines:
  - 190
  - 192
  has: _verifySignature(_bridgeData, _nearData);
  says: NEAR verifies before the deposit on every call
  for:
  - what
- id: layer-all
  source: '0x04e051d8e3627a79785f8e210b1d61a877aa737a'
  file: src/Facets/LayerSwapFacet.sol
  line: 113
  has: _verifySignature(_bridgeData, _layerSwapData);
  says: LayerSwap verifies on every call
  for:
  - what
- id: unit-all
  source: '0x989a7efabb9be76ac3424b940862d9cf55334873'
  file: src/Facets/UnitFacet.sol
  line: 98
  has: _verifySignature(_bridgeData, _unitData);
  says: Unit verifies on every call
  for:
  - what
- id: eco-all
  source: '0x1221db5424dc22df9f426ec38a4f31950f6a5600'
  file: src/Facets/EcoFacet.sol
  line: 153
  has: _verifySignature(_bridgeData, _ecoData);
  says: Eco verifies on every call
  for:
  - what
- id: backend-nonce
  nonce: '0xaf4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5'
  is: 0
  says: the backend signer has sent no transactions
  for: [notes]
- id: team
  source: '0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae'
  file: src/LiFiDiamond.sol
  line: 8
  has: contract LiFiDiamond {
  says: the verified source is the LI.FI diamond
  for:
  - notes
- id: team-line
  source: "0x1231deb6f5749ef6ce6943a275a1d3e7486f4eae"
  file: src/LiFiDiamond.sol
  line: 8
  has: "contract LiFiDiamond {"
  says: the verified source names the diamond LiFi
  for: [project]
- id: "who-sends"
  source: "0x8f00e690a45e75d7a1a765163829ad33244a1c33"
  file: "src/Facets/NEARIntentsFacet.sol"
  line: 177
  has: "function startBridgeTokensViaNEARIntents("
  says: "startBridgeTokensViaNEARIntents doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1231deb6, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1: only NEARIntents, LayerSwap, Unit and Eco require the backend signature on every call;
    SymbiosisFacet requires it only for its OnchainSwapV3 (Bitcoin) path and AcrossV4SwapFacet only for its SpokePool/SpokePoolPeriphery
    targets, while Symbiosis MetaRouter, Across sponsored targets and plain Across (AcrossFacetV4) bridging need
    no backend signature and keep working; the card should say so. (the card was edited after this answer)'
- who: reader-10, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The LI.FI diamond (added in #441 for the EIP-8151 effect; its PQ-4 quantum card is a different
    pattern): six routed facets compare an ECDSA quote signer with one backend key immutable in their code (no code,
    nonce 0, presumed live), no ERC-1271 path; only the owner, LiFiTimelockController with a three-hour delay, can
    cut in facets with a new key. Re-rated HIGH (the row''s placeholder) to INFORMATIONAL, PQ-17 (a migration notice).
    The refuter agreed with the rest but showed that only four facets check on every call (NEAR Intents, LayerSwap,
    Unit, Eco) while Symbiosis and Across V4 swaps check on some paths only, and plain Across bridging takes no
    signature; I narrowed the first sentence with its source checks and resubmitted. A candidate: the timelock''s
    role holders are an open question.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Six routed facets compare ECDSA recovery with the immutable key 0xaf4b7a83 (code empty); only the owner timelock (3h delay) can cut new facets; all checks re-ran ok"
  claims: "03c96c689f2500a0c01f0b28b66eb3668e2e6db5b4fa34fcd45faf588ddf787c"
- who: "skylenet:T-01a25ad7-9948-701d-aed5-6bc66b39c13b, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Six routed facets enforce ECDSA recovery against one immutable backend key; pinned reads show its account is empty and the owner timelock can replace facets with a 10,800-second delay."
  claims: "e80fa69679099550a560a59e2132cbe61d320c938a78de145a38cb45251194f1"
- who: "casparschwa:T-01a25b63-273c-7793-9e05-22f0d9d9bfee, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every source check runs ok and the node checks are left to CI; the team line holds: Team: LI.FI's own repository lists this address as LiFiDiamond (lifinance/contracts, deployments/mainnet.json line 7"
  claims: "b989c5fd12efa3b3e9e8f89fc1debbcaee4818e25c1442c900720e4c9b38e0bb"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the diamond delegatecalls a facet by selector and six facets check a backend ECDSA quote; the verified source names the diamond LiFi, which backs the project"
  claims: "4e62a500695adc9429a564dc67eac39042f9caab9d6a1b05bf3be2e0159cc405"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "8f2b0d030f50089069be8792805cbd77b77c00a28c1feaea8b250a98f38218d9"
related: []
---

## What happens

Four LI.FI routes (NEAR Intents, LayerSwap, Unit, Eco) and some Symbiosis and Across V4 swaps need a quote signed with ECDSA by one backend key fixed in their code. If its account takes real code, those quotes fail until the owner's timelock cuts in new facets; users can't make it vouch.

## Evidence

- [NEARIntentsFacet](https://etherscan.io/address/0x8f00e690a45e75d7a1a765163829ad33244a1c33#code) recovers the quote signer with ECDSA and reverts unless it equals the immutable BACKEND_SIGNER.
- [DiamondCutFacet](https://etherscan.io/address/0xf7993a8df974ad022647e63402d6315137c58abf#code) lets only the owner, a timelock with a three-hour delay, replace facets.

## Reviewer notes

### Mechanism

The diamond's fallback delegatecalls the facet that facetAddress names for the selector. At block 26,438,999 six routed facets check a backend EIP-712 quote: NEARIntentsFacet 0x8f00e690 (_verifySignature, lines 297-332), AcrossV4SwapFacet 0x2beef679 (only for SpokePool and SpokePoolPeriphery targets, lines 274-311), SymbiosisFacet 0xa0353221 (OnchainSwapV3 path, lines 445-475), LayerSwapFacet 0x04e051d8, UnitFacet 0x989a7efa and EcoFacet 0x1221db54. Each recovers with Solady ECDSA (recover or recoverCalldata, forwarding all gas) and reverts InvalidSignature unless the result equals an immutable set in the constructor; every one of the six runtimes embeds the same key 0xaf4b7a83591a6c4c8b9d1341c3f08bbc3b800fc5, an account with no code and nonce 0 at the block (an off-chain signing key). No ERC-1271 path exists. The only way to change the key is a diamondCut (DiamondCutFacet, enforceIsContractOwner) by the owner, LiFiTimelockController 0x55117ecc (min delay 10,800 s), which schedules by PROPOSER_ROLE. Amended text: bridge users need the key's signature and lose the quoted route when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: each facet compares the ECDSA result directly with the immutable and reverts otherwise.
- Ruled out: a fixed gas amount: Solady's recover passes gas() to the precompile, so nothing fails with nobody migrating; the extra recovery cost lands only on the sender's gas limit, and no replay was available here.
- Ruled out: a direct path for the same act: the routes take no msg.sender bypass of the backend check; other bridge facets of the diamond and Across's and Symbiosis's other paths need no backend quote, but they are different routes.
- Ruled out: the key unset or already code: the key is non-zero (constructor rejects zero) and its account is empty at the block.
- Ruled out: the existing card on this diamond is the quantum-exposure of the same quotes (forgery), a separate root issue.
- Team: LI.FI's own repository lists this address as LiFiDiamond (lifinance/contracts, deployments/mainnet.json line 7 at 37580be6).
- The timelock 0x5511…faee (its RoleGranted logs, from block 22,729,872): the 3-signature Safe 0xe3c8…f357 holds PROPOSER_ROLE, and EXECUTOR_ROLE is open to anyone. So the upgrade path has a live holder.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: team name checked for #582.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
