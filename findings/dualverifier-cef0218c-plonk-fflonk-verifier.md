---
id: dualverifier-cef0218c-plonk-fflonk-verifier
format: 2
title: ZKsync DualVerifier trusts BN254 SNARK proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: BN254 setup trapdoor lets false batches verify; MEDIUM as ZKsync governance can repoint chains to
  a new verifier.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcef0218c0c6db0768e48debee26e41b8dade7081'
  name: DualVerifier
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0xcef0218c0c6db0768e48debee26e41b8dade7081#code
  copies: 1
value:
  usd: 10623463
  whose: users
  basis: escrow
activity:
  txs_90d: 37511
impact: funds-loss
action: Repoint chains, via a governance protocol upgrade, to a verifier of the hash-based STARK proof instead of
  the BN254 wrapper.
evidence_level: source
checks:
- id: imm-fflonk
  source: '0xcef0218c0c6db0768e48debee26e41b8dade7081'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: IVerifierV2 public immutable FFLONK_VERIFIER;
  line: 18
  says: FFLONK leg is immutable
  for:
  - action
  - evidence-3
  - what
- id: imm-plonk
  source: '0xcef0218c0c6db0768e48debee26e41b8dade7081'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: IVerifier public immutable PLONK_VERIFIER;
  line: 21
  says: PLONK leg is immutable
  for:
  - action
  - what
- id: vtype
  source: '0xcef0218c0c6db0768e48debee26e41b8dade7081'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: uint256 verifierType = _proof[0];
  line: 51
  says: proof's first element selects the verifier
  for:
  - what
- id: route-fflonk
  source: '0xcef0218c0c6db0768e48debee26e41b8dade7081'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: return FFLONK_VERIFIER.verify(_publicInputs, _extractProof(_proof));
  line: 53
  says: type 0 proofs go to the FFLONK verifier
  for:
  - evidence-1
  - justification
  - what
- id: route-plonk
  source: '0xcef0218c0c6db0768e48debee26e41b8dade7081'
  file: contracts/state-transition/verifiers/DualVerifier.sol
  has: return PLONK_VERIFIER.verify(_publicInputs, _extractProof(_proof));
  line: 55
  says: type 1 proofs go to the PLONK verifier
  for:
  - evidence-2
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
- id: escrow-chain-388
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 388
  is: '0x7b2da4e77bae0e0d23c53c3be6650497d0576cfc'
  says: The Bridgehub lists this diamond as chain 388.
  for:
  - notes
- id: escrow-verifier-388
  call: '0x7b2da4e77bae0e0d23c53c3be6650497d0576cfc'
  fn: getVerifier()(address)
  is: '0xcef0218c0c6db0768e48debee26e41b8dade7081'
  says: Chain 388's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-388
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 388
  is: '1'
  says: Chain 388 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-chain-325
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 325
  is: '0xe3e310cd8ee0c808794810ab50fe4bccc5c7d89e'
  says: The Bridgehub lists this diamond as chain 325.
  for:
  - notes
- id: escrow-verifier-325
  call: '0xe3e310cd8ee0c808794810ab50fe4bccc5c7d89e'
  fn: getVerifier()(address)
  is: '0xcef0218c0c6db0768e48debee26e41b8dade7081'
  says: Chain 325's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-325
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 325
  is: '1'
  says: Chain 325 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-chain-1345
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 1345
  is: '0x89f90748a9a36c30a324481133fa198f4e16a824'
  says: The Bridgehub lists this diamond as chain 1345.
  for:
  - notes
- id: escrow-verifier-1345
  call: '0x89f90748a9a36c30a324481133fa198f4e16a824'
  fn: getVerifier()(address)
  is: '0xcef0218c0c6db0768e48debee26e41b8dade7081'
  says: Chain 1345's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-1345
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 1345
  is: '1'
  says: Chain 1345 settles on Ethereum, so its withdrawals are charged to its own balance.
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
- id: escrow-id-dai
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x6b175474e89094c44da98b954eedeac495271d0f'
  is: '0x28d79ad6f1eceadaec9fa58f9ab505ada95eecf66d29bc404034e9646efd3a84'
  says: The asset id of DAI.
  for:
  - notes
- id: escrow-id-link
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x514910771af9ca656af840dff83e8264ecf986ca'
  is: '0xc7357b06641cc5c362187d288e23e0338fa823487366bba5d50a8905b192841a'
  says: The asset id of LINK.
  for:
  - notes
- id: escrow-id-uni
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  is: '0x722544b6bfa1099fcfc55b6c44d01ad4e6960376fd5d37e44145bdaba6a3ccb7'
  says: The asset id of UNI.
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
- id: escrow-id-usde
  call: '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  fn: assetId(address)(bytes32)
  args:
  - '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  is: '0x72ddc4613012f4c2e92d73c8e12442db508ffabf3656a007d94df7a7f03de012'
  says: The asset id of USDe.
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
- id: escrow-eth-388
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 388
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '2762588951234471083558'
  says: Chain 388's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-dai-388
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 388
  - '0x28d79ad6f1eceadaec9fa58f9ab505ada95eecf66d29bc404034e9646efd3a84'
  is: '1000000000000000000'
  says: Chain 388's DAI balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdc-388
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 388
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '2247776798897'
  says: Chain 388's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-wbtc-388
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 388
  - '0x42da3783e03694dbfb1491ffc872529ecc3964e8231f87e0a04be359d1451e60'
  is: '416560448'
  says: Chain 388's WBTC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-eth-325
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 325
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '851994000000000'
  says: Chain 325's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-usdc-325
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 325
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '275289997829'
  says: Chain 325's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdt-325
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 325
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '2850766924229'
  says: Chain 325's USDT balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-link-1345
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 1345
  - '0xc7357b06641cc5c362187d288e23e0338fa823487366bba5d50a8905b192841a'
  is: '1000000000000000000'
  says: Chain 1345's LINK balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-uni-1345
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 1345
  - '0x722544b6bfa1099fcfc55b6c44d01ad4e6960376fd5d37e44145bdaba6a3ccb7'
  is: '1000000000000000000'
  says: Chain 1345's UNI balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdc-1345
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 1345
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '1000'
  says: Chain 1345's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usde-1345
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 1345
  - '0x72ddc4613012f4c2e92d73c8e12442db508ffabf3656a007d94df7a7f03de012'
  is: '5130000000000000000'
  says: Chain 1345's USDe balance in the vault, in raw token units.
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
- id: escrow-vault-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '95895441933693315178794'
  says: DAI the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '143666992070002117307'
  says: LINK the vault holds for all chains; at least the sum counted here.
  for:
  - notes
- id: escrow-vault-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '71409323213072466560'
  says: UNI the vault holds for all chains; at least the sum counted here.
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
- id: escrow-vault-usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbed1eb542f9a5aa6419ff3deb921a372681111f6'
  is: '5130000000000000000'
  says: USDe the vault holds for all chains; at least the sum counted here.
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
- id: escrow-symbol-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: symbol()(string)
  is: DAI
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-dai
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: symbol()(string)
  is: LINK
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-link
  call: '0x514910771af9ca656af840dff83e8264ecf986ca'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: symbol()(string)
  is: UNI
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-uni
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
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
- id: escrow-symbol-usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: symbol()(string)
  is: USDe
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usde
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: decimals()(uint8)
  is: 18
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
- id: escrow-feed-dai-usd-pair
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: description()(string)
  is: DAI / USD
  says: Chainlink price pair for the DAI / USD conversion.
  for:
  - notes
- id: escrow-feed-dai-usd-decimals
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-dai-usd-round
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966880172'
  - '99951300'
  - '1794968604'
  - '1794968627'
  - '129127208515966880172'
  says: Pinned DAI / USD round; positive answer and at most two days old, as new_finding.Value requires.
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
- id: escrow-feed-link-usd-pair
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: description()(string)
  is: LINK / USD
  says: Chainlink price pair for the LINK / USD conversion.
  for:
  - notes
- id: escrow-feed-link-usd-decimals
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-link-usd-round
  call: '0x2c1d072e956affc0d435cb7ac38ef18d24d9127c'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966897076'
  - '917130000'
  - '1794966495'
  - '1794966515'
  - '129127208515966897076'
  says: Pinned LINK / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-uni-usd-pair
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: description()(string)
  is: UNI / USD
  says: Chainlink price pair for the UNI / USD conversion.
  for:
  - notes
- id: escrow-feed-uni-usd-decimals
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-uni-usd-round
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '129127208515966889170'
  - '520570000'
  - '1794967223'
  - '1794967235'
  - '129127208515966889170'
  says: Pinned UNI / USD round; positive answer and at most two days old, as new_finding.Value requires.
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
- id: escrow-feed-usde-usd-pair
  call: '0xa569d910839ae8865da8f8e70fffb0cba869f961'
  fn: description()(string)
  is: USDe / USD
  says: Chainlink price pair for the USDe / USD conversion.
  for:
  - notes
- id: escrow-feed-usde-usd-decimals
  call: '0xa569d910839ae8865da8f8e70fffb0cba869f961'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-usde-usd-round
  call: '0xa569d910839ae8865da8f8e70fffb0cba869f961'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104121'
  - '99959546'
  - '1794893068'
  - '1794893087'
  - '36893488147419104121'
  says: Pinned USDe / USD round; positive answer and at most two days old, as new_finding.Value requires.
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
  note: "tools/verify_card.py, another model, from --prepare: Bridgehub enumeration: only chains 388, 325, 1345 name it via getVerifier, all settle on L1; their tracker chainBalances at repo prices sum to 10,623,463 USD, equal to value.usd"
  claims: "da12668f700822b47b1e6a71a6f8cb116ce0a42357898936d671c8b2cac2e85f"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: A withdrawal from a chain is paid by the vault and charged to that chain's balance., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "24262fa79afcdaaee59281e3e7a4106c72cfec78af9fb149e26918a82f924e32"
related: []
---

## What happens

This DualVerifier routes batch proofs to an immutable FFLONK or PLONK verifier chosen by the proof's first element. A quantum attacker holding the BN254 setup trapdoor can make a false batch proof pass here for the chains that use it.

## Evidence

- [verify](https://etherscan.io/address/0xcef0218c0c6db0768e48debee26e41b8dade7081#code) sends type 0 proofs to the FFLONK verifier.
- [verify](https://etherscan.io/address/0xcef0218c0c6db0768e48debee26e41b8dade7081#code) sends type 1 proofs to the PLONK verifier.
- [FFLONK_VERIFIER](https://etherscan.io/address/0xcef0218c0c6db0768e48debee26e41b8dade7081#code) is immutable, fixed at deployment.

## Reviewer notes

### Mechanism

When a chain's ExecutorFacet proves a batch it calls getVerifier(), which for chains 388, 325 and 1345 is this DualVerifier. verify() (line 43) reads _proof[0] (line 51); type 0 goes to FFLONK_VERIFIER.verify (line 53), type 1 to PLONK_VERIFIER.verify (line 55); both are immutable (lines 18, 21). The legs check pairings over BN254, so the setup trapdoor lets a quantum attacker forge a proof of a false batch whose L2->L1 logs authorise withdrawals from the shared L1NativeTokenVault, up to the chain's balance. The verifier itself is not upgradeable; governance must point chains at a new verifier.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract holds no funds itself.
- Ruled out: No owner or admin can change the legs; they are immutable.
- Escrow: chains 388, 325 and 1345 return this address from getVerifier() and settle on Ethereum; vault 0xbed1eb54 charges each withdrawal to its chain's balance in tracker 0x7fd8b995 and reverts above it. Each chain counts at its own chainBalance: 2,762.59 ETH and 7 priced tokens, $10,623,463 at pinned Chainlink prices, all held by the vault. Base tokens and unpriced tokens are left out.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued by escrow: its chains' balances in the shared vault, $10,623,463.
- 2026-12-13: whose: users (task #2283).
