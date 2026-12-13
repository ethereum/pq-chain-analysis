---
id: dualverifier-53f5de9d-plonk-fflonk-verifier
format: 2
title: ZKsync DualVerifier accepts BN254 SNARK proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: BN254 proofs are forgeable with the setup trapdoor; MEDIUM since ZKsync governance can repoint chains.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x53f5de9de3b2da90633a2c74beb3b9912cdd1579'
  name: DualVerifier
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0x53f5de9de3b2da90633a2c74beb3b9912cdd1579#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 358
  whose: users
  basis: escrow
activity:
  txs_90d: 0
impact: funds-loss
action: Point the chains at a verifier that checks a post-quantum STARK/FRI proof instead of the BN254 wrapper.
evidence_level: source
checks:
- id: src-route
  source: '0x53f5de9de3b2da90633a2c74beb3b9912cdd1579'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: uint256 verifierType = _proof[0];
  line: 51
  says: Proof type is taken from the first proof element.
  for:
  - evidence-1
  - what
- id: src-ff-call
  source: '0x53f5de9de3b2da90633a2c74beb3b9912cdd1579'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: return FFLONK_VERIFIER.verify(_publicInputs, _extractProof(_proof));
  line: 53
  says: Type 0 returns the FFLONK verifier's result.
  for:
  - evidence-2
  - what
- id: src-pl-call
  source: '0x53f5de9de3b2da90633a2c74beb3b9912cdd1579'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: return PLONK_VERIFIER.verify(_publicInputs, _extractProof(_proof));
  line: 55
  says: Type 1 returns the PLONK verifier's result.
  for:
  - evidence-2
  - what
- id: src-ff
  source: '0x53f5de9de3b2da90633a2c74beb3b9912cdd1579'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: IVerifierV2 public immutable FFLONK_VERIFIER;
  line: 18
  says: The FFLONK leg is immutable.
  for:
  - action
  - evidence-3
  - justification
  - what
- id: src-pl
  source: '0x53f5de9de3b2da90633a2c74beb3b9912cdd1579'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: IVerifier public immutable PLONK_VERIFIER;
  line: 21
  says: The PLONK leg is immutable.
  for:
  - action
  - evidence-3
  - justification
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
  - whose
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
- id: escrow-chain-9637
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 9637
  is: '0xc8c4cb5af7c723c7efd360898b47920679f92c92'
  says: The Bridgehub lists this diamond as chain 9637.
  for:
  - notes
- id: escrow-verifier-9637
  call: '0xc8c4cb5af7c723c7efd360898b47920679f92c92'
  fn: getVerifier()(address)
  is: '0x53f5de9de3b2da90633a2c74beb3b9912cdd1579'
  says: Chain 9637's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-9637
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 9637
  is: '1'
  says: Chain 9637 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-chain-2904
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 2904
  is: '0x742a28e22277945bbaaa34810393bf6e8512576c'
  says: The Bridgehub lists this diamond as chain 2904.
  for:
  - notes
- id: escrow-verifier-2904
  call: '0x742a28e22277945bbaaa34810393bf6e8512576c'
  fn: getVerifier()(address)
  is: '0x53f5de9de3b2da90633a2c74beb3b9912cdd1579'
  says: Chain 2904's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-2904
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 2904
  is: '1'
  says: Chain 2904 settles on Ethereum, so its withdrawals are charged to its own balance.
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
- id: escrow-id-usdc
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  says: The asset id of USDC.
  for:
  - notes
- id: escrow-id-usdt
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  says: The asset id of USDT.
  for:
  - notes
- id: escrow-id-wbtc
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  is: '0x42da3783e03694dbfb1491ffc872529ecc3964e8231f87e0a04be359d1451e60'
  says: The asset id of WBTC.
  for:
  - notes
- id: escrow-eth-9637
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 9637
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '197039300907405123'
  says: Chain 9637's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-usdc-2904
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2904
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '1000000'
  says: Chain 2904's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdt-2904
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2904
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '1000000'
  says: Chain 2904's USDT balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-wbtc-2904
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2904
  - '0x42da3783e03694dbfb1491ffc872529ecc3964e8231f87e0a04be359d1451e60'
  is: '900'
  says: Chain 2904's WBTC balance in the vault, in raw token units.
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
- id: escrow-vault-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '22974035074072'
  says: USDC the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '5195322678772'
  says: USDT the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '2117215514'
  says: WBTC the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-symbol-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: symbol()(string)
  is: USDC
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: decimals()(uint8)
  is: 6
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: symbol()(string)
  is: USDT
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: 6
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: symbol()(string)
  is: WBTC
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-feed-btc-usd-pair
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: description()(string)
  is: BTC / USD
  says: Chainlink price pair for the BTC / USD conversion.
  for:
  - notes
- id: escrow-feed-btc-usd-decimals
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-btc-usd-round
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966887512'
  - '6427317869057'
  - '1794967105'
  - '1794967127'
  - '129127208515966887512'
  says: Pinned BTC / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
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
- id: escrow-feed-usdc-usd-pair
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: description()(string)
  is: USDC / USD
  says: Chainlink price pair for the USDC / USD conversion.
  for:
  - notes
- id: escrow-feed-usdc-usd-decimals
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-usdc-usd-round
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838206532'
  - '99974673'
  - '1794952559'
  - '1794952571'
  - '73786976294838206532'
  says: Pinned USDC / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-usdt-usd-pair
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: description()(string)
  is: USDT / USD
  says: Chainlink price pair for the USDT / USD conversion.
  for:
  - notes
- id: escrow-feed-usdt-usd-decimals
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-usdt-usd-round
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '73786976294838206529'
  - '99900870'
  - '1794927229'
  - '1794927251'
  - '73786976294838206529'
  says: Pinned USDT / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-wbtc-btc-pair
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: description()(string)
  is: WBTC / BTC
  says: Chainlink price pair for the WBTC / BTC conversion.
  for:
  - notes
- id: escrow-feed-wbtc-btc-decimals
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-wbtc-btc-round
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104096'
  - '100029337'
  - '1794951442'
  - '1794951467'
  - '36893488147419104096'
  says: Pinned WBTC / BTC round; positive answer and at most two days old, as new_finding.Value requires.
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
  note: "tools/verify_card.py, another model, from --prepare: Bridgehub enumeration: only chains 9637, 2904 name it via getVerifier, all settle on L1; their tracker chainBalances at repo prices sum to 358 USD, equal to value.usd"
  claims: "43e87e298540ef0c97d43b1b6ec573b537db6c773e10bff3942bad16132c6fbf"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: A withdrawal from a chain is paid by the vault and charged to that chain's balance., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "c5611eb438f0bbd2ecd11d0ca4d954e2044ad8daed6d4cb633144e0abfc17f53"
related: []
---

## What happens

This DualVerifier routes a chain's batch proof by its first element to a fixed FFLONK or PLONK BN254 verifier and returns its result. With the BN254 setup trapdoor, a quantum attacker could make a forged batch proof pass here.

## Evidence

- [verify](https://etherscan.io/address/0x53f5de9de3b2da90633a2c74beb3b9912cdd1579#code) reads the proof type from the first proof element.
- [verify](https://etherscan.io/address/0x53f5de9de3b2da90633a2c74beb3b9912cdd1579#code) returns the FFLONK or PLONK verifier's result for the proof.
- [FFLONK_VERIFIER](https://etherscan.io/address/0x53f5de9de3b2da90633a2c74beb3b9912cdd1579#code) and PLONK_VERIFIER are immutable, set at construction.

## Reviewer notes

### Mechanism

DualVerifier.verify (line 43) reverts on an empty proof, reads verifierType = _proof[0] (line 51), and for type 0 returns FFLONK_VERIFIER.verify (line 53) or for type 1 PLONK_VERIFIER.verify (line 55) on the proof with its first element stripped by _extractProof. Both legs are immutable (lines 18, 21), so the contract itself cannot be fixed; per kev, chain diamonds call it through getVerifier() when executing batches, and ZKsync governance can repoint chains via a protocol upgrade. The legs verify pairing-based BN254 SNARKs, forgeable with the setup trapdoor recoverable by a quantum computer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not upgradeable: no proxy, legs are immutable.
- Ruled out: Holds about $0 itself.
- Escrow: chains 9637 and 2904 return this address from getVerifier() and settle on Ethereum; vault 0xbed1eb54 charges each withdrawal to its chain's balance in tracker 0x7fd8b995 and reverts above it. Each chain counts at its own chainBalance: 0.20 ETH and 3 priced tokens, $358 at pinned Chainlink prices, all held by the vault. Base tokens and unpriced tokens are left out.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued by escrow: its chains' balances in the shared vault, $358.
- 2026-12-13: whose: users (task #2283).
