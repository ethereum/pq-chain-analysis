---
id: fluidvaultt1-3a0b7c88-oracle-committee-price
format: 2
title: "Fluid's WBTC / USDT vault lends on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged WBTC / USD report sets the price, letting a borrower take USDT; a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40#code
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
  source: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.VaultT1__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 115408933205694945500519642974112978205920813828891925746228614635465823233808
  says: "the vault's configuration word holds the oracle 0xff272430 above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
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
  call: "0xff272430e88b3f804d9e30886677a36021864cc4"
  fn: "FALLBACK_ORACLE_MAIN_SOURCE()(uint8)"
  is: 1
  says: "the oracle's only source is Chainlink"
  for: [what, evidence-2]
- id: oracle-path
  source: "0xff272430e88b3f804d9e30886677a36021864cc4"
  file: "contracts/oracle/implementations/fallbackOracleImpl.sol"
  line: 53
  has: "exchangeRate_ = _getChainlinkExchangeRate();"
  says: "with main source 1 the rate is the Chainlink rate alone"
  for: [what, evidence-2]
- id: oracle-feeds
  call: "0xff272430e88b3f804d9e30886677a36021864cc4"
  fn: "chainlinkOracleData()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [483622100118613212570115742245, "0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23", false, 1000160000000000000000000000, "0xf4030086522a5beea4988f8ca5b36dbc97bee88c", false, 48332470560150000000000000000000, "0x3e7d1eab13ad0104d2750b8863b489d65364e32d", true, 10004552371465587986501497]
  says: "the oracle reads Chainlink's WBTC / BTC, BTC / USD, USDT / USD proxies"
  for: [what, evidence-2, notes]
- id: feed-read
  source: "0xff272430e88b3f804d9e30886677a36021864cc4"
  file: "contracts/oracle/implementations/chainlinkOracleImpl.sol"
  line: 150
  has: "try feed_.latestRoundData() returns (uint80, int256 exchangeRate_, uint256, uint256, uint80) {"
  says: "the oracle takes the feed's latest answer with no bound or age check"
  for: [what, notes]
- id: feed1-desc
  call: "0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23"
  fn: "description()(string)"
  is: "WBTC / BTC"
  says: "the proxy names itself WBTC / BTC"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23"
  fn: "aggregator()(address)"
  is: "0xa5e3a55cea42b86560a5215094981c300899199d"
  says: "the proxy reads the OCR aggregator 0xa5e3a55c"
  for: [evidence-2]
- id: agg1-sig
  source: "0xa5e3a55cea42b86560a5215094981c300899199d"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: feed2-desc
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "description()(string)"
  is: "BTC / USD"
  says: "the proxy names itself BTC / USD"
  for: [evidence-2, notes]
- id: feed2-agg
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "aggregator()(address)"
  is: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  says: "the proxy reads the OCR aggregator 0x4a3411ac"
  for: [evidence-2]
- id: agg2-sig
  source: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: feed3-desc
  call: "0x3e7d1eab13ad0104d2750b8863b489d65364e32d"
  fn: "description()(string)"
  is: "USDT / USD"
  says: "the proxy names itself USDT / USD"
  for: [evidence-2, notes]
- id: feed3-agg
  call: "0x3e7d1eab13ad0104d2750b8863b489d65364e32d"
  fn: "aggregator()(address)"
  is: "0x9c41663bb8d6800c8050e2fbf98e86ad01c973e3"
  says: "the proxy reads the OCR aggregator 0x9c41663b"
  for: [evidence-2]
- id: agg3-sig
  source: "0x9c41663bb8d6800c8050e2fbf98e86ad01c973e3"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: ub-slot
  call: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
  data: "0xb7791bf2"
  is: "0x00000000000000000000000052aa899454998be5b000ad077a46bbe360f4e497000000000000000000000000324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d0000000000000000000000005ddf07980add152d518ae463269e1a97e93ee1a9000000000000000000000000bd6c8ee7cb9a13333e043c4d5fcf3ac125f7f8900000000000000000000000002260fac5e5542a773aa44fbcfedf7c193bc2c599000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec70000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000162f97bae778107453c9fa4e71a644cd0a05ed4723a03b3b8af2d1b088c870a29b0a7e0e74b40a947daf7b6df34c66be699f819f509940d1bd48c4d99bc5e3353cced4d9027e447be49346710e97d1ac98e24dd0a835c911711bf109a68bff013b87459b03fb7e9867563045f7e0ec457b8c9f7f1da7c09f90ac7e4950ef677c5e"
  says: "the vault's constants name its user borrow slot at the Liquidity layer, 0x87459b03…"
  for: [notes]
- id: ub-paused-bit
  source: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
  file: "contracts/libraries/liquiditySlotsLink.sol"
  line: 86
  has: "uint256 internal constant BITS_USER_BORROW_IS_PAUSED = 255;"
  says: "bit 255 of a user borrow word is the Liquidity layer's pause flag"
  for: [notes]
- id: ub-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0x87459b03fb7e9867563045f7e0ec457b8c9f7f1da7c09f90ac7e4950ef677c5e"
  is: "0x00000acc9b3d210054604e20d6335d1e000cf400000000000003c16755893401"
  says: "this vault's user borrow word has bit 255 clear and its borrow limits set: the Liquidity layer has not paused its borrowing"
  for: [notes]
- id: op-recent
  logs: "0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40"
  topic: "0xfef64760e30a41b9d5ba7dd65ff7236a61d89ed8b44c67a29e84db1a67513a1c"
  from: 26599690
  to: 26599690
  min: 1
  says: "the vault logged an operation (LogOperate) at block 26,599,690, 310 blocks before the card's block"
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
  args: ["0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "nor an auth on this vault"
  for: [notes, justification]
- id: fx-fee-auth
  selector: "0xef363ba369bd2140c5371c973da9542c08ba9f9f"
  fn: "updateOracle(address)"
  absent: true
  says: "the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch"
  for: [notes]
- id: held-wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args: ['0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40']
  is: 0
  says: The vault holds 0 WBTC at the block
  for: [notes]
- id: held-usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args: ['0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40']
  is: 0
  says: The vault holds 0 USDT at the block
  for: [notes]
- id: rescue-funds
  source: '0x5ddf07980add152d518ae463269e1a97e93ee1a9'
  file: contracts/protocols/vault/vaultT1/adminModule/main.sol
  line: 257
  has: 'function rescueFunds(address token_) external _verifyCaller {'
  says: The only token-moving admin function sends the vault's own balance to the Liquidity layer
  for: [notes]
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
  claims: "5095cbb84c91683511e2e9d2c6dc460abf1d46b0dc0106f1c1af1901f44453f3"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Source lines 422/455/677 and oracle checks show Chainlink-only ECDSA price; held 0 WBTC/USDT checked; path live (pause bit clear, op at 26599690); no team auth can switch oracle."
  claims: "16b57d8b9c1c1789ad5c495893ccbb77dda3b1696dd3c8abb856281a42be2679"
related: []
---

## What happens

Fluid's WBTC / USDT vault lends USDT against WBTC at its oracle's price. The oracle multiplies three Chainlink reports, WBTC / BTC, BTC / USD and USDT / USD, each signed by node keys with ECDSA, and takes their answer with no bound. A forged report lets a borrower take USDT.

## Evidence

- The [vault](https://etherscan.io/address/0x3a0b7c8840d74d39552ef53f586dd8c3d1234c40#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0xff272430e88b3f804d9e30886677a36021864cc4#code) takes the rate from three Chainlink proxies, [WBTC / BTC](https://etherscan.io/address/0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23#code), [BTC / USD](https://etherscan.io/address/0xf4030086522a5beea4988f8ca5b36dbc97bee88c#code) and [USDT / USD](https://etherscan.io/address/0x3e7d1eab13ad0104d2750b8863b489d65364e32d#code), with main source 1.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0xa5e3a55cea42b86560a5215094981c300899199d#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

operate (main.sol line 43) checks a position that borrows or withdraws against the rate from getExchangeRateOperate of the oracle stored in vaultVariables2 (line 422), refuses it above the collateral factor (line 455), and pays the borrow from the Liquidity layer (line 558). The FallbackCLRSOracle 0xff272430e88b3f804d9e30886677a36021864cc4 has main source 1: the rate is the product of three Chainlink answers (fallbackOracleImpl line 53), read with latestRoundData and no bound or age check (chainlinkOracleImpl line 150). The feeds are the WBTC / BTC proxy 0xfdfd9c85ad200c506cf9e21f1fd8dd01932fbb23 (aggregator 0xa5e3a55cea42b86560a5215094981c300899199d), the BTC / USD proxy 0xf4030086522a5beea4988f8ca5b36dbc97bee88c (aggregator 0x4a3411ac2948b33c69666b35cc6d055b27ea84f1) and the USDT / USD proxy 0x3e7d1eab13ad0104d2750b8863b489d65364e32d (aggregator 0x9c41663bb8d6800c8050e2fbf98e86ad01c973e3); each aggregator needs exactly f + 1 signatures (line 665), recovered with ecrecover (line 677). A forged low USDT / USD answer raises BTC's price in USDT, so a small WBTC deposit borrows USDT; a forged high answer lets liquidations take healthy positions.

### Checks

- Value basis held: at block 26,600,000 the vault holds 0 ETH, 0 WBTC and 0 USDT; deposits and loans sit in the Liquidity layer 0x52aa8994. The admin module's only sweep, rescueFunds (line 257), sends the vault's own balance to the Liquidity layer, so it is no exit for deposits. At the block the vault owed about 2.5 million USDT there against a borrow limit of about 8.8 million that expands with use (read from the Liquidity layer's user borrow slot, not a check). A forged price releases up to that limit.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- Vaults 21, 22, 29 and 30 use FallbackCLRSOracle with main source 1 (Chainlink only); vaults 14 and 15 use WstETHCLRS2UniV3CheckCLRSOracle with Chainlink as the main stETH / ETH source; vault 24 uses UniV3CheckCLRSOracle with Chainlink as the check source. Each is filed on its own.
- Path live: the vault has no pause; its Liquidity borrow word has the pause bit clear and limits set; last operation at block 26,599,690.
- No team key can switch the oracle: the team multisig holds no auth, the fee auth has no oracle switch, and the factory owner acts only for governance.
- eth_getCode at block 26,600,000: 23,759 bytes
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-11: checked by parithosh:01a257b2-5f1e: the open question answered as in #1458 (no team multisig holds an auth that can switch the oracle), MEDIUM kept; path live.
