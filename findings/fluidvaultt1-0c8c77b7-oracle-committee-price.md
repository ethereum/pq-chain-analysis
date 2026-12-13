---
id: fluidvaultt1-0c8c77b7-oracle-committee-price
format: 2
title: "Fluid's ETH / USDC vault lends on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged USDC / ETH report sets the vault's ETH price and lets a borrower take USDC; a governance vote can switch it."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3"
  name: "FluidVaultT1"
  project: fluid
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3#code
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
  source: "0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 422
  has: "temp_ = IFluidOracle(address(uint160(o_.vaultVariables2 >> 96))).getExchangeRateOperate();"
  says: "a borrow or withdrawal reads the price from the oracle stored in the vault"
  for: [what, evidence-1]
- id: vault-cf
  source: "0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 455
  has: "revert FluidVaultError(ErrorTypes.VaultT1__PositionAboveCF);"
  says: "a position above the collateral factor at that price is refused, and one below it goes through"
  for: [what, evidence-1, notes]
- id: vault-borrow
  source: "0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 558
  has: "LIQUIDITY.operate(BORROW_TOKEN, 0, newDebt_, address(0), to_, new bytes(0));"
  says: "the borrowed tokens are paid out of Fluid's Liquidity layer"
  for: [what, notes]
- id: project
  source: "0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 18
  has: "Fluid vault protocol main contract."
  says: "the verified source names Fluid"
  for: [project]
- id: vault-oracle
  call: "0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3"
  fn: "readFromStorage(bytes32)(uint256)"
  args: ["0x0000000000000000000000000000000000000000000000000000000000000001"]
  is: 41231811032026179259719591752899228584294413368351823192429282161342507132688
  says: "the vault's configuration word holds the oracle 0x5b2860c6 above bit 96 and a collateral factor of 87%"
  for: [what, evidence-2, notes]
- id: oracle-config
  call: "0x5b2860c6d6f888319c752aacdaf8165c21095e3a"
  data: "0x7cebd7c5"
  is: "0x000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000001"
  says: "the oracle's main source is Uniswap, checked against Chainlink only, with a 3% tolerance"
  for: [what, evidence-2, notes]
- id: oracle-check
  source: "0x5b2860c6d6f888319c752aacdaf8165c21095e3a"
  file: "contracts/oracle/oracles/uniV3CheckCLRSOracle.sol"
  line: 186
  has: "if (OracleUtils.isRateOutsideDelta(exchangeRate_, checkRate_, _RATE_CHECK_MAX_DELTA_PERCENT)) {"
  says: "the oracle compares the Uniswap rate with the Chainlink rate"
  for: [what, notes]
- id: oracle-cl-wins
  source: "0x5b2860c6d6f888319c752aacdaf8165c21095e3a"
  file: "contracts/oracle/oracles/uniV3CheckCLRSOracle.sol"
  line: 205
  has: "return checkRate_;"
  says: "when they differ by more than the tolerance, the oracle returns the Chainlink rate"
  for: [what, evidence-2]
- id: oracle-feed
  call: "0x5b2860c6d6f888319c752aacdaf8165c21095e3a"
  data: "0x7557ca41"
  is: "0x000000000000000000000000000000000000000000000000147d2f9d485aa004000000000000000000000000986b5e1e1755e3c2440e960477f25201b0a8bbd40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000147d2f9d485aa004000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "the oracle's only Chainlink feed is the USDC / ETH proxy 0x986b5e1e, inverted"
  for: [what, evidence-2, notes]
- id: feed-read
  source: "0x5b2860c6d6f888319c752aacdaf8165c21095e3a"
  file: "contracts/oracle/implementations/chainlinkOracleImpl.sol"
  line: 150
  has: "try feed_.latestRoundData() returns (uint80, int256 exchangeRate_, uint256, uint256, uint80) {"
  says: "the oracle takes the feed's latest answer with no bound or age check"
  for: [what, notes]
- id: feed-invert
  source: "0x5b2860c6d6f888319c752aacdaf8165c21095e3a"
  file: "contracts/oracle/implementations/chainlinkOracleImpl.sol"
  line: 153
  has: "return invertDividend_ / uint256(exchangeRate_);"
  says: "an inverted feed's lower answer gives a higher ETH price"
  for: [notes]
- id: feed-agg
  call: "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4"
  fn: "aggregator()(address)"
  is: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  says: "the USDC / ETH proxy reads the OCR aggregator 0x26ae9b95"
  for: [evidence-2, notes]
- id: agg-sig
  source: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: agg-quorum
  source: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  file: "src/OCR2Aggregator.sol"
  line: 665
  has: "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");"
  says: "a report carries f + 1 node signatures"
  for: [evidence-2, notes]
- id: agg-bound
  call: "0x26ae9b951f84e6c28f58a92133c30e312d42e0fe"
  fn: "minAnswer()(int256)"
  is: 1
  says: "the aggregator accepts any answer down to 1"
  for: [notes]
- id: feed-owner
  call: "0x986b5e1e1755e3c2440e960477f25201b0a8bbd4"
  fn: "owner()(address)"
  is: "0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca"
  says: "the Chainlink proxy's owner 0x21f73d42 can point it at another aggregator"
  for: [notes]
- id: vault-auth
  source: "0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3"
  file: "contracts/protocols/vault/vaultT1/coreModule/main.sol"
  line: 1280
  has: "if (!(VAULT_FACTORY.isGlobalAuth(msg.sender) || VAULT_FACTORY.isVaultAuth(address(this), msg.sender))) {"
  says: "only an auth of the vault factory reaches the vault's admin module"
  for: [justification, action, notes, upgradeable, admin]
- id: admin-fixed
  source: "0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3"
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
  says: "the timelock is the admin of Fluid's Liquidity layer, the governance address"
  for: [justification, notes]
- id: tl-delay
  call: "0x2386dc45added673317ef068992f19421b481f4c"
  fn: "delay()(uint256)"
  is: 86400
  says: "the timelock waits one day"
  for: [notes]
- id: tl-admin
  call: "0x2386dc45added673317ef068992f19421b481f4c"
  fn: "admin()(address)"
  is: "0x0204cd037b2ec03605cfdfe482d8e257c765fa1b"
  says: "the timelock acts on the governor contract 0x0204cd03, a governance vote"
  for: [justification, notes]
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
  args: ["0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3", "0x4f6f977acdd1177dcd81ab83074855ecb9c2d49e"]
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
- who: "skylenet:T-01a26128-f84c-70d0-8530-c8ed1bfbbfd8"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Rate source 2 returns Chainlink's inverted USDC/ETH rate past 3% (uniV3CheckCLRSOracle.sol:186,205) from an f+1 ecrecover OCR report; only the factory's auths, the timelock, can call updateOracle"
  claims: "9193d94f9395cc55bfa2f46f18da993e1a68f5ec42fc83f68f85cf86257a44d7"
related: []
---

## What happens

Fluid's ETH / USDC vault lends USDC against ETH at its oracle's price. The oracle checks a Uniswap average against Chainlink's USDC / ETH report, signed by node keys with ECDSA, and returns Chainlink's price when they differ by over 3%. A forged report lets a borrower take USDC.

## Evidence

- The [vault](https://etherscan.io/address/0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3#code) reads its oracle's rate on every borrow and refuses a position only above its collateral factor at that rate.
- The [oracle](https://etherscan.io/address/0x5b2860c6d6f888319c752aacdaf8165c21095e3a#code) returns the [USDC / ETH aggregator](https://etherscan.io/address/0x26ae9b951f84e6c28f58a92133c30e312d42e0fe#code)'s rate when Uniswap disagrees by over 3%; a report needs f + 1 ECDSA signatures.

## Reviewer notes

### Mechanism

operate (main.sol line 43) checks a position that borrows or withdraws against the rate from getExchangeRateOperate of the oracle stored in vaultVariables2 (line 422), refuses it above the collateral factor (line 455, CF 87%), and pays the borrow from the Liquidity layer (line 558). The UniV3CheckCLRSOracle 0x5b2860c6 has rate source 2 (Uniswap TWAP main, Chainlink check) and no fallback source; when the two differ by more than 3% (line 186) it returns the Chainlink rate (line 205). That rate is the inverted USDC / ETH answer (chainlinkOracleImpl lines 150, 153), read with no bound or age check. The proxy 0x986b5e1e reads OCR aggregator 0x26ae9b95: a report needs exactly f + 1 signatures (line 665), each recovered with ecrecover (line 677); minAnswer is 1. A forged low USDC / ETH answer raises ETH's price, so a small ETH deposit borrows USDC; a forged high answer lets liquidations take healthy positions.

### Checks

- Value basis held: the vault holds no tokens itself; deposits and loans sit in the Liquidity layer 0x52aa8994. At block 26,600,000 the vault owed about 20.5 million USDC there against a borrow limit of about 30.8 million that expands with use (read from the Liquidity layer's user borrow slot, not a check). A forged price releases up to that limit.
- Who can fix it: an auth of the vault factory calls updateOracle through the vault (lines 1280, 237). Fluid's timelock 0x2386dc45, the Liquidity layer's admin with a one-day delay run by the governor 0x0204cd03, is a global auth. Rated MEDIUM as a governance vote; the fix needs an oracle no ECDSA-signed report can override, such as a Uniswap-only source.
- No team key can switch the oracle: Fluid's team multisig 0x4f6f977a holds no global or vault auth; the other global auth, FluidVaultFeeRewardsAuth 0xef363ba3, only changes rates; the factory owner, VaultFactoryOwner 0xb031913c, grants auths and runs spells only for governance.
- Vaults 11 (ETH / USDC) and 12 (ETH / USDT) run the same code and the same oracle design; each is filed on its own. Other Fluid vaults use other oracle types and were not followed here.
- eth_getCode at block 26,600,000: 23,759 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x0c8c77b7ff4c2af7f6cebbe67350a490e3dd6cb3: verified, name FluidVaultT1
- value at block 26,600,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-10: checked by parithosh:01a25a43-beea: the open question answered from the factory's auth events and the owner wrapper's source; no team multisig can switch the oracle, so MEDIUM (a governance vote) kept.
