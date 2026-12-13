---
id: fluidvaultt1-b4f3bf2d-oracle-committee-price
format: 2
title: "Fluid's wstETH / USDT vault trusts reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged stETH / ETH report sets the price, letting a borrower take USDT; a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0xb4f3bf2d96139563777c0231899ce06ee95cc946#code
  proxy_of:
  copies: 1
  family:
  upgradeable: config-only
  admin: "0x2386dc45added673317ef068992f19421b481f4c"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Switch the vault's oracle to one that no ECDSA-signed report can override, through a governance vote."
evidence_level: source
checks:
- id: vault-oracle-read
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.VaultT1__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 25637721420809789227648694119616490559825923747286710626288113241446983673616
  says: "the vault's configuration word holds the oracle 0x38ae6fa3 above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/protocols/vault/vaultT1/coreModule/constantVariables.sol"
  line: 31
  has: "address internal immutable ADMIN_IMPLEMENTATION;"
  says: "the admin module the vault delegates to is fixed in its code; only its settings change"
  for: [upgradeable]
- id: update-oracle
  source: "0x5ddf07980add152d518ae463269e1a97e93ee1a9"
  file: "contracts/protocols/vault/vaultT1/adminModule/main.sol"
  line: 237
  has: "function updateOracle(address newOracle_) public _updateExchangePrice _verifyCaller {"
  says: "the admin module replaces the vault's oracle"
  for: [justification, action, notes, upgradeable]
- id: tl-auth
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x2386dc45added673317ef068992f19421b481f4c"]
  is: true
  says: "Fluid's governance timelock 0x2386dc45 is a global auth of the vault factory"
  for: [justification, action, notes, admin]
- id: tl-gov
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: "0x0000000000000000000000002386dc45added673317ef068992f19421b481f4c"
  says: "the Liquidity proxy's admin is that timelock"
  for: [notes]
- id: oracle-main
  call: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  fn: "FALLBACK_ORACLE2_MAIN_SOURCE()(uint8)"
  is: 1
  says: "the oracle's stETH / ETH source is Chainlink only"
  for: [what, evidence-2]
- id: oracle-path
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/implementations/fallbackOracleImpl2.sol"
  line: 56
  has: "exchangeRate_ = _getChainlinkExchangeRate2();"
  says: "with main source 1 the stETH / ETH rate is the Chainlink rate alone"
  for: [what, evidence-2]
- id: oracle-feeds
  call: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  fn: "chainlinkOracleData2()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [999100000000000200000000000, "0x86392dc19c0b719886221c78ab11eb8cf5c52812", false, 999100000000000200000000000, "0x0000000000000000000000000000000000000000", false, 0, "0x0000000000000000000000000000000000000000", false, 0]
  says: "the stETH / ETH side reads the Chainlink STETH / ETH proxy"
  for: [what, evidence-2, notes]
- id: oracle-feeds-uni
  call: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  fn: "chainlinkOracleData()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [1473188222823420378, "0xee9f2375b4bdf6387aa8265dd4fb8f16512a1d46", true, 1473188222823420378, "0x0000000000000000000000000000000000000000", false, 0, "0x0000000000000000000000000000000000000000", false, 0]
  says: "the ETH / USDT check reads the Chainlink USDT / ETH proxy"
  for: [what, evidence-2, notes]
- id: oracle-combine
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/oracles/wstETHCLRS2UniV3CheckCLRSOracle.sol"
  line: 59
  has: "(exchangeRate_, ) = _getRateWithFallback2();"
  says: "the oracle starts from the stETH / ETH rate"
  for: [what, notes]
- id: oracle-check
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/oracles/uniV3CheckCLRSOracle.sol"
  line: 186
  has: "if (OracleUtils.isRateOutsideDelta(exchangeRate_, checkRate_, _RATE_CHECK_MAX_DELTA_PERCENT)) {"
  says: "the oracle compares the Uniswap rate with the Chainlink rate"
  for: [what, notes]
- id: oracle-cl-wins
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/oracles/uniV3CheckCLRSOracle.sol"
  line: 205
  has: "return checkRate_;"
  says: "when they differ by more than the tolerance, the oracle returns the Chainlink rate"
  for: [what, evidence-2]
- id: feed-read2
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/implementations/chainlinkOracleImpl2.sol"
  line: 153
  has: "try feed_.latestRoundData() returns (uint80, int256 exchangeRate_, uint256, uint256, uint80) {"
  says: "the stETH / ETH answer is read with no bound or age check"
  for: [what, notes]
- id: feed-read
  source: "0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22"
  file: "contracts/oracle/implementations/chainlinkOracleImpl.sol"
  line: 150
  has: "try feed_.latestRoundData() returns (uint80, int256 exchangeRate_, uint256, uint256, uint80) {"
  says: "the ETH / USDT answer is read with no bound or age check"
  for: [what, notes]
- id: feed1-desc
  call: "0x86392dc19c0b719886221c78ab11eb8cf5c52812"
  fn: "description()(string)"
  is: "STETH / ETH"
  says: "the proxy names itself STETH / ETH"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0x86392dc19c0b719886221c78ab11eb8cf5c52812"
  fn: "aggregator()(address)"
  is: "0xc9c8efa84eab332d1950e5ba0a913b090775825c"
  says: "the proxy reads the OCR aggregator 0xc9c8efa8"
  for: [evidence-2]
- id: agg1-sig
  source: "0xc9c8efa84eab332d1950e5ba0a913b090775825c"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: feed2-desc
  call: "0xee9f2375b4bdf6387aa8265dd4fb8f16512a1d46"
  fn: "description()(string)"
  is: "USDT / ETH"
  says: "the proxy names itself USDT / ETH"
  for: [evidence-2, notes]
- id: feed2-agg
  call: "0xee9f2375b4bdf6387aa8265dd4fb8f16512a1d46"
  fn: "aggregator()(address)"
  is: "0x0b539d864c16398dcc7353521c62186380de6b56"
  says: "the proxy reads the OCR aggregator 0x0b539d86"
  for: [evidence-2]
- id: agg2-sig
  source: "0x0b539d864c16398dcc7353521c62186380de6b56"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: ub-slot
  call: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  data: "0xb7791bf2"
  is: "0x00000000000000000000000052aa899454998be5b000ad077a46bbe360f4e497000000000000000000000000324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d0000000000000000000000005ddf07980add152d518ae463269e1a97e93ee1a9000000000000000000000000bd6c8ee7cb9a13333e043c4d5fcf3ac125f7f8900000000000000000000000007f39c581f595b53c5cb19bd0b3f8da6c935e2ca0000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec700000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000fc24eaceff5753c99066a839532d708a8661af7a9b01d44d0cd915c53969eb7250a7e0e74b40a947daf7b6df34c66be699f819f509940d1bd48c4d99bc5e3353cd9eb36a0ef7b9198dfa735bc5e4fcc9dba56c336c2846edfaccec9f48ee3e64a0981a7433d7a3e59ed9e73bad0c857a5669949e0cd012764968517150e606833"
  says: "the vault's constants name its user borrow slot at the Liquidity layer, 0x0981a743…"
  for: [notes]
- id: ub-paused-bit
  source: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  file: "contracts/libraries/liquiditySlotsLink.sol"
  line: 86
  has: "uint256 internal constant BITS_USER_BORROW_IS_PAUSED = 255;"
  says: "bit 255 of a user borrow word is the Liquidity layer's pause flag"
  for: [notes]
- id: ub-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0x0981a7433d7a3e59ed9e73bad0c857a5669949e0cd012764968517150e606833"
  is: "0x00000dd0935b210054604e20d62e7f5e000d6c0000000000000225f1e6a78001"
  says: "this vault's user borrow word has bit 255 clear and its borrow limits set: the Liquidity layer has not paused its borrowing"
  for: [notes]
- id: op-recent
  logs: "0xb4f3bf2d96139563777c0231899ce06ee95cc946"
  topic: "0xfef64760e30a41b9d5ba7dd65ff7236a61d89ed8b44c67a29e84db1a67513a1c"
  from: 26581604
  to: 26581604
  min: 1
  says: "the vault logged an operation (LogOperate) at block 26,581,604, 18,396 blocks before the card's block"
  for: [notes]
- id: fx-owner
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "owner()(address)"
  is: "0xb031913cb7ad81b8a4ba412b471c2da69bea410b"
  says: "the vault factory's owner is the VaultFactoryOwner wrapper 0xb031913c"
  for: [notes]
- id: fx-gov-auth
  source: "0xb031913cb7ad81b8a4ba412b471c2da69bea410b"
  file: "ownerWrapper.sol"
  line: 137
  has: "function setGlobalAuth(address globalAuth_, bool allowed_) external onlyGovernance {"
  says: "the wrapper grants factory auths only for governance"
  for: [notes, justification]
- id: fx-gov-spell
  source: "0xb031913cb7ad81b8a4ba412b471c2da69bea410b"
  file: "ownerWrapper.sol"
  line: 152
  has: "function spell(address target_, bytes memory data_) external onlyGovernance returns (bytes memory) {"
  says: "and runs arbitrary calls only for governance"
  for: [notes]
- id: fx-team-global
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isGlobalAuth(address)(bool)"
  args: ["0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "Fluid's team multisig 0x4f6f977a holds no global auth"
  for: [notes, justification]
- id: fx-team-vault
  call: "0x324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d"
  fn: "isVaultAuth(address,address)(bool)"
  args: ["0xb4f3bf2d96139563777c0231899ce06ee95cc946", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "nor an auth on this vault"
  for: [notes, justification]
- id: fx-fee-auth
  selector: "0xef363ba369bd2140c5371c973da9542c08ba9f9f"
  fn: "updateOracle(address)"
  absent: true
  says: "the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch"
  for: [notes]
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4f3bf2d96139563777c0231899ce06ee95cc946'
  is: 0
  says: The vault holds 0 USDT at the block
  for:
  - notes
- id: held-wsteth
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4f3bf2d96139563777c0231899ce06ee95cc946'
  is: 0
  says: The vault holds 0 wstETH at the block
  for:
  - notes
- id: held-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4f3bf2d96139563777c0231899ce06ee95cc946'
  is: 0
  says: The vault holds 0 WETH at the block
  for:
  - notes
- id: held-steth
  call: '0xae7ab96520de3a18e5e111b5eaab095312d7fe84'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb4f3bf2d96139563777c0231899ce06ee95cc946'
  is: 0
  says: The vault holds 0 stETH at the block
  for:
  - notes
- id: rescue-funds
  source: '0x5ddf07980add152d518ae463269e1a97e93ee1a9'
  file: contracts/protocols/vault/vaultT1/adminModule/main.sol
  line: 257
  has: function rescueFunds(address token_) external _verifyCaller {
  says: 'the admin module’s rescue function sends stuck tokens to the Liquidity layer, not to a caller'
  for:
  - justification
  - notes
sources:
- who: "skylenet:T-01a261a8-afe2-7050-b202-8f890a6550ef"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: vault reads its oracle per borrow (main.sol 422, 455); oracle takes Chainlink OCR answers recovered by ecrecover; no team auth can switch it (fx checks); path live (pause bit clear, recent operation)"
  claims: "144fc0a2957671e1436dab9e69bec19272e7f22f83b5b41e99183150b460743a"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Oracle reads (main.sol 422/455, fallbackOracleImpl2 56, uniV3Check 186/205) and OCR ecrecover (OCR2Aggregator 677) hold; path live (pause bit clear, op at 26,581,604); no team auth."
  claims: "aa7254aab49c8309dafec2b05ae1b7845780e894ace8c5f19f0db2a6706e1196"
related: []
---

## What happens

Fluid's wstETH / USDT vault lends USDT against wstETH at its oracle's price. The oracle multiplies the wstETH rate, a Chainlink stETH / ETH report and an ETH / USDT rate that Chainlink overrides when Uniswap differs by over 3%, all signed with ECDSA. A forged report lets a borrower take USDT.

## Evidence

- The [vault](https://etherscan.io/address/0xb4f3bf2d96139563777c0231899ce06ee95cc946#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22#code) takes the stETH / ETH rate from the [STETH / ETH](https://etherscan.io/address/0x86392dc19c0b719886221c78ab11eb8cf5c52812#code) Chainlink proxy and the ETH / USDT rate from the [USDT / ETH](https://etherscan.io/address/0xee9f2375b4bdf6387aa8265dd4fb8f16512a1d46#code) proxy when Uniswap disagrees by over 3%.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0xc9c8efa84eab332d1950e5ba0a913b090775825c#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

operate (main.sol line 43) checks a position that borrows or withdraws against the rate from getExchangeRateOperate of the oracle stored in vaultVariables2 (line 422), refuses it above the collateral factor (line 455), and pays the borrow from the Liquidity layer (line 558). The WstETHCLRS2UniV3CheckCLRSOracle 0x38ae6fa3d6376d86d1ee591364cd4b45c99ade22 takes the stETH / ETH rate from Chainlink only (fallbackOracleImpl2 line 56, main source 1), then multiplies it by the wstETH rate and by an ETH / USDT rate from a Uniswap average checked against Chainlink (uniV3CheckCLRSOracle lines 186, 205: Chainlink wins above a 3% gap). The answers are read with latestRoundData and no bound or age check (chainlinkOracleImpl2 line 153, chainlinkOracleImpl line 150). The feeds are the STETH / ETH proxy 0x86392dc19c0b719886221c78ab11eb8cf5c52812 (aggregator 0xc9c8efa84eab332d1950e5ba0a913b090775825c) and the USDT / ETH proxy 0xee9f2375b4bdf6387aa8265dd4fb8f16512a1d46 (aggregator 0x0b539d864c16398dcc7353521c62186380de6b56); each aggregator needs exactly f + 1 signatures (line 665), recovered with ecrecover (line 677). A forged low USDT / ETH answer raises ETH's price, so a small wstETH deposit borrows USDT; a forged high answer lets liquidations take healthy positions.

### Checks

- Value basis held: the vault holds no ETH, USDT, wstETH, WETH or stETH (other tokens not read); admin rescueFunds (line 257) sends stuck tokens to the Liquidity layer; deposits and loans sit in the Liquidity layer 0x52aa8994. At block 26,600,000 the vault owed about 1.5 million USDT there against a borrow limit of about 9.1 million that expands with use. A forged price releases up to that limit.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- Vaults 21, 22, 29 and 30 use FallbackCLRSOracle with main source 1 (Chainlink only); vaults 14 and 15 use WstETHCLRS2UniV3CheckCLRSOracle with Chainlink as the main stETH / ETH source; vault 24 uses UniV3CheckCLRSOracle with Chainlink as the check source. Each is filed on its own.
- Path live: its Liquidity borrow word has the pause bit clear and limits set; last operation at block 26,581,604.
- No team key can switch the oracle: the team multisig holds no auth, the fee auth has no oracle switch, and the factory owner acts only for governance.
- eth_getCode at block 26,600,000: 23,759 bytes
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-11: checked by parithosh:01a257b2-5f1e: the open question answered as in #1458 (no team multisig holds an auth that can switch the oracle), MEDIUM kept; path live.
