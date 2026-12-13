---
id: risc0verifier-059daf31-zk-verifiers
format: 2
title: Taiko Risc0Verifier accepts BN254 Groth16 proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Groth16 on BN254 relies on a trusted setup a quantum attacker can break; the Taiko DAO can upgrade
  to PQ verifiers.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x059daf31f571da48ab4e74ae12f64f907681cd8b'
  name: Risc0Verifier
  project: taiko
  code: verified
  code_url: https://etherscan.io/address/0x059daf31f571da48ab4e74ae12f64f907681cd8b#code
  copies: 1
  upgradeable: 'no'
  admin: '0x75ba76403b13b26ad1bec70d6ee937314eeacd0a'
value:
  usd: 1886596
  whose: users
  basis: escrow
activity:
  txs_90d: 2148
impact: funds-loss
action: Replace the Groth16 verifier with a post-quantum proof verifier through a DAO-approved upgrade of the inbox
  verifier set.
evidence_level: source
checks:
- id: escrow-inbox
  call: '0x6f21c543a4af5189ebdb0723827577e1ef57ef1f'
  fn: getConfig()((address,address,address,address,address,uint64,uint64,uint48,uint48,uint48,uint48,uint48,uint8,uint16,uint64,uint64,uint8))
  is:
  - '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  - '0xfd019460881e6eec632258222393d5821029b2ac'
  - '0xea798547d97e345395da071a0d7ed8144cd612ae'
  - '0x9e0a24964e5397b566c1ed39258e21ab5e35c77c'
  - '0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800'
  - 0
  - 0
  - 604800
  - 14400
  - 432000
  - 180
  - 21600
  - 100
  - 576
  - 1000000
  - 50
  - 160
  says: The Shasta inbox checks every proof with ZkRequiredVerifier (0x7284aac0) and saves checkpoints to signal service 0x9e0a2496.
  for: &id001
  - notes
- id: escrow-inbox-impl
  storage: '0x6f21c543a4af5189ebdb0723827577e1ef57ef1f'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xa18431d42c8df9778905fbea912acf1881b49d2e'
  says: The inbox proxy runs the MainnetInbox code at 0xa18431d4.
  for: *id001
- id: escrow-prove-checkpoint
  source: '0xa18431d42c8df9778905fbea912acf1881b49d2e'
  file: contracts/layer1/core/impl/Inbox.sol
  line: 364
  has: _signalService.saveCheckpoint(
  says: prove saves the proven end state root as a checkpoint in the signal service.
  for: *id001
- id: escrow-prove-verify
  source: '0xa18431d42c8df9778905fbea912acf1881b49d2e'
  file: contracts/layer1/core/impl/Inbox.sol
  line: 394
  has: _proofVerifier.verifyProof(
  says: In the same call prove reverts unless the proof verifier accepts the commitment.
  for: *id001
- id: escrow-zk-pair
  source: '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  file: contracts/layer1/verifiers/compose/ZkRequiredVerifier.sol
  line: 47
  has: return _verifiers[1] == sp1RethVerifier;
  says: A RISC0_RETH proof with an SP1_RETH proof is sufficient, with no SGX proof.
  for: *id001
- id: escrow-zk-sgx
  source: '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  file: contracts/layer1/verifiers/compose/ZkRequiredVerifier.sol
  line: 45
  has: return _verifiers[1] == risc0RethVerifier || _verifiers[1] == sp1RethVerifier;
  says: An SGX proof with one ZK proof is the other sufficient pair.
  for: *id001
- id: escrow-signal-impl
  storage: '0x9e0a24964e5397b566c1ed39258e21ab5e35c77c'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x1a06832992785766a105838c95c1e13a0045ac85'
  says: The signal service proxy runs the SignalService code at 0x1a068329.
  for: *id001
- id: escrow-signal-syncer
  bytecode: '0x1a06832992785766a105838c95c1e13a0045ac85'
  has: 6f21c543a4af5189ebdb0723827577e1ef57ef1f
  says: The signal service code carries the inbox's address (its immutable authorized syncer).
  for: *id001
- id: escrow-signal-only-syncer
  source: '0x1a06832992785766a105838c95c1e13a0045ac85'
  file: contracts/shared/signal/SignalService.sol
  line: 175
  has: if (msg.sender != _authorizedSyncer) revert SS_UNAUTHORIZED();
  says: Only the authorized syncer saves checkpoints.
  for: *id001
- id: escrow-signal-root
  source: '0x1a06832992785766a105838c95c1e13a0045ac85'
  file: contracts/shared/signal/SignalService.sol
  line: 285
  has: if (checkpoint.stateRoot != proof.rootHash) {
  says: A signal is proven against the state root of a saved checkpoint.
  for: *id001
- id: escrow-bridge-signal
  call: '0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec'
  fn: signalService()(address)
  is: '0x9e0a24964e5397b566c1ed39258e21ab5e35c77c'
  says: The Bridge proves messages with this signal service.
  for: *id001
- id: escrow-bridge-impl
  storage: '0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe6bf63dcc936063cad2300f32daa67d9ee5c57b6'
  says: The Bridge proxy runs the Bridge code at 0xe6bf63dc.
  for: *id001
- id: escrow-bridge-prove
  source: '0xe6bf63dcc936063cad2300f32daa67d9ee5c57b6'
  file: contracts/shared/bridge/Bridge.sol
  line: 341
  has: _proveSignalReceived(signalService, msgHash, _message.srcChainId, _proof);
  says: processMessage releases a message (its ETH value and call) once the signal service proves it was sent on L2.
  for: *id001
- id: escrow-vault-impl
  storage: '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xd429a698d19b5789ce6eb72d8b3ae9fad3b28a92'
  says: The ERC20Vault proxy runs the ERC20Vault code at 0xd429a698.
  for: *id001
- id: escrow-vault-resolver
  call: '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  fn: resolver()(address)
  is: '0x8efa01564425692d0a0838dc10e300bd310cb43e'
  says: The ERC20Vault resolves names through this resolver.
  for: *id001
- id: escrow-vault-bridge
  call: '0x8efa01564425692d0a0838dc10e300bd310cb43e'
  fn: resolve(uint256,bytes32,bool)(address)
  args:
  - 1
  - '0x6272696467650000000000000000000000000000000000000000000000000000'
  - false
  is: '0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec'
  says: The resolver's bridge on chain 1 is the Bridge.
  for: *id001
- id: escrow-vault-only-bridge
  source: '0xd429a698d19b5789ce6eb72d8b3ae9fad3b28a92'
  file: contracts/shared/vault/BaseVault.sol
  line: 56
  has: onlyFromNamed(LibNames.B_BRIDGE)
  says: The vault takes release messages only from the bridge.
  for: *id001
- id: escrow-vault-release
  source: '0xd429a698d19b5789ce6eb72d8b3ae9fad3b28a92'
  file: contracts/shared/vault/ERC20Vault.sol
  line: 517
  has: IERC20(token_).safeTransfer(_to, _amount);
  says: A release message pays out the L1 token the vault holds.
  for:
  - notes
  - whose
- id: escrow-taiko-unpriced
  call: '0x10dea67478c5f8c5e2d90e5e9b26dbe60c54d800'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '137975152813440286376483284'
  says: TAIKO held by the ERC20Vault; tools/tokens.json does not price it, so it is left out.
  for: *id001
- id: escrow-leg
  call: '0x7284aac05555ae6559bdad8b4221ec9584254eec'
  fn: risc0RethVerifier()(address)
  is: '0x059daf31f571da48ab4e74ae12f64f907681cd8b'
  says: ZkRequiredVerifier's RISC0_RETH leg is this card's address.
  for: *id001
- id: escrow-eth-1
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec'
  is: '878030556833508940049'
  says: ETH held by the Bridge, in wei.
  for:
  - notes
- id: escrow-weth-1
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd60247c6848b7ca29eddf63aa924e53db6ddd8ec'
  is: '100000000000'
  says: WETH held by the Bridge, in raw token units.
  for:
  - notes
- id: escrow-usdt-2
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '33927502990'
  says: USDT held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-usdc-2
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '221689828572'
  says: USDC held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-weth-2
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '20704820100000000000'
  says: WETH held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-wsteth-2
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '3'
  says: wstETH held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-wbtc-2
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '1414513'
  says: WBTC held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-dai-2
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '27222338724126063984'
  says: DAI held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-weeth-2
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '530999165959580756'
  says: weETH held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-cbbtc-2
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '3059'
  says: cbBTC held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-reth-2
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '131677945129146148'
  says: rETH held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-usdtb-2
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '200000000000000'
  says: USDtb held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-uni-2
  call: '0x1f9840a85d5af5bf1d1762f925bdaddc4201f984'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '1000100000000000000'
  says: UNI held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-crv-2
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '31802140139975344486514'
  says: CRV held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-crvusd-2
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '416566433243150169804'
  says: crvUSD held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-ezeth-2
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '99950000000'
  says: ezETH held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-ape-2
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: balanceOf(address)(uint256)
  args:
  - '0x996282ca11e5deb6b5d122cc3b9a1fcaad4415ab'
  is: '5000000000000000000'
  says: APE held by the ERC20Vault, in raw token units.
  for:
  - notes
- id: escrow-symbol-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: symbol()(string)
  is: WETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: decimals()(uint8)
  is: 18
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
- id: escrow-symbol-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: symbol()(string)
  is: weETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-weeth
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-cbbtc
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: symbol()(string)
  is: cbBTC
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-cbbtc
  call: '0xcbb7c0000ab88b473b1f5afd9ef808440eed33bf'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: symbol()(string)
  is: rETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-reth
  call: '0xae78736cd615f374d3085123a210448e74fc6393'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
  fn: symbol()(string)
  is: USDtb
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usdtb
  call: '0xc139190f447e929f090edeb554d95abb8b18ac1c'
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
- id: escrow-symbol-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: symbol()(string)
  is: CRV
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-crv
  call: '0xd533a949740bb3306d119cc777fa900ba034cd52'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: symbol()(string)
  is: crvUSD
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-crvusd
  call: '0xf939e0a03fb07f59a73314e73794be0e57ac1b4e'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: symbol()(string)
  is: ezETH
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-ezeth
  call: '0xbf5495efe5db9ce00f80364c8b423567e58d2110'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-symbol-ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: symbol()(string)
  is: APE
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-ape
  call: '0x4d224452801aced8b2f0aebe155379bb5d594381'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-feed-1-pair
  call: '0xd10abbc76679a20055e167bb80a24ac851b37056'
  fn: description()(string)
  is: APE / USD
  says: Chainlink price pair for the APE / USD conversion.
  for:
  - notes
- id: escrow-feed-1-decimals
  call: '0xd10abbc76679a20055e167bb80a24ac851b37056'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-1-round
  call: '0xd10abbc76679a20055e167bb80a24ac851b37056'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '55340232221128660633'
  - '8117000'
  - '1794954621'
  - '1794954635'
  - '55340232221128660633'
  says: Pinned APE / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-2-pair
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: description()(string)
  is: BTC / USD
  says: Chainlink price pair for the BTC / USD conversion.
  for:
  - notes
- id: escrow-feed-2-decimals
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-2-round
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
- id: escrow-feed-3-pair
  call: '0xcd627aa160a6fa45eb793d19ef54f5062f20f33f'
  fn: description()(string)
  is: CRV / USD
  says: Chainlink price pair for the CRV / USD conversion.
  for:
  - notes
- id: escrow-feed-3-decimals
  call: '0xcd627aa160a6fa45eb793d19ef54f5062f20f33f'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-3-round
  call: '0xcd627aa160a6fa45eb793d19ef54f5062f20f33f'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419125697'
  - '20583000'
  - '1794967386'
  - '1794967403'
  - '36893488147419125697'
  says: Pinned CRV / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-4-pair
  call: '0xeef0c605546958c1f899b6fb336c20671f9cd49f'
  fn: description()(string)
  is: CRVUSD / USD
  says: Chainlink price pair for the CRVUSD / USD conversion.
  for:
  - notes
- id: escrow-feed-4-decimals
  call: '0xeef0c605546958c1f899b6fb336c20671f9cd49f'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-4-round
  call: '0xeef0c605546958c1f899b6fb336c20671f9cd49f'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104152'
  - '99711000'
  - '1794966107'
  - '1794966119'
  - '36893488147419104152'
  says: Pinned CRVUSD / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-5-pair
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: description()(string)
  is: DAI / USD
  says: Chainlink price pair for the DAI / USD conversion.
  for:
  - notes
- id: escrow-feed-5-decimals
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-5-round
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
- id: escrow-feed-6-pair
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: description()(string)
  is: ETH / USD
  says: Chainlink price pair for the ETH / USD conversion.
  for:
  - notes
- id: escrow-feed-6-decimals
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-6-round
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
- id: escrow-feed-7-pair
  call: '0x536218f9e9eb48863970252233c8f271f554c2d0'
  fn: description()(string)
  is: RETH / ETH
  says: Chainlink price pair for the RETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-7-decimals
  call: '0x536218f9e9eb48863970252233c8f271f554c2d0'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-7-round
  call: '0x536218f9e9eb48863970252233c8f271f554c2d0'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104100'
  - '1175601266904104800'
  - '1794945698'
  - '1794945719'
  - '36893488147419104100'
  says: Pinned RETH / ETH round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-8-pair
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: description()(string)
  is: STETH / USD
  says: Chainlink price pair for the STETH / USD conversion.
  for:
  - notes
- id: escrow-feed-8-decimals
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-8-round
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
- id: escrow-feed-9-pair
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: description()(string)
  is: UNI / USD
  says: Chainlink price pair for the UNI / USD conversion.
  for:
  - notes
- id: escrow-feed-9-decimals
  call: '0x553303d460ee0afb37edff9be42922d8ff63220e'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-9-round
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
- id: escrow-feed-10-pair
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: description()(string)
  is: USDC / USD
  says: Chainlink price pair for the USDC / USD conversion.
  for:
  - notes
- id: escrow-feed-10-decimals
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-10-round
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
- id: escrow-feed-11-pair
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: description()(string)
  is: USDT / USD
  says: Chainlink price pair for the USDT / USD conversion.
  for:
  - notes
- id: escrow-feed-11-decimals
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-11-round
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
- id: escrow-feed-12-pair
  call: '0x66704dad467a7ca508b3be15865d9b9f3e186c90'
  fn: description()(string)
  is: USDtb / USD
  says: Chainlink price pair for the USDtb / USD conversion.
  for:
  - notes
- id: escrow-feed-12-decimals
  call: '0x66704dad467a7ca508b3be15865d9b9f3e186c90'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-12-round
  call: '0x66704dad467a7ca508b3be15865d9b9f3e186c90'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709552247'
  - '99970274'
  - '1794947380'
  - '1794947399'
  - '18446744073709552247'
  says: Pinned USDtb / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-13-pair
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: description()(string)
  is: WBTC / BTC
  says: Chainlink price pair for the WBTC / BTC conversion.
  for:
  - notes
- id: escrow-feed-13-decimals
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-13-round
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
- id: escrow-feed-14-pair
  call: '0x2665701293fcbeb223d11a08d826563edcce423a'
  fn: description()(string)
  is: cbBTC / USD
  says: Chainlink price pair for the cbBTC / USD conversion.
  for:
  - notes
- id: escrow-feed-14-decimals
  call: '0x2665701293fcbeb223d11a08d826563edcce423a'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-14-round
  call: '0x2665701293fcbeb223d11a08d826563edcce423a'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709552970'
  - '6497100498092'
  - '1794956946'
  - '1794956963'
  - '18446744073709552970'
  says: Pinned cbBTC / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-15-pair
  call: '0x636a000262f6aa9e1f094abf0ad8f645c44f641c'
  fn: description()(string)
  is: ezETH / ETH
  says: Chainlink price pair for the ezETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-15-decimals
  call: '0x636a000262f6aa9e1f094abf0ad8f645c44f641c'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-15-round
  call: '0x636a000262f6aa9e1f094abf0ad8f645c44f641c'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104127'
  - '1085796760103971000'
  - '1794890860'
  - '1794890879'
  - '36893488147419104127'
  says: Pinned ezETH / ETH round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-16-pair
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: description()(string)
  is: weETH / ETH
  says: Chainlink price pair for the weETH / ETH conversion.
  for:
  - notes
- id: escrow-feed-16-decimals
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-16-round
  call: '0x5c9c449bbc9a6075a2c061df312a35fd1e05ff22'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '36893488147419104128'
  - '1107647129184816600'
  - '1794890769'
  - '1794890783'
  - '36893488147419104128'
  says: Pinned weETH / ETH round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: c1
  source: '0x059daf31f571da48ab4e74ae12f64f907681cd8b'
  file: contracts/layer1/verifiers/Risc0Verifier.sol
  line: 49
  has: function verifyProof(
  says: verifyProof is the proof check entry point.
  for:
  - justification
- id: s-agg
  source: '0x059daf31f571da48ab4e74ae12f64f907681cd8b'
  file: contracts/layer1/verifiers/Risc0Verifier.sol
  has: require(isImageTrusted[aggregationImageId], RISC_ZERO_INVALID_AGGREGATION_IMAGE_ID());
  line: 62
  says: Aggregation image ID must be trusted.
  for:
  - what
- id: s-blk
  source: '0x059daf31f571da48ab4e74ae12f64f907681cd8b'
  file: contracts/layer1/verifiers/Risc0Verifier.sol
  has: require(isImageTrusted[blockImageId], RISC_ZERO_INVALID_BLOCK_PROOF_IMAGE_ID());
  line: 64
  says: Block image ID must be trusted.
  for:
  - what
- id: s-call
  source: '0x059daf31f571da48ab4e74ae12f64f907681cd8b'
  file: contracts/layer1/verifiers/Risc0Verifier.sol
  has: (bool success,) = riscoGroth16Verifier.staticcall(
  line: 77
  says: Seal is checked by an external Groth16 verifier.
  for:
  - evidence-1
  - justification
  - what
- id: s-req
  source: '0x059daf31f571da48ab4e74ae12f64f907681cd8b'
  file: contracts/layer1/verifiers/Risc0Verifier.sol
  has: require(success, RISC_ZERO_INVALID_PROOF());
  line: 80
  says: Proof is accepted when the Groth16 call succeeds.
  for:
  - evidence-2
  - what
- id: s-imm
  source: '0x059daf31f571da48ab4e74ae12f64f907681cd8b'
  file: contracts/layer1/verifiers/Risc0Verifier.sol
  has: address public immutable riscoGroth16Verifier;
  line: 13
  says: Groth16 verifier address is immutable; changing it needs a new deployment.
  for:
  - action
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review16 (verified source of the Shasta inbox, ZkRequiredVerifier, SP1Verifier and Risc0Verifier wrappers;
    on-chain reads at block 26,431,535)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: MEDIUM
- study: top-callers-classification
  who: Review15 (review of the former finding unidentified-fb3ca570-snark-verifier, merged here)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "CPerezz:01a257fe/EscReview, claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: risc0RethVerifier() of the inbox's ZkRequiredVerifier is this address; release path via SignalService/Bridge/ERC20Vault checked; valuer sum 1,886,596 USD matches value.usd"
  claims: "ca465c9f1661dd3b72a66ecc7f0d58e62b42a22fdb8db9b4b511a15f4947ead5"
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: A release message pays out the L1 token the vault holds., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "9039640459d0b29f2f32a33f0c377de3135697c49a3d9792a95b55917338c8e0"
related: []
---

## What happens

This contract checks RISC Zero proofs for Taiko's inbox: it confirms both image IDs are trusted, then passes the seal to an external Groth16 verifier. The proof is accepted when that verifier call succeeds, so a quantum attacker who forges a Groth16 seal gets a false state transition accepted.

## Evidence

- [verifyProof](https://etherscan.io/address/0x059daf31f571da48ab4e74ae12f64f907681cd8b#code) staticcalls the immutable riscoGroth16Verifier with the seal.
- [verifyProof](https://etherscan.io/address/0x059daf31f571da48ab4e74ae12f64f907681cd8b#code) accepts the proof when that call succeeds.

## Reviewer notes

### Mechanism

Risc0Verifier.verifyProof (lines 49-81) decodes (seal, blockImageId, aggregationImageId). It requires both image IDs to be trusted (lines 62, 64), then builds a journal digest from the commitment hash. Lines 77-80 staticcall riscoGroth16Verifier.verify(seal, aggregationImageId, journalDigest) and require success. riscoGroth16Verifier is an immutable set in the constructor (line 35). Per kev, this is the RISC Zero router, which routes to a BN254 Groth16 verifier. ZkRequiredVerifier uses this contract as the RISC0_RETH sub-proof. A forged Groth16 seal therefore passes, and with a forged SP1 proof or an SGX signature it finalizes a false L2 state on L1.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The image ID allowlist does not help: an attacker reuses the trusted image IDs and forges only the seal.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
