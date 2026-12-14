---
id: commitmentverifier-a45aca86-privacy-pool-groth16
format: 2
title: 0xbow ragequit verifier accepts proofs a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: Forged ragequit proofs release pool funds; the verifier is fixed, so the fix is a new pool, and
  depositors can move.
category: classical-exposure
pattern: PQ-7
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  name: CommitmentVerifier
  project: 0xbow
  code: verified
  code_url: https://etherscan.io/address/0xa45aca8604a73d80c551faad6355a5c3a5565ec6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 8321990
  whose: users
  basis: escrow
activity:
  txs_90d: 57
impact: funds-loss
action: Register new pools with a hash-based (STARK/WHIR) ragequit verifier, and tell depositors to ragequit and move
  across.
evidence_level: source
checks:
- id: escrow-depositor
  source: '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  file: src/contracts/PrivacyPool.sol
  line: 135
  has: if (depositors[_label] != msg.sender) revert OnlyOriginalDepositor();
  says: A ragequit caller must have deposited under the public label.
  for: [notes, whose]
- id: escrow-proof
  source: '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  file: src/contracts/PrivacyPool.sol
  line: 138
  has: if (!RAGEQUIT_VERIFIER.verifyProof(_proof.pA, _proof.pB, _proof.pC, _proof.pubSignals)) revert InvalidProof();
  says: The pool checks its configured ragequit verifier before releasing funds.
  for: [notes]
- id: escrow-payout
  source: '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  file: src/contracts/PrivacyPool.sol
  line: 147
  has: _push(msg.sender, _proof.value());
  says: The pool pays the value in the proof's public signals.
  for: [notes]
- id: escrow-fixed-verifier
  source: '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  file: src/contracts/State.sol
  line: 48
  has: IVerifier public immutable RAGEQUIT_VERIFIER;
  says: The pool fixes this verifier at construction.
  for: [notes]
- id: escrow-verifier-1
  call: '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-1
  call: '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  fn: ASSET()(address)
  is: '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-1
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  is: '699901900812579781848'
  says: ETH held by this pool, in wei.
  for:
  - notes
- id: escrow-verifier-2
  call: '0x05e4dbd71b56861eed2aaa12d00a797f04b5d3c0'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-2
  call: '0x05e4dbd71b56861eed2aaa12d00a797f04b5d3c0'
  fn: ASSET()(address)
  is: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-2
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x05e4dbd71b56861eed2aaa12d00a797f04b5d3c0'
  is: '2482620840000000000000'
  says: USDS held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-3
  call: '0xbbda2173cdfea1c3bd7f2908798f1265301d750c'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-3
  call: '0xbbda2173cdfea1c3bd7f2908798f1265301d750c'
  fn: ASSET()(address)
  is: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-3
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0xbbda2173cdfea1c3bd7f2908798f1265301d750c'
  is: '1250000000000000000000'
  says: sUSDS held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-4
  call: '0x1c31c03b8cb2ee674d0f11de77135536db828257'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-4
  call: '0x1c31c03b8cb2ee674d0f11de77135536db828257'
  fn: ASSET()(address)
  is: '0x6b175474e89094c44da98b954eedeac495271d0f'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-4
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1c31c03b8cb2ee674d0f11de77135536db828257'
  is: '780002500000000000000'
  says: DAI held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-5
  call: '0xe859c0bd25f260baee534fb52e307d3b64d24572'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-5
  call: '0xe859c0bd25f260baee534fb52e307d3b64d24572'
  fn: ASSET()(address)
  is: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-5
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe859c0bd25f260baee534fb52e307d3b64d24572'
  is: '6598015998378'
  says: USDT held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-6
  call: '0xb419c2867ab3cbc78921660cb95150d95a94ce86'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-6
  call: '0xb419c2867ab3cbc78921660cb95150d95a94ce86'
  fn: ASSET()(address)
  is: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-6
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb419c2867ab3cbc78921660cb95150d95a94ce86'
  is: '399380908901'
  says: USDC held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-7
  call: '0x1a604e9dfa0efdc7ffda378af16cb81243b61633'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-7
  call: '0x1a604e9dfa0efdc7ffda378af16cb81243b61633'
  fn: ASSET()(address)
  is: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-7
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1a604e9dfa0efdc7ffda378af16cb81243b61633'
  is: '26139260468749999960'
  says: wstETH held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-8
  call: '0xf973f4b180a568157cd7a0e6006449139e6bfc32'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-8
  call: '0xf973f4b180a568157cd7a0e6006449139e6bfc32'
  fn: ASSET()(address)
  is: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-8
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf973f4b180a568157cd7a0e6006449139e6bfc32'
  is: '5538000'
  says: WBTC held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-9
  call: '0xe6d36b33b00a7c0cb0c2a8d39d07e7db0c526abc'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-9
  call: '0xe6d36b33b00a7c0cb0c2a8d39d07e7db0c526abc'
  fn: ASSET()(address)
  is: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-9
  call: '0x4c9edd5852cd905f086c759e8383e09bff1e68b3'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe6d36b33b00a7c0cb0c2a8d39d07e7db0c526abc'
  is: '0'
  says: USDe held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-10
  call: '0xc0a8bc0f4f982b4d4f1ffae8f4fccb58c9b29c98'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-10
  call: '0xc0a8bc0f4f982b4d4f1ffae8f4fccb58c9b29c98'
  fn: ASSET()(address)
  is: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-10
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc0a8bc0f4f982b4d4f1ffae8f4fccb58c9b29c98'
  is: '1350000000000000000000'
  says: USD1 held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-11
  call: '0xc6c769fac7aabeadd31a03fae5ca0ec5b4c50f84'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-11
  call: '0xc6c769fac7aabeadd31a03fae5ca0ec5b4c50f84'
  fn: ASSET()(address)
  is: '0xcacd6fd266af91b8aed52accc382b4e165586e29'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-11
  call: '0xcacd6fd266af91b8aed52accc382b4e165586e29'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc6c769fac7aabeadd31a03fae5ca0ec5b4c50f84'
  is: '10080000000000000000000'
  says: frxUSD held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-12
  call: '0x7d2959bcfb936a84531518e8391ddba844e03ebe'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-12
  call: '0x7d2959bcfb936a84531518e8391ddba844e03ebe'
  fn: ASSET()(address)
  is: '0xdcee70654261af21c44c093c300ed3bb97b78192'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-12
  call: '0xdcee70654261af21c44c093c300ed3bb97b78192'
  fn: balanceOf(address)(uint256)
  args:
  - '0x7d2959bcfb936a84531518e8391ddba844e03ebe'
  is: '2065300000000000000'
  says: wOETH held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-13
  call: '0xd14f4b36e1d1d98c218db782c49149876042bc56'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-13
  call: '0xd14f4b36e1d1d98c218db782c49149876042bc56'
  fn: ASSET()(address)
  is: '0x085780639cc2cacd35e474e71f4d000e2405d8f6'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-13
  call: '0x085780639cc2cacd35e474e71f4d000e2405d8f6'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd14f4b36e1d1d98c218db782c49149876042bc56'
  is: '710674330000000000000'
  says: fxUSD held by this pool, in raw token units.
  for:
  - notes
- id: escrow-verifier-14
  call: '0xb4b5fd38fd4788071d7287e3cb52948e0d10b23e'
  fn: RAGEQUIT_VERIFIER()(address)
  is: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  says: The pool verifier getter returns this card's address.
  for:
  - notes
- id: escrow-asset-14
  call: '0xb4b5fd38fd4788071d7287e3cb52948e0d10b23e'
  fn: ASSET()(address)
  is: '0x6440f144b7e50d6a8439336510312d2f54beb01d'
  says: The pool pays this asset.
  for:
  - notes
- id: escrow-balance-14
  call: '0x6440f144b7e50d6a8439336510312d2f54beb01d'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4b5fd38fd4788071d7287e3cb52948e0d10b23e'
  is: '49826431421042130704182'
  says: BOLD held by this pool, in raw token units.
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
- id: escrow-symbol-usd1
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
  fn: symbol()(string)
  is: USD1
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usd1
  call: '0x8d0d000ee44948fc98c9b98a4fa4921476f08b0d'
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
- id: escrow-symbol-usds
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
  fn: symbol()(string)
  is: USDS
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-usds
  call: '0xdc035d45d973e3ec169d2276ddab16f1e407384f'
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
- id: escrow-symbol-susds
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: symbol()(string)
  is: sUSDS
  says: The priced token has the symbol required by tools/tokens.json.
  for:
  - notes
- id: escrow-decimals-susds
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: decimals()(uint8)
  is: 18
  says: Decimal scale used to value the token balance.
  for:
  - notes
- id: escrow-rate-susds
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: convertToAssets(uint256)(uint256)
  args:
  - 1000000000000000000
  is: '1116720867375558579'
  says: Conversion to USDS used by new_finding.Value.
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
- id: escrow-feed-1-pair
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: description()(string)
  is: BTC / USD
  says: Chainlink price pair for the BTC / USD conversion.
  for:
  - notes
- id: escrow-feed-1-decimals
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-1-round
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
- id: escrow-feed-2-pair
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: description()(string)
  is: DAI / USD
  says: Chainlink price pair for the DAI / USD conversion.
  for:
  - notes
- id: escrow-feed-2-decimals
  call: '0xaed0c38402a5d19df6e4c03f4e2dced6e29c1ee9'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-2-round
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
- id: escrow-feed-3-pair
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: description()(string)
  is: ETH / USD
  says: Chainlink price pair for the ETH / USD conversion.
  for:
  - notes
- id: escrow-feed-3-decimals
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-3-round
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
- id: escrow-feed-4-pair
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: description()(string)
  is: STETH / USD
  says: Chainlink price pair for the STETH / USD conversion.
  for:
  - notes
- id: escrow-feed-4-decimals
  call: '0xcfe54b5cd566ab89272946f602d76ea879cab4a8'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-4-round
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
- id: escrow-feed-5-pair
  call: '0xf0d9bb015cd7bfab877b7156146dc09bf461370d'
  fn: description()(string)
  is: USD1 / USD
  says: Chainlink price pair for the USD1 / USD conversion.
  for:
  - notes
- id: escrow-feed-5-decimals
  call: '0xf0d9bb015cd7bfab877b7156146dc09bf461370d'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-5-round
  call: '0xf0d9bb015cd7bfab877b7156146dc09bf461370d'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709552187'
  - '99861196'
  - '1794929166'
  - '1794929183'
  - '18446744073709552187'
  says: Pinned USD1 / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-6-pair
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: description()(string)
  is: USDC / USD
  says: Chainlink price pair for the USDC / USD conversion.
  for:
  - notes
- id: escrow-feed-6-decimals
  call: '0x8fffffd4afb6115b954bd326cbe7b4ba576818f6'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-6-round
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
- id: escrow-feed-7-pair
  call: '0xff30586cd0f29ed462364c7e81375fc0c71219b1'
  fn: description()(string)
  is: USDS / USD
  says: Chainlink price pair for the USDS / USD conversion.
  for:
  - notes
- id: escrow-feed-7-decimals
  call: '0xff30586cd0f29ed462364c7e81375fc0c71219b1'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-7-round
  call: '0xff30586cd0f29ed462364c7e81375fc0c71219b1'
  fn: latestRoundData()(uint80,int256,uint256,uint256,uint80)
  is:
  - '18446744073709554278'
  - '99998291'
  - '1794959758'
  - '1794959783'
  - '18446744073709554278'
  says: Pinned USDS / USD round; positive answer and at most two days old, as new_finding.Value requires.
  for:
  - notes
- id: escrow-feed-8-pair
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: description()(string)
  is: USDT / USD
  says: Chainlink price pair for the USDT / USD conversion.
  for:
  - notes
- id: escrow-feed-8-decimals
  call: '0x3e7d1eab13ad0104d2750b8863b489d65364e32d'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-8-round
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
- id: escrow-feed-9-pair
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: description()(string)
  is: WBTC / BTC
  says: Chainlink price pair for the WBTC / BTC conversion.
  for:
  - notes
- id: escrow-feed-9-decimals
  call: '0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23'
  fn: decimals()(uint8)
  is: 8
  says: Decimal scale of the Chainlink price.
  for:
  - notes
- id: escrow-feed-9-round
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
- id: c1
  source: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  file: src/contracts/verifiers/CommitmentVerifier.sol
  line: 69
  has: function verifyProof(uint256[2] calldata _pA, uint256[2][2] calldata _pB, uint256[2] calldata _pC, uint256[4]
    calldata _pubSignals) public view returns (bool) {
  says: verifyProof takes a Groth16 proof and four public signals.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c2
  source: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  file: src/contracts/verifiers/CommitmentVerifier.sol
  line: 86
  has: success := staticcall(sub(gas(), 2000), 7, mIn, 96, mIn, 64)
  says: The ecMul precompile is used to build vk_x.
  for:
  - evidence-3
- id: c3
  source: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  file: src/contracts/verifiers/CommitmentVerifier.sol
  line: 96
  has: success := staticcall(sub(gas(), 2000), 6, mIn, 128, pR, 64)
  says: The ecAdd precompile is used to build vk_x.
  for:
  - evidence-3
- id: c4
  source: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  file: src/contracts/verifiers/CommitmentVerifier.sol
  line: 164
  has: let success := staticcall(sub(gas(), 2000), 8, _pPairing, 768, _pPairing, 0x20)
  says: The BN254 pairing precompile decides validity.
  for:
  - action
  - evidence-1
  - justification
  - what
- id: vk
  source: '0xa45aca8604a73d80c551faad6355a5c3a5565ec6'
  file: src/contracts/verifiers/CommitmentVerifier.sol
  has: uint256 constant deltax1
  line: 41
  says: The Groth16 verifying key (delta) is a hard-coded constant.
  for:
  - evidence-2
  - justification
  - what
- id: ragequit-open
  source: '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  file: src/contracts/PrivacyPool.sol
  lines: [132, 138]
  has: if (depositors[_label] != msg.sender) revert OnlyOriginalDepositor();
  says: ragequit is open to the original depositor of a label, and its only other gate is this verifier
  for: [justification, action, notes]
- id: asp-gate
  source: '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  file: src/contracts/PrivacyPool.sol
  lines: [43, 59]
  has: if (_proof.ASPRoot() != ENTRYPOINT.latestRoot()) revert IncorrectASPRoot();
  says: the ASP root gates withdraw, not ragequit
  for: [justification, notes]
- id: dead-stops-deposits
  source: '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  file: src/contracts/PrivacyPool.sol
  lines: [86, 88]
  has: if (dead) revert PoolIsDead();
  says: winding a pool down stops deposits only; withdraw and ragequit do not read dead
  for: [justification, action, notes]
- id: eth-pool-dead
  call: '0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb'
  fn: 'dead()(bool)'
  is: false
  says: the ETH pool is not wound down at the block
  for: [justification, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: review (Review01)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: CRITICAL
reviews:
- who: "parithosh:01a257b2-4e96, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 14 pools return this fixed verifier; PrivacyPool.sol:132-147 pays the proof value after checking the depositor. Pinned balances and Chainlink/rate reads establish $8,321,990 escrow."
  claims: "5f685a9472973e3948753f831aa332788a6a252bb3628369a952e4294ba46804"
- who: "skylenet:T-01a26ca1-4e26-7438-8094-b2314e0230d4, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: A ragequit caller must have deposited under the public label., and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "1ac7625baa617159c575bdb136a395960bd76b2f41298ed4141ad7b7e6ec46c5"
- who: "skylenet:T-01a274d6-aadc-767e-be17-bb5afe2baf00"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-run at block 26,438,999; ragequit (PrivacyPool.sol 132-138) needs only the original depositor and this verifier, with no ASP root, pause or deadline, so the new-pool fix holds."
  claims: "b28c44123ee57773c5fb9bc0cc3a6a255a73ee7b2be4a9dbf32792504cc28f81"
related: []
---

## What happens

This contract checks Groth16 ragequit proofs for 0xbow Privacy Pools against a verifying key hard-coded on BN254. A quantum attacker who recovers the setup trapdoor from that key can make proofs for any public signals, which the pools accept as valid ragequits.

## Evidence

- [verifyProof](https://etherscan.io/address/0xa45aca8604a73d80c551faad6355a5c3a5565ec6#code) returns true when a BN254 pairing check passes.
- [The verifying key](https://etherscan.io/address/0xa45aca8604a73d80c551faad6355a5c3a5565ec6#code) is stored as constants in the code, with no setter.
- [g1_mulAccC](https://etherscan.io/address/0xa45aca8604a73d80c551faad6355a5c3a5565ec6#code) folds the public signals into the key with BN254 precompiles.

## Reviewer notes

### Mechanism

verifyProof (line 69) range-checks the four public signals (lines 174-180). checkPairing (line 104) then builds vk_x from IC0..IC4 using the ecMul and ecAdd precompiles (lines 86, 96, 113-119). It then runs pairing precompile 8 (line 164) over -A, B, alpha1, beta2, vk_x, gamma2, C and delta2. All key points are constants (lines 31-60), so the key cannot be changed. With the trapdoor recovered from the key by discrete log on BN254, a prover can satisfy the pairing for arbitrary public signals. The pools then pay out the false value through ragequit. Per kev, these pools fix this verifier as an immutable at construction. Every depositor can leave before the trapdoor is used: ragequit is open to the original depositor of a label, with no ASP check, no pause and no deadline, and winding a pool down stops deposits only (line 88). The ASP root gates withdraw alone (line 59).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The contract has no proxy, owner or holdings of its own.
- Escrow: pools 0xf241d57c6debae225c0f2e6ea1529373c9a9c9fb, 0x05e4dbd71b56861eed2aaa12d00a797f04b5d3c0, 0xbbda2173cdfea1c3bd7f2908798f1265301d750c, 0x1c31c03b8cb2ee674d0f11de77135536db828257, 0xe859c0bd25f260baee534fb52e307d3b64d24572, 0xb419c2867ab3cbc78921660cb95150d95a94ce86, 0x1a604e9dfa0efdc7ffda378af16cb81243b61633, 0xf973f4b180a568157cd7a0e6006449139e6bfc32, 0xe6d36b33b00a7c0cb0c2a8d39d07e7db0c526abc, 0xc0a8bc0f4f982b4d4f1ffae8f4fccb58c9b29c98, 0xc6c769fac7aabeadd31a03fae5ca0ec5b4c50f84, 0x7d2959bcfb936a84531518e8391ddba844e03ebe, 0xd14f4b36e1d1d98c218db782c49149876042bc56 and 0xb4b5fd38fd4788071d7287e3cb52948e0d10b23e return this address from RAGEQUIT_VERIFIER(). PrivacyPool.sol:132-147 checks an original depositor's proof before paying its public value; State.sol:48 fixes the verifier. Sum their ETH/ASSET balances with new_finding.Value's pinned prices and conversion rates; frxUSD, wOETH, fxUSD and BOLD lack a tokens.json price and are excluded. The withdrawal verifier guards the same funds: the two escrow values are not additive.
- Exits, re-read for the re-rating: ragequit's gates are the original depositor (PrivacyPool.sol 135), this verifier (138), a commitment in the state tree and an unspent nullifier; it reads no ASP root, no pause and no deadline. withdraw adds the ASP-root check (43-59). winding a pool down sets only the flag that deposit checks (86-88), and the ETH pool is not wound down at the block.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-12: value.whose set to users and backed by the source line that pays only a depositor under the label (task #2225).
- 2026-12-14: re-rated CRITICAL to MEDIUM at step 3 on the lead's ruling on #2636 (15:23): ragequit lets every depositor leave before a CRQC exists, so the fix is a new deployment users move to. The old rating was CRITICAL.
