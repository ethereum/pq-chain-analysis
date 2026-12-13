---
id: zksyncosdualverifier-da5e793b-plonk-fflonk-verifier
format: 2
title: ZKsync OS verifier relies on BN254 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: With the BN254 setup trapdoor, forged batch proofs pass; the owner, Matter Labs' Governance, can
  swap the leg.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  name: ZKsyncOSDualVerifier
  project: zksync
  code: verified
  code_url: https://etherscan.io/address/0xda5e793b8ae713241d5cb681fd987704e59f7459#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc66f0b45c05cf654eec093650fd67865e85e8566'
value:
  usd: 5766
  whose: users
  basis: escrow
activity:
  txs_90d: 1597
impact: funds-loss
action: Swap the BN254 PLONK leg for a post-quantum verifier of the underlying STARK proof.
evidence_level: source
checks:
- id: c1
  source: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  file: lib/openzeppelin-contracts-v4/contracts/access/Ownable2Step.sol
  line: 35
  has: function transferOwnership(address newOwner) public virtual override onlyOwner {
  says: Ownership transfer is owner-only and done in two steps.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  file: lib/openzeppelin-contracts-v4/contracts/access/Ownable.sol
  line: 69
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: transferOwnership in Ownable is restricted to the owner.
  for:
  - evidence-2
  - what
- id: code
  code: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  is: contract
  bytes: 4203
  says: The address holds deployed contract code.
  for:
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
- id: escrow-chain-30715
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 30715
  is: '0xb6d615084d7a72bf98c2bd35dd6abe824feb2dc7'
  says: The Bridgehub lists this diamond as chain 30715.
  for:
  - notes
- id: escrow-verifier-30715
  call: '0xb6d615084d7a72bf98c2bd35dd6abe824feb2dc7'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 30715's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-30715
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 30715
  is: '1'
  says: Chain 30715 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-chain-5010405
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 5010405
  is: '0xd08fe81c77860e66525b773fdbeb0b171b9e9e91'
  says: The Bridgehub lists this diamond as chain 5010405.
  for:
  - notes
- id: escrow-verifier-5010405
  call: '0xd08fe81c77860e66525b773fdbeb0b171b9e9e91'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 5010405's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-5010405
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 5010405
  is: '1'
  says: Chain 5010405 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-chain-2787
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 2787
  is: '0xd366689a90253757f5a7432df805e50ff206d692'
  says: The Bridgehub lists this diamond as chain 2787.
  for:
  - notes
- id: escrow-verifier-2787
  call: '0xd366689a90253757f5a7432df805e50ff206d692'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 2787's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-2787
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 2787
  is: '1'
  says: Chain 2787 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-chain-30716
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 30716
  is: '0x2dba7c0321510f9561d86813d261fa2f74f6d586'
  says: The Bridgehub lists this diamond as chain 30716.
  for:
  - notes
- id: escrow-verifier-30716
  call: '0x2dba7c0321510f9561d86813d261fa2f74f6d586'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 30716's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-30716
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 30716
  is: '1'
  says: Chain 30716 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-chain-88629869
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 88629869
  is: '0x3e14850bc5e34be2e02898c9dd9a53bf4dc20d72'
  says: The Bridgehub lists this diamond as chain 88629869.
  for:
  - notes
- id: escrow-verifier-88629869
  call: '0x3e14850bc5e34be2e02898c9dd9a53bf4dc20d72'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 88629869's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-88629869
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 88629869
  is: '1'
  says: Chain 88629869 settles on Ethereum, so its withdrawals are charged to its own balance.
  for:
  - notes
- id: escrow-chain-1942323
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: getZKChain(uint256)(address)
  args:
  - 1942323
  is: '0x7fc09405616699d4d6a36833a8192f36dd4a9e6d'
  says: The Bridgehub lists this diamond as chain 1942323.
  for:
  - notes
- id: escrow-verifier-1942323
  call: '0x7fc09405616699d4d6a36833a8192f36dd4a9e6d'
  fn: getVerifier()(address)
  is: '0xda5e793b8ae713241d5cb681fd987704e59f7459'
  says: Chain 1942323's diamond names this verifier.
  for:
  - notes
- id: escrow-settles-1942323
  call: '0x303a465b659cbb0ab36ee643ea362c509eeb5213'
  fn: settlementLayer(uint256)(uint256)
  args:
  - 1942323
  is: '1'
  says: Chain 1942323 settles on Ethereum, so its withdrawals are charged to its own balance.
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
- id: escrow-eth-30715
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 30715
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '400000000000000'
  says: Chain 30715's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-eth-2787
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2787
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '2495928746857464351'
  says: Chain 2787's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-usdc-2787
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2787
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '159700141'
  says: Chain 2787's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdt-2787
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 2787
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '19236340'
  says: Chain 2787's USDT balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-eth-30716
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 30716
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '177920796489784907'
  says: Chain 30716's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-dai-30716
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 30716
  - '0x28d79ad6f1eceadaec9fa58f9ab505ada95eecf66d29bc404034e9646efd3a84'
  is: '1650000000000000000'
  says: Chain 30716's DAI balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdc-30716
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 30716
  - '0x79272c08dbfbb367e07f7607be00657ae4a9c15ba0b08b12aa00fb77a0a4aa83'
  is: '270000'
  says: Chain 30716's USDC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-usdt-30716
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 30716
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '1000000'
  says: Chain 30716's USDT balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-eth-88629869
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 88629869
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '560635653162710'
  says: Chain 88629869's ETH balance in the vault, in wei.
  for:
  - notes
- id: escrow-usdt-88629869
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 88629869
  - '0xdde1b8f84d54bbaba65c196655baa8458cbb20c0d62f6b8ae4ff5e801456e6bd'
  is: '100000'
  says: Chain 88629869's USDT balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-wbtc-88629869
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 88629869
  - '0x42da3783e03694dbfb1491ffc872529ecc3964e8231f87e0a04be359d1451e60'
  is: '263'
  says: Chain 88629869's WBTC balance in the vault, in raw token units.
  for:
  - notes
- id: escrow-eth-1942323
  call: '0x7fd8b995fc27ad7de97853e65b17cacfc0a573cc'
  fn: chainBalance(uint256,bytes32)(uint256)
  args:
  - 1942323
  - '0x05e1c3ae4b9732444ae25217ac7666e46fa365fee1768de00c9fcb65532b7609'
  is: '419554543285838282'
  says: Chain 1942323's ETH balance in the vault, in wei.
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
  note: "tools/verify_card.py, another model, from --prepare: Bridgehub enumeration: only chains 30715, 5010405, 2787, 30716, 88629869, 1942323 name it via getVerifier, all settle on L1; their tracker chainBalances at repo prices sum to 5,766 USD, equal to value.usd"
  claims: "c840d86f786df6d61a72e725693d962b0c640a814c0101232ba13d5d5bebd997"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: A withdrawal from a chain is paid by the vault and charged to that chain's balance., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "8eda8167b0cf349a788007dd9a592a9736462960c212dace8d46b25c5fc8f7e5"
related: []
---

## What happens

This contract checks batch proofs for ZKsync OS chains by passing them to a BN254 PLONK verifier leg. A quantum attacker with the setup trapdoor can forge a proof that this leg accepts. The contract has an owner, who controls it through a two-step ownership transfer.

## Evidence

- [transferOwnership](https://etherscan.io/address/0xda5e793b8ae713241d5cb681fd987704e59f7459#code) is owner-gated and starts a two-step handover of control.
- [Ownable](https://etherscan.io/address/0xda5e793b8ae713241d5cb681fd987704e59f7459#code) restricts transferOwnership to the current owner.

## Reviewer notes

### Mechanism

Batches of ZKsync OS chains are verified through this ZKsyncOSDualVerifier (Ownable2Step). Its verify function hashes the public inputs and routes proof type 2 to plonkVerifiers[version]. Versions 0 and 6 point to the BN254 PLONK leg 0x433fe66e. That leg checks the proof with the ecAdd/ecMul/ecPairing precompiles, which rely on a trusted-setup trapdoor. A quantum attacker who recovers the trapdoor can forge a proof for a false batch whose L2-to-L1 logs authorise withdrawals from the shared L1NativeTokenVault, up to the chain's balance. The owner can add and remove verifier legs. Ownership is managed through Ownable2Step.transferOwnership (line 35) and Ownable.onlyOwner (line 69).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract is not upgradeable through a proxy.
- Ruled out: The contract itself holds no funds.
- Escrow: chains 30715, 5010405, 2787, 30716, 88629869 and 1942323 return this address from getVerifier() and settle on Ethereum; vault 0xbed1eb54 charges each withdrawal to its chain's balance in tracker 0x7fd8b995 and reverts above it. Each chain counts at its own chainBalance: 3.09 ETH and 4 priced tokens, $5,766 at pinned Chainlink prices, all held by the vault. Base tokens and unpriced tokens are left out.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: valued by escrow: its chains' balances in the shared vault, $5,766.
- 2026-12-13: whose: users (task #2283).
