---
id: verifier-db330072-plonk-fflonk-verifier
format: 2
title: ZKsync legacy PLONK Verifier accepts BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: BN254 PLONK proofs are forgeable with the setup trapdoor; ZKsync governance can repoint chains to
  a new verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb3300726556afa413a11af474a8cfda4d7fc5a5'
  name: Verifier
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0xdb3300726556afa413a11af474a8cfda4d7fc5a5#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 10002
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Repoint chains to a verifier of the hash-based proof, replacing the BN254 wrapper, via a protocol upgrade.
evidence_level: source
checks:
- id: c1
  source: '0xdb3300726556afa413a11af474a8cfda4d7fc5a5'
  file: contracts/state-transition/Verifier.sol
  line: 394
  has: if iszero(staticcall(gas(), 7, 0, 0x60, dest, 0x40)) {
  says: Proof points are multiplied with the BN254 ecMul precompile.
  for:
  - what
- id: c2
  source: '0xdb3300726556afa413a11af474a8cfda4d7fc5a5'
  file: contracts/state-transition/Verifier.sol
  line: 405
  has: if iszero(staticcall(gas(), 6, 0x00, 0x80, dest, 0x40)) {
  says: Proof points are added with the BN254 ecAdd precompile.
  for:
  - what
- id: c5
  source: '0xdb3300726556afa413a11af474a8cfda4d7fc5a5'
  file: contracts/state-transition/Verifier.sol
  line: 437
  has: let success := staticcall(gas(), 7, 0, 0x60, 0, 0x40)
  says: pointMulAndAddIntoDest calls ecMul.
  for:
  - evidence-2
- id: c6
  source: '0xdb3300726556afa413a11af474a8cfda4d7fc5a5'
  file: contracts/state-transition/Verifier.sol
  line: 441
  has: success := and(success, staticcall(gas(), 6, 0x00, 0x80, dest, 0x40))
  says: pointMulAndAddIntoDest calls ecAdd.
  for:
  - evidence-2
- id: c7
  source: '0xdb3300726556afa413a11af474a8cfda4d7fc5a5'
  file: contracts/state-transition/Verifier.sol
  line: 1673
  has: let success := staticcall(gas(), 8, 0, 0x180, 0x00, 0x20)
  says: finalPairing calls the BN254 pairing precompile.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c-fail
  source: '0xdb3300726556afa413a11af474a8cfda4d7fc5a5'
  file: contracts/state-transition/Verifier.sol
  has: 'revertWithMessage(29, "finalPairing: pairing failure")'
  line: 1678
  says: the line or bytes the card cites
  for:
  - evidence-1
- id: c-true
  source: '0xdb3300726556afa413a11af474a8cfda4d7fc5a5'
  file: contracts/state-transition/Verifier.sol
  has: mstore(0, true)
  line: 1705
  says: the line or bytes the card cites
  for:
  - evidence-3
  - what
- id: escrow-router
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: assetRouter()(address)
  is: '0x8829ad80e425c646dab305381ff105169feece56'
  says: The Bridgehub's asset router, which pays out withdrawals from its chains.
  for:
  - notes
- id: escrow-ntv
  call: '0x8829ad80e425c646dab305381ff105169feece56'
  fn: nativeTokenVault()(address)
  is: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  says: The router's native token vault, which holds the chains' bridged ETH and tokens.
  for:
  - notes
- id: escrow-tracker
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: l1AssetTracker()(address)
  is: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  says: The vault's asset tracker, which keeps each chain's balance.
  for:
  - notes
- id: escrow-ntv-impl
  storage: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000005418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  says: The vault runs this implementation.
  for:
  - notes
- id: escrow-tracker-impl
  storage: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000027f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  says: The tracker runs this implementation.
  for:
  - notes
- id: escrow-release
  source: '0x5418e080b7c2cdc00b3bbbbed67fbd401a34ae68'
  file: contracts/bridge/ntv/L1NativeTokenVault.sol
  lines:
  - 328
  - 329
  has: 'function _handleBridgeFromChain(uint256 _chainId, bytes32 _assetId, uint256 _amount) internal override { l1AssetTracker.handleChainBalanceDecreaseOnL1({_chainId:
    _chainId, _assetId: _assetId, _amount: _amount});'
  says: A withdrawal from a chain is paid by the vault and charged to that chain's balance.
  for:
  - notes
- id: escrow-cap
  source: '0x27f48ae3cc302b32d174d6e444bd7016da2e2a2f'
  file: contracts/bridge/asset-tracker/AssetTrackerBase.sol
  lines:
  - 123
  - 124
  has: if (chainBalance[_chainId][_assetId] < _amount) { revert InsufficientChainBalance(_chainId, _assetId, _amount);
  says: A withdrawal above the chain's recorded balance reverts.
  for:
  - notes
- id: escrow-chain-61166
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 61166
  is: '0x5e64d248eab336ab3fd0bec0cfe31d4aae32e879'
  says: The Bridgehub lists this diamond as chain 61166.
  for:
  - notes
- id: escrow-verifier-61166
  call: '0x5e64d248eab336ab3fd0bec0cfe31d4aae32e879'
  fn: getVerifier()(address)
  is: '0xdb3300726556afa413a11af474a8cfda4d7fc5a5'
  says: Chain 61166's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-61166
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 61166
  is: '1'
  says: Chain 61166 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-id-eth
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  says: The asset id of ETH.
  for:
  - notes
- id: escrow-eth-61166
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 61166
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '5542859503289314744'
  says: Chain 61166's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-vault-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '43203900084978521228369'
  says: ETH the vault holds for all chains, in wei; at least the sum counted here.
  for:
  - notes
  - whose
- id: escrow-feed-eth-usd-pair
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: description()(string)
  is: ETH / USD
  says: Chainlink price pair for the ETH / USD conversion.
  for:
  - notes
- id: escrow-feed-eth-usd-decimals
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-eth-usd-round
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966897254'
  - '180456000258'
  - '1794966675'
  - '1794966695'
  - '129127208515966897254'
  says: Pinned ETH / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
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
  note: "tools/verify_card.py, another model, from --prepare: Bridgehub enumeration: only chains 61166 name it via getVerifier, all settle on L1; their tracker chainBalances at repo prices sum to 10,002 USD, equal to value.usd"
  claims: "14171c134e18551bf06004f0d3040c8ab4405a9923516894ecb4a3ee7e662385"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: ETH the vault holds for all chains, in wei; at least the sum counted here., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "24b3154757fd2f7b38b2acbcdbf13a6ce5ea9a81fadfc99fa66740d604916fa3"
related: []
---

## What happens

This Verifier checks PLONK batch proofs for a ZK Stack chain using BN254 elliptic-curve precompiles and a final pairing check. A quantum attacker who recovers the setup trapdoor could make a false batch proof pass the pairing check.

## Evidence

- [finalPairing](https://etherscan.io/address/0xdb3300726556afa413a11af474a8cfda4d7fc5a5#code) calls the BN254 pairing precompile and reverts on pairing failure.
- [pointMulAndAddIntoDest](https://etherscan.io/address/0xdb3300726556afa413a11af474a8cfda4d7fc5a5#code) combines proof points with ecMul and ecAdd.
- [Verification](https://etherscan.io/address/0xdb3300726556afa413a11af474a8cfda4d7fc5a5#code) returns true once the final pairing passes.

## Reviewer notes

### Mechanism

The verification entry runs loadProof, initializeTranscript, verifyQuotientEvaluation, prepareQueries, prepareAggregatedCommitment and finalPairing (lines 1688-1703), then returns true (line 1705). Commitments are combined with ecMul (precompile 7, lines 394, 437) and ecAdd (precompile 6, lines 405, 416, 427, 441). finalPairing calls precompile 8 at line 1673 against fixed G2 elements and reverts only if the pairing fails (line 1678). Soundness rests on the BN254 setup trapdoor staying unknown; a quantum attacker who computes it can produce a proof that passes, which would let a false batch be executed by the diamond that calls this verifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract is not upgradeable and has no admin.
- Ruled out: The contract holds no funds itself.
- Escrow: chain 61166 returns this address from getVerifier() and settles on Ethereum; vault 0xbed1eb54 charges each withdrawal to its chain's balance in tracker 0x7fd8b995 and reverts above it. Each chain counts at its own chainBalance: 5.54 ETH and no priced token, $10,002 at pinned Chainlink prices, all held by the vault. Base tokens and unpriced tokens are left out.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued by escrow: its chains' balances in the shared vault, $10,002.
- 2026-12-13: whose: users (task #2283).
