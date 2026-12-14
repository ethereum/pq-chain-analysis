---
id: fluidvaultt1-01c7c1c4-oracle-committee-price
format: 2
title: "Fluid's cbBTC / USDC vault lends on reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged BTC / USD report sets the price, letting a borrower take USDC; a governance vote can switch the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0x01c7c1c41dea58b043e700efb23dc077f12a125e#code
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
  source: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.VaultT1__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 25789133176571389839960806492804444298844115917504566062942392657267508913936
  says: "the vault's configuration word holds the oracle 0x390421d1 above bit 96"
  for: [what, evidence-2, notes]
- id: vault-auth
  source: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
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
  call: "0x390421d1fe8e238ffd9ef86563cbf76f348cdd92"
  fn: "FALLBACK_ORACLE_MAIN_SOURCE()(uint8)"
  is: 1
  says: "the oracle's only source is Chainlink"
  for: [what, evidence-2]
- id: oracle-path
  source: "0x390421d1fe8e238ffd9ef86563cbf76f348cdd92"
  file: "contracts/oracle/implementations/fallbackOracleImpl.sol"
  line: 53
  has: "exchangeRate_ = _getChainlinkExchangeRate();"
  says: "with main source 1 the rate is the Chainlink rate alone"
  for: [what, evidence-2]
- id: oracle-feeds
  call: "0x390421d1fe8e238ffd9ef86563cbf76f348cdd92"
  fn: "chainlinkOracleData()(uint256,address,bool,uint256,address,bool,uint256,address,bool,uint256)"
  is: [483355911059117976656572914811, "0xf4030086522a5beea4988f8ca5b36dbc97bee88c", false, 48332470560150000000000000000000, "0x8fffffd4afb6115b954bd326cbe7b4ba576818f6", true, 10000645641682627030401082, "0x0000000000000000000000000000000000000000", false, 0]
  says: "the oracle reads Chainlink's BTC / USD, USDC / USD proxies"
  for: [what, evidence-2, notes]
- id: feed-read
  source: "0x390421d1fe8e238ffd9ef86563cbf76f348cdd92"
  file: "contracts/oracle/implementations/chainlinkOracleImpl.sol"
  line: 150
  has: "try feed_.latestRoundData() returns (uint80, int256 exchangeRate_, uint256, uint256, uint80) {"
  says: "the oracle takes the feed's latest answer with no bound or age check"
  for: [what, notes]
- id: feed1-desc
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "description()(string)"
  is: "BTC / USD"
  says: "the proxy names itself BTC / USD"
  for: [evidence-2, notes]
- id: feed1-agg
  call: "0xf4030086522a5beea4988f8ca5b36dbc97bee88c"
  fn: "aggregator()(address)"
  is: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  says: "the proxy reads the OCR aggregator 0x4a3411ac"
  for: [evidence-2]
- id: agg1-sig
  source: "0x4a3411ac2948b33c69666b35cc6d055b27ea84f1"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: feed2-desc
  call: "0x8fffffd4afb6115b954bd326cbe7b4ba576818f6"
  fn: "description()(string)"
  is: "USDC / USD"
  says: "the proxy names itself USDC / USD"
  for: [evidence-2, notes]
- id: feed2-agg
  call: "0x8fffffd4afb6115b954bd326cbe7b4ba576818f6"
  fn: "aggregator()(address)"
  is: "0x54bcc589d9743e521c64233706fc8cb36d275b07"
  says: "the proxy reads the OCR aggregator 0x54bcc589"
  for: [evidence-2]
- id: agg2-sig
  source: "0x54bcc589d9743e521c64233706fc8cb36d275b07"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2, evidence-3]
- id: ub-slot
  call: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
  data: "0xb7791bf2"
  is: "0x00000000000000000000000052aa899454998be5b000ad077a46bbe360f4e497000000000000000000000000324c5dc1fc42c7a4d43d92df1eba58a54d13bf2d0000000000000000000000005ddf07980add152d518ae463269e1a97e93ee1a9000000000000000000000000bd6c8ee7cb9a13333e043c4d5fcf3ac125f7f890000000000000000000000000cbb7c0000ab88b473b1f5afd9ef808440eed33bf000000000000000000000000a0b86991c6218b36c1d19d4a2e9eb0ce3606eb4800000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000001d65712334a6cd5c4420e4fbfbf777a12bad4b6cb599c88eddb329888a71aba446a8e1248eddf82e10c0adc6c737b6d8da17674abf51801ea5a4549f41c2dfdf212ebbcaf6324c5f323b9317aa86d62bf97fa40c11d9ebb9e91cb8e1a17953b698d240401caf737f0a489a90b8f59c9bd149f9252e45426d83b80184a6f2f7bdc6"
  says: "the vault's constants name its user borrow slot at the Liquidity layer, 0xd240401c…"
  for: [notes]
- id: ub-paused-bit
  source: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
  file: "contracts/libraries/liquiditySlotsLink.sol"
  line: 86
  has: "uint256 internal constant BITS_USER_BORROW_IS_PAUSED = 255;"
  says: "bit 255 of a user borrow word is the Liquidity layer's pause flag"
  for: [notes]
- id: ub-word
  storage: "0x52aa899454998be5b000ad077a46bbe360f4e497"
  slot: "0xd240401caf737f0a489a90b8f59c9bd149f9252e45426d83b80184a6f2f7bdc6"
  is: "0x00000a909b2e210054604e20d6338346000cb800000000000001d0ef8dd03a01"
  says: "this vault's user borrow word has bit 255 clear and its borrow limits set: the Liquidity layer has not paused its borrowing"
  for: [notes]
- id: op-recent
  logs: "0x01c7c1c41dea58b043e700efb23dc077f12a125e"
  topic: "0xfef64760e30a41b9d5ba7dd65ff7236a61d89ed8b44c67a29e84db1a67513a1c"
  from: 26595186
  to: 26595186
  min: 1
  says: "the vault logged an operation (LogOperate) at block 26,595,186, 4,814 blocks before the card's block"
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
  args: ["0x01c7c1c41dea58b043e700efb23dc077f12a125e", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
  is: false
  says: "nor an auth on this vault"
  for: [notes, justification]
- id: fx-fee-auth
  selector: "0xef363ba369bd2140c5371c973da9542c08ba9f9f"
  fn: "updateOracle(address)"
  absent: true
  says: "the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, has no oracle switch"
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
  claims: "bef2e3ef91cb8e729db1e36f56c87f16b591c9806a0119b0f740a71d73ca24a8"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks settle the oracle path (main.sol 422, 455; fallbackOracleImpl 53; OCR2Aggregator 677 ecrecover), the governance-only switch and the live path (pause bit clear, LogOperate at 26,595,186)."
  claims: "6653d6acc5dc4ec96ed078a3aa97139a21ab56fa479f26bcef7a2afb90553e78"
related: []
---

## What happens

Fluid's cbBTC / USDC vault lends USDC against cbBTC at its oracle's price. The oracle multiplies two Chainlink reports, BTC / USD and USDC / USD, each signed by node keys with ECDSA, and takes their answer with no bound. A forged report lets a borrower take USDC.

## Evidence

- The [vault](https://etherscan.io/address/0x01c7c1c41dea58b043e700efb23dc077f12a125e#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0x390421d1fe8e238ffd9ef86563cbf76f348cdd92#code) takes the rate from two Chainlink proxies, [BTC / USD](https://etherscan.io/address/0xf4030086522a5beea4988f8ca5b36dbc97bee88c#code) and [USDC / USD](https://etherscan.io/address/0x8fffffd4afb6115b954bd326cbe7b4ba576818f6#code), with main source 1.
- Each proxy reads an [OCR aggregator](https://etherscan.io/address/0x4a3411ac2948b33c69666b35cc6d055b27ea84f1#code) that recovers every node signature with ecrecover; a report needs f + 1 keys.

## Reviewer notes

### Mechanism

operate (main.sol line 43) checks a position that borrows or withdraws against the rate from getExchangeRateOperate of the oracle stored in vaultVariables2 (line 422), refuses it above the collateral factor (line 455), and pays the borrow from the Liquidity layer (line 558). The FallbackCLRSOracle 0x390421d1fe8e238ffd9ef86563cbf76f348cdd92 has main source 1: the rate is the product of two Chainlink answers (fallbackOracleImpl line 53), read with latestRoundData and no bound or age check (chainlinkOracleImpl line 150). The feeds are the BTC / USD proxy 0xf4030086522a5beea4988f8ca5b36dbc97bee88c (aggregator 0x4a3411ac2948b33c69666b35cc6d055b27ea84f1) and the USDC / USD proxy 0x8fffffd4afb6115b954bd326cbe7b4ba576818f6 (aggregator 0x54bcc589d9743e521c64233706fc8cb36d275b07); each aggregator needs exactly f + 1 signatures (line 665), recovered with ecrecover (line 677). A forged low USDC / USD answer raises BTC's price in USDC, so a small cbBTC deposit borrows USDC; a forged high answer lets liquidations take healthy positions.

### Checks

- Value basis: the vault holds no ETH, cbBTC, USDC or WETH at block 26,600,000 (and 1 HEX, dust); deposits and loans sit in the Liquidity layer 0x52aa8994. There the vault owed about 1.2 million USDC against a borrow limit of about 8.7 million that expands with use (user borrow slot, not a check). A forged price releases up to that limit.
- Exits: the vault pays out only to Liquidity or to a user through operate. rescueFunds (admin module line 257, same auth as updateOracle) sends stray tokens to Liquidity, not out. rebalance (any caller, line 1241) runs the secondary module, not read here.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override.
- Vaults 21, 22, 29 and 30 use FallbackCLRSOracle with main source 1 (Chainlink only); vaults 14 and 15 use WstETHCLRS2UniV3CheckCLRSOracle with Chainlink as the main stETH / ETH source; vault 24 uses UniV3CheckCLRSOracle with Chainlink as the check source. Each is filed on its own.
- Path live: the vault has no pause; its Liquidity borrow word has the pause bit clear and limits set; last operation at block 26,595,186.
- No team key can switch the oracle: the team multisig holds no auth, the fee auth has no oracle switch, and the factory owner acts only for governance.
- eth_getCode at block 26,600,000: 23,759 bytes
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-11: checked by parithosh:01a257b2-5f1e: the open question answered as in #1458 (no team multisig holds an auth that can switch the oracle), MEDIUM kept; path live.
