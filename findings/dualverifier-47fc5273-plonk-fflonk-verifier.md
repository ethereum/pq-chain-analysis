---
id: dualverifier-47fc5273-plonk-fflonk-verifier
format: 2
title: ZKsync DualVerifier accepts BN254 SNARK proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged batch proofs pass this verifier; ZKsync governance can repoint chains to a new verifier via
  protocol upgrade.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e'
  name: DualVerifier
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 465780
  whose: users
  basis: escrow
activity:
  txs_90d: 29
impact: funds-loss
action: Repoint chains via protocol upgrade to a verifier that checks the hash-based STARK proof on-chain, without
  a BN254 wrapper.
evidence_level: source
checks:
- id: proof-type
  source: '0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: uint256 verifierType = _proof[0];
  line: 51
  says: The proof's first element selects the verifier.
  for:
  - what
- id: route-fflonk
  source: '0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: return FFLONK_VERIFIER.verify(_publicInputs, _extractProof(_proof));
  line: 53
  says: Type-0 proofs are verified by the fflonk leg.
  for:
  - evidence-1
  - justification
  - what
- id: route-plonk
  source: '0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: return PLONK_VERIFIER.verify(_publicInputs, _extractProof(_proof));
  line: 55
  says: Type-1 proofs are verified by the PLONK leg.
  for:
  - evidence-2
  - justification
  - what
- id: immutable-legs
  source: '0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: IVerifierV2 public immutable FFLONK_VERIFIER;
  line: 18
  says: The fflonk verifier address is immutable.
  for:
  - action
  - evidence-3
  - justification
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
- id: escrow-chain-543210
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 543210
  is: '0xdbd849acc6ba61f461cb8a41bbaee2d673ca02d9'
  says: The Bridgehub lists this diamond as chain 543210.
  for:
  - notes
- id: escrow-verifier-543210
  call: '0xdbd849acc6ba61f461cb8a41bbaee2d673ca02d9'
  fn: getVerifier()(address)
  is: '0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e'
  says: Chain 543210's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-543210
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 543210
  is: '1'
  says: Chain 543210 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-chain-320
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 320
  is: '0xf2704433d11842d15aa76bbf0e00407267a99c92'
  says: The Bridgehub lists this diamond as chain 320.
  for:
  - notes
- id: escrow-verifier-320
  call: '0xf2704433d11842d15aa76bbf0e00407267a99c92'
  fn: getVerifier()(address)
  is: '0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e'
  says: Chain 320's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-320
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 320
  is: '1'
  says: Chain 320 settles on Ethereum, so its withdrawals are charged to its own balance.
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
- id: escrow-id-wsteth
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  is: '0x02d11e71607cfc979e8008cd84f86d1fd9065f8b24dd5e18216eca6e3a4f679b'
  says: The asset id of wstETH.
  for:
  - notes
- id: escrow-eth-543210
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 543210
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '186671427664916863807'
  says: Chain 543210's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-usdc-543210
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 543210
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '69573283083'
  says: Chain 543210's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdt-543210
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 543210
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '19373193656'
  says: Chain 543210's USDT balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-wbtc-543210
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 543210
  - '0x42da3783e03694dbfb1491ffc872529ecc3964e8231f87e0a04be359d1451e60'
  is: '10918120'
  says: Chain 543210's WBTC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-wsteth-543210
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 543210
  - '0x02d11e71607cfc979e8008cd84f86d1fd9065f8b24dd5e18216eca6e3a4f679b'
  is: '100000000000000'
  says: Chain 543210's wstETH balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-eth-320
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 320
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '18231384501093753114'
  says: Chain 320's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-usdc-320
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 320
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '57777080'
  says: Chain 320's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdt-320
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 320
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '33000005'
  says: Chain 320's USDT balance in the vault, in raw token units.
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
- id: escrow-vault-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '11230245283049165993'
  says: wstETH the vault holds for all chains; at least the sum counted here.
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
- id: escrow-symbol-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: symbol()(string)
  is: stETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: symbol()(string)
  is: wstETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-rate-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: stEthPerToken()(uint256)
  is: '1249459537937607222'
  says: Conversion to stETH used by new_finding.Value.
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
- id: escrow-feed-steth-usd-pair
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: description()(string)
  is: STETH / USD
  says: Chainlink price pair for the STETH / USD conversion.
  for:
  - notes
- id: escrow-feed-steth-usd-decimals
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-steth-usd-round
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419126931'
  - '179587546639'
  - '1794967372'
  - '1794967391'
  - '36893488147419126931'
  says: Pinned STETH / USD round; positive answer and at most two days old, as new_finding.Value requires.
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
  note: "tools/verify_card.py, another model, from --prepare: Bridgehub enumeration: only chains 543210, 320 name it via getVerifier, all settle on L1; their tracker chainBalances at repo prices sum to 465,780 USD, equal to value.usd"
  claims: "aff930c3df97071c571f9b243dc96cdf329e7bd8f807e54a380c28090be1bcc3"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: A withdrawal from a chain is paid by the vault and charged to that chain's balance., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "d14a91fd8fd7e1ee7075ceae0f57463777bc574cb5418da56f97e1d089ab2909"
related: []
---

## What happens

This verifier checks batch proofs for ZK Stack chains by routing them to a fixed fflonk or PLONK verifier chosen by the proof's first element. With the BN254 setup trapdoor, a quantum attacker could make a false batch proof pass here.

## Evidence

- [verify](https://etherscan.io/address/0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e#code) passes type-0 proofs to the fflonk verifier and returns its result.
- [verify](https://etherscan.io/address/0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e#code) passes type-1 proofs to the PLONK verifier and returns its result.
- The [fflonk leg](https://etherscan.io/address/0x47fc5273145e053a18c0bbf6d88f8d6d573c3d0e#code) is immutable, set once in the constructor.

## Reviewer notes

### Mechanism

A chain's ExecutorFacet calls the verifier from getVerifier(), here this DualVerifier. verify(_publicInputs, _proof) (line 43) reverts on an empty proof, reads _proof[0] (line 51), and for type 0 returns FFLONK_VERIFIER.verify (line 53) or for type 1 PLONK_VERIFIER.verify (line 55) on the proof minus its first element (_extractProof). Both legs are immutable (lines 18, 21) and check BN254 pairings, so a quantum attacker holding the setup trapdoor can forge a proof accepted here. A false batch's L2-to-L1 logs then authorise withdrawals from the shared L1NativeTokenVault, limited per chain by its balance. The contract has no owner or upgrade path. Fixing it means pointing chains at a new verifier through governance.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Not upgradeable; no owner or admin in this contract.
- Ruled out: Holds no funds itself; exposure is through the shared vault.
- Escrow: chains 543210 and 320 return this address from getVerifier() and settle on Ethereum; vault 0xbed1eb54 charges each withdrawal to its chain's balance in tracker 0x7fd8b995 and reverts above it. Each chain counts at its own chainBalance: 204.90 ETH and 4 priced tokens, $465,780 at pinned Chainlink prices, all held by the vault. Base tokens and unpriced tokens are left out.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued by escrow: its chains' balances in the shared vault, $465,780.
- 2026-12-13: whose: users (task #2283).
