---
id: zksyncosverifierplonk-433fe66e-plonk-fflonk-verifier
format: 2
title: ZKsync OS PLONK verifier accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Pairing-based BN254 proof check falls to a quantum attacker; ZKsync governance can swap the verifier,
  so MEDIUM.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1'
  name: ZKsyncOSVerifierPlonk
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 5766
  whose: users
  basis: escrow
activity:
  txs_90d: 1597
impact: funds-loss
action: Replace the BN254 wrapper with a hash-based STARK/FRI verifier and repoint the ZKsync OS dual verifier to
  it.
evidence_level: source
checks:
- id: c1
  source: '0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1'
  file: contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol
  line: 394
  has: if iszero(staticcall(gas(), 7, 0, 0x60, dest, 0x40)) {
  says: ecMul precompile used on proof points
  for:
  - what
- id: c2
  source: '0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1'
  file: contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol
  line: 405
  has: if iszero(staticcall(gas(), 6, 0x00, 0x80, dest, 0x40)) {
  says: ecAdd precompile used on proof points
  for:
  - what
- id: c5
  source: '0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1'
  file: contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol
  line: 437
  has: let success := staticcall(gas(), 7, 0, 0x60, 0, 0x40)
  says: ecMul in pointMulAndAddIntoDest
  for:
  - evidence-2
- id: c6
  source: '0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1'
  file: contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol
  line: 441
  has: success := and(success, staticcall(gas(), 6, 0x00, 0x80, dest, 0x40))
  says: ecAdd in pointMulAndAddIntoDest
  for:
  - evidence-2
- id: c7
  source: '0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1'
  file: contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol
  line: 1673
  has: let success := staticcall(gas(), 8, 0, 0x180, 0x00, 0x20)
  says: BN254 pairing precompile decides proof validity
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ret
  source: '0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1'
  file: contracts/state-transition/verifiers/ZKsyncOSVerifierPlonk.sol
  has: finalPairing()
  line: 1703
  says: verification ends with the final pairing check before returning true
  for:
  - evidence-3
  - what
- id: escrow-dual
  call: '0xb6d615084d7a72bf98c2bd35dd6abe824feb2dc7'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 30715's diamond names the ZKsyncOSDualVerifier that routes proofs to this leg.
  for:
  - notes
- id: escrow-leg
  call: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  fn: plonkVerifiers(uint32)(address)
  args:
  - 0
  is: '0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1'
  says: The ZKsyncOSDualVerifier routes proofs of this type to this address.
  for:
  - notes
- id: whose
  source: '0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  file: contracts/bridge/ntv/L1NativeTokenVault.sol
  line: 329
  has: 'l1AssetTracker.handleChainBalanceDecreaseOnL1({_chainId: _chainId, _assetId: _assetId, _amount: _amount});'
  says: a withdrawal from a chain lowers that chain's balance in the shared vault, which holds the chains' bridged user funds
  for:
  - whose
- id: "escrow-release"
  source: '0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  file: contracts/bridge/ntv/L1NativeTokenVault.sol
  lines:
  - 328
  - 329
  has: 'function _handleBridgeFromChain(uint256 _chainId, bytes32 _assetId, uint256 _amount) internal override { l1AssetTracker.handleChainBalanceDecreaseOnL1({_chainId:
    _chainId, _assetId: _assetId, _amount: _amount});'
  says: A withdrawal from a chain is paid by the vault and charged to that chain's balance.
  for: [notes, whose]
- id: "escrow-cap"
  source: '0x27f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  file: contracts/bridge/asset-tracker/AssetTrackerBase.sol
  lines:
  - 123
  - 124
  has: if (chainBalance[_chainId][_assetId] < _amount) { revert InsufficientChainBalance(_chainId, _assetId, _amount);
  says: A withdrawal above the chain's recorded balance reverts.
  for: [notes, whose]
- id: "escrow-verifier-30715"
  call: '0xb6d615084d7a72bf98c2bd35dd6abe824feb2dc7'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 30715's diamond names this verifier.
  for: [notes, whose]
- id: "escrow-verifier-2787"
  call: '0xd366689a90253757f5a7432df805e50ff206d692'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 2787's diamond names this verifier.
  for: [notes, whose]
- id: "escrow-verifier-30716"
  call: '0x2dba7c0321510f9561d86813d261fa2f74f6d586'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 30716's diamond names this verifier.
  for: [notes, whose]
- id: "escrow-verifier-88629869"
  call: '0x3e14850bc5e34be2e02898c9dd9a53bf4dc20d72'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 88629869's diamond names this verifier.
  for: [notes, whose]
- id: "escrow-eth-30715"
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 30715
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '400000000000000'
  says: Chain 30715's ETH balance in the vault, in wei.
  for: [notes, whose]
- id: "escrow-eth-2787"
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2787
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '2495928746857464351'
  says: Chain 2787's ETH balance in the vault, in wei.
  for: [notes, whose]
- id: "escrow-usdc-2787"
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2787
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '159700141'
  says: Chain 2787's USDC balance in the vault, in raw token units.
  for: [notes, whose]
- id: "escrow-usdt-2787"
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2787
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '19236340'
  says: Chain 2787's USDT balance in the vault, in raw token units.
  for: [notes, whose]
- id: "escrow-eth-30716"
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 30716
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '177920796489784907'
  says: Chain 30716's ETH balance in the vault, in wei.
  for: [notes, whose]
- id: "escrow-dai-30716"
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 30716
  - '0x28d79ad6f1eceadaec9fa58f9ab505ada95eecf66d29bc404034e9646efd3a84'
  is: '1650000000000000000'
  says: Chain 30716's DAI balance in the vault, in raw token units.
  for: [notes, whose]
- id: "escrow-usdc-30716"
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 30716
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '270000'
  says: Chain 30716's USDC balance in the vault, in raw token units.
  for: [notes, whose]
- id: "escrow-usdt-30716"
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 30716
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '1000000'
  says: Chain 30716's USDT balance in the vault, in raw token units.
  for: [notes, whose]
- id: "escrow-eth-88629869"
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 88629869
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '560635653162710'
  says: Chain 88629869's ETH balance in the vault, in wei.
  for: [notes, whose]
- id: "escrow-usdt-88629869"
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 88629869
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '100000'
  says: Chain 88629869's USDT balance in the vault, in raw token units.
  for: [notes, whose]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review06 (Claude), 2026-11-17 review
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: escrow-dual/escrow-leg: a live chain's getVerifier names the DualVerifier whose leg getter is this address; $0 held is right, its escrow counts once on that DualVerifier's card"
  claims: "c5b4229e4c22ed69e57bbc30da51e5e5394ffd93a0b03d607a72ccd2d19fce9a"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: a withdrawal from a chain lowers that chain's balance in the shared vault, which holds the chains' bridged user funds, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "13fdec0a80a866d2dd3c4c270ef956411940d7c2b3245210452db6aa6f772879"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The chains that name the dual verifier over this leg have $5,766 recorded in the vault, by the balance checks; the vault refuses more than a chain's recorded balance."
  claims: "3cc667d2778a462acdcdc3e8cdae909008af9375c5448853167a216740a20598"
related: []
---

## What happens

This contract verifies PLONK proofs for ZKsync OS chain batches using BN254 curve precompiles and a final pairing check. A quantum attacker who recovers the setup trapdoor can make a false batch proof pass this pairing check.

## Evidence

- [finalPairing](https://etherscan.io/address/0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1#code) calls the BN254 pairing precompile and reverts if the pairing fails.
- [pointMulAndAddIntoDest](https://etherscan.io/address/0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1#code) combines proof points with ecMul and ecAdd.
- [The verifier](https://etherscan.io/address/0x433fe66eeb710a6a0f5c70d4cd2a815a078002b1#code) returns true once the final pairing step passes.

## Reviewer notes

### Mechanism

ZKsyncOSDualVerifier routes type-2 proofs to plonkVerifiers[version], which is this contract for versions 0 and 6. Here, loadProof, initializeTranscript, verifyQuotientEvaluation, prepareQueries and prepareAggregatedCommitment run first (lines 1688-1700). They combine commitments with ecMul (precompile 7, lines 394 and 437) and ecAdd (precompile 6, lines 405, 416, 427 and 441). finalPairing then checks e(P, G2_0)·e(X, G2_1) through precompile 8 (line 1673), and the contract returns true (lines 1705-1706). Soundness depends on the KZG setup trapdoor staying unknown. Shor's algorithm recovers it from the public SRS points, so a forged proof passes and the batch's L2→L1 logs authorise withdrawals from the shared vault.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Contract is not upgradeable; no admin slot read.
- Ruled out: Contract itself holds no funds.
- Value: proofs reach this leg through ZKsyncOSDualVerifier 0xda5e793b. A forged proof releases what the shared vault records for the chains that name it: $5,766 at the block over chains 2787, 30715, 30716 and 88629869, as on that verifier's card. Don't add the two up.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: value kept at $0: the escrow this leg guards is counted on its DualVerifier's card.
- 2026-12-13: whose: users (task #2283).
- 2026-12-25: value 0 (held) to 5,766 (escrow): what a forgery releases elsewhere, for #5321. MEDIUM kept.
