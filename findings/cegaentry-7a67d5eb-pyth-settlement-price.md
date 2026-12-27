---
id: cegaentry-7a67d5eb-pyth-settlement-price
format: 2
title: Cega vaults settle on Pyth prices that forged guardian keys could fake
status: confirmed
severity: LOW
justification: A forged price would misprice a new vault's settlement; none waits now, and either Cega admin can switch the source.
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-17
block: 26650000
contract:
  address: "0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2"
  name: "CegaEntry"
  project: cega
  label:
  code: verified
  code_url: https://etherscan.io/address/0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x1ddf7c4c98a78b492bb4a2881358f183d94c9806"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Move settlement to a price source whose signatures are post-quantum, and check Pyth prices before vaults settle until then.
evidence_level: source
primitive: ecrecover
checks:
- id: entry
  call: '0x1ddf7c4c98a78b492bb4a2881358f183d94c9806'
  fn: getCegaEntry()(address)
  is: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  says: Cega's AddressManager names this contract as its entry point
  for:
  - what
  - notes
- id: project
  ref: https://github.com/cega-fi/cega-sdk-evm/blob/a683249bbb61663bc8676cba0bd1ec5d50d5fe17/documentation/v2.md
  says: Cega's own SDK documentation lists AddressManager 0x1ddf7c4c and Treasury 0xa8ab7957 as Cega V2 on Ethereum
  for:
  - project
- id: owner
  storage: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  slot: '0x11cac52ac9aac3f05b98c564845f9cbef3a9feb42b2c77780d0605eb87044b27'
  is: '0x0000000000000000000000001ddf7c4c98a78b492bb4a2881358f183d94c9806'
  says: the router's contract owner, which alone can replace its function implementations, is the AddressManager
  for:
  - admin
  - upgradeable
  - notes
- id: dcs-facet
  storage: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  slot: '0x340ef3513d61027086debeacf4386b481d1ffa969932f702b50ed8ddabecfc42'
  is: '0x000000000000000000000005a1d585aa450ea21c1850cfda15f14428a6708522'
  says: the router sends dcsSettleVault (0xc35ea875) to the implementation 0xa1d585aa
  for:
  - what
  - notes
- id: oracle
  call: '0x1ddf7c4c98a78b492bb4a2881358f183d94c9806'
  fn: getCegaOracle()(address)
  is: '0x7c9a5aaacc94ce808b9cc95e1035367c6ceaea2c'
  says: the oracle entry the vault logic reads is 0x7c9a5aaa
  for:
  - what
  - notes
- id: adapter
  call: '0x7c9a5aaacc94ce808b9cc95e1035367c6ceaea2c'
  fn: adapters(uint8)(address)
  args:
  - 1
  is: '0x271aca3e9b8ed9f4f618875093bd75a7e1b3116c'
  says: the oracle entry's Pyth data source is the adapter 0x271aca3e
  for:
  - what
  - evidence-1
- id: open-update
  source: '0x271aca3e9b8ed9f4f618875093bd75a7e1b3116c'
  file: contracts/oracle-entry/adapters/PythAdapter.sol
  line: 92
  has: ') external payable {'
  says: updateAssetPrices (from line 88) has no caller restriction
  for:
  - what
  - evidence-1
- id: stores-price
  source: '0x271aca3e9b8ed9f4f618875093bd75a7e1b3116c'
  file: contracts/oracle-entry/adapters/PythAdapter.sol
  line: 111
  has: 'assetPrices[asset][timestamp] = price;'
  says: the adapter stores the price Pyth returns for the settlement timestamp, overwriting any earlier one
  for:
  - what
  - evidence-1
- id: pyth-parse
  source: '0x271aca3e9b8ed9f4f618875093bd75a7e1b3116c'
  file: contracts/oracle-entry/adapters/PythAdapter.sol
  line: 99
  has: 'pyth.parsePriceFeedUpdates{'
  says: the price comes from Pyth's parsePriceFeedUpdates on the caller's update data
  for:
  - what
  - evidence-3
- id: pyth-address
  bytecode: '0x271aca3e9b8ed9f4f618875093bd75a7e1b3116c'
  has: 4305fb66699c3b2702d4d05cf36551390a4c69c6
  says: the adapter's code holds Pyth's Ethereum contract 0x4305fb66 as its fixed Pyth address
  for:
  - evidence-3
  - notes
- id: price-use
  source: '0xa1d585aa450ea21c1850cfda15f14428a6708522'
  file: contracts/cega-strategies/dcs/lib/DCSLogic.sol
  line: 181
  has: 'iOracleEntry.getPrice('
  says: without an admin override, the vault logic takes the spot price from the oracle entry
  for:
  - what
  - evidence-2
- id: swap-decision
  source: '0xa1d585aa450ea21c1850cfda15f14428a6708522'
  file: contracts/cega-strategies/dcs/lib/DCSLogic.sol
  line: 388
  has: 'uint128 finalSpotPrice = getSpotPriceAt('
  says: at expiry the final spot price decides whether the vault converts its deposits (lines 388-410)
  for:
  - what
  - evidence-2
- id: settle-pays
  source: '0xa1d585aa450ea21c1850cfda15f14428a6708522'
  file: contracts/cega-strategies/dcs/lib/DCSLogic.sol
  line: 596
  has: 'treasury.withdraw(depositAsset, msg.sender, depositTotalAssets, false);'
  says: a converted vault pays its deposits from the treasury to the trade winner, who pays the other asset in
  for:
  - what
  - evidence-2
- id: treasury
  bytecode: '0xa1d585aa450ea21c1850cfda15f14428a6708522'
  has: a8ab795731fbbfdd1fbc57ca11e6f722e7783642
  says: the implementation's fixed treasury is 0xa8ab7957
  for:
  - notes
- id: deposits
  source: '0xa1d585aa450ea21c1850cfda15f14428a6708522'
  file: contracts/cega-strategies/common/lib/ProductLogic.sol
  line: 180
  has: 'params.depositAsset.receiveTo(treasury, params.amount);'
  says: users' deposits are sent to the treasury
  for:
  - whose
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa8ab795731fbbfdd1fbc57ca11e6f722e7783642'
  is: 12510400436
  says: the treasury holds 12,510.400436 USDC
  for:
  - notes
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa8ab795731fbbfdd1fbc57ca11e6f722e7783642'
  is: 12166977439
  says: the treasury holds 12,166.977439 USDT
  for:
  - notes
- id: wbtc
  call: '0x2260fac5e5542a773aa44fbcfedf7c193bc2c599'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa8ab795731fbbfdd1fbc57ca11e6f722e7783642'
  is: 312642
  says: the treasury holds 0.00312642 WBTC
  for:
  - notes
- id: eth-usd
  call: '0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419'
  fn: latestAnswer()(int256)
  is: 143190974742
  says: Chainlink's ETH/USD answer at the block, 8 decimals, used to value the treasury's ETH
  for:
  - notes
- id: btc-usd
  call: '0xf4030086522a5beea4988f8ca5b36dbc97bee88c'
  fn: latestAnswer()(int256)
  is: 4569212100000
  says: Chainlink's BTC/USD answer at the block, 8 decimals, used to value the treasury's WBTC
  for:
  - notes
- id: not-paused
  call: '0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2'
  fn: getIsProtocolPaused()(bool)
  is: false
  says: the protocol is not paused at the block
  for:
  - notes
- id: adapter-setter
  source: '0x7c9a5aaacc94ce808b9cc95e1035367c6ceaea2c'
  file: contracts/oracle-entry/OracleEntry.sol
  line: 99
  has: ') external onlyCegaAdmin {'
  says: setDataSourceAdapter (from line 96) is limited to the CegaAdmin role
  for:
  - justification
  - action
- id: override-setter
  source: '0x7c9a5aaacc94ce808b9cc95e1035367c6ceaea2c'
  file: contracts/oracle-entry/OracleEntry.sol
  line: 71
  has: ') external onlyCegaAdmin {'
  says: setGlobalPriceOverride (from line 66), whose prices win over the adapter's, is limited to the CegaAdmin role
  for:
  - justification
  - notes
- id: acl
  call: '0x1ddf7c4c98a78b492bb4a2881358f183d94c9806'
  fn: getACLManager()(address)
  is: '0x954939b7bea8c79e337ba11f42e55c639928b4df'
  says: the role registry is the ACLManager 0x954939b7
  for:
  - justification
  - notes
- id: admin-multisig
  call: '0x954939b7bea8c79e337ba11f42e55c639928b4df'
  fn: isCegaAdmin(address)(bool)
  args:
  - '0xea3d63a3a514c4bed5bf2c61224ef561f0355f53'
  is: true
  says: the multisig 0xea3d63a3 holds the CegaAdmin role
  for:
  - justification
  - notes
- id: deployer-not-admin
  call: '0x954939b7bea8c79e337ba11f42e55c639928b4df'
  fn: isCegaAdmin(address)(bool)
  args:
  - '0xbd828074217cbadc7dc6f8b63fe2deb199bd4678'
  is: false
  says: the deployer, to which the constructor granted the role, no longer holds it
  for:
  - notes
- id: multisig-threshold
  call: '0xea3d63a3a514c4bed5bf2c61224ef561f0355f53'
  fn: getThreshold()(uint256)
  is: 2
  says: the role-holding multisig needs two owner signatures
  for:
  - justification
  - notes
- id: treasury-admin
  storage: '0xa8ab795731fbbfdd1fbc57ca11e6f722e7783642'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x000000000000000000000000ea3d63a3a514c4bed5bf2c61224ef561f0355f53'
  says: the same multisig is the treasury proxy's admin
  for:
  - notes
- id: admin-key
  call: "0x954939b7bea8c79e337ba11f42e55c639928b4df"
  fn: isCegaAdmin(address)(bool)
  args: ["0x2ca8b500a3890381503df23fb4ca95964a061bf7"]
  is: true
  says: "a second account, 0x2ca8b500, also holds the CegaAdmin role"
  for: [justification, notes]
- id: admin-key-code
  code: "0x2ca8b500a3890381503df23fb4ca95964a061bf7"
  is: empty
  says: "that account is a plain key account"
  for: [notes]
- id: waiting-vault
  call: "0x7a67d5eb2d6684d3e899575aaaa5ab31b79890c2"
  fn: getVault(address)(uint128,uint64,uint16,uint16,uint32,address,uint40,uint8,uint8,bool,bool)
  args: ["0xda210be555caeb64cc2f93f48f7914b70aac5c74"]
  is: [1108136986301369863, 931, 1500, 200, 86, "0x2d72004d08d46ebff5adf1e6446897573a0770f6", 1720101600, 5, 2, false, true]
  says: "the one vault awaiting settlement that holds assets is defaulted (last word) and priced by Pendle (source 2), not Pyth"
  for: [what, justification, notes]
- id: defaulted-refused
  source: "0xa1d585aa450ea21c1850cfda15f14428a6708522"
  file: contracts/cega-strategies/dcs/lib/DCSLogic.sol
  line: 716
  has: "require(!vault.isDefaulted, Errors.TRADE_DEFAULTED);"
  says: "a defaulted vault cannot be settled"
  for: [what, notes]
- id: vault-states
  ref: https://github.com/ethereum/pq-chain-analysis/blob/5350f85c559de83bab49fc2d48dabd0112dea37d/option-venues/README.md
  says: "none of the 506 vaults is traded; the six awaiting settlement are defaulted, and the five on Pyth hold nothing"
  for: [what, justification, notes]
sources:
- who: "casparschwa:T-01a268eb-b31c-7271-9eeb-465fa927f9f1, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Forged guardian keys can store a false Pyth price; no vault waits for one at the block; either CegaAdmin holder can switch the source. LOW. Every check re-ran."
  claims: "cfe325521c39fd30658c83cb3ce16cbf96f620de5c3c1e2af238b574014caa9f"
related:
- pythupgradable-4305fb66-guardian-signatures
- wormhole-98f3c9e6-guardian-signatures
---

## What happens

Cega's vault router settles option vaults at prices its Pyth adapter stores. Anyone may store a price from a Pyth update, which Wormhole guardians sign with ECDSA, so forged keys could set a false price and shift depositors' funds. No vault waits for a Pyth price now; a new trade would.

## Evidence

- The [Pyth adapter](https://etherscan.io/address/0x271aca3e9b8ed9f4f618875093bd75a7e1b3116c#code) lets anyone store the price of a Pyth update for a timestamp (lines 88-111).
- At expiry the [vault logic](https://etherscan.io/address/0xa1d585aa450ea21c1850cfda15f14428a6708522#code) takes that price to decide whether deposits convert (DCSLogic lines 181, 388-410).
- The adapter's prices come from [Pyth's contract](https://etherscan.io/address/0x4305fb66699c3b2702d4d05cf36551390a4c69c6#code), which accepts updates signed by Wormhole's guardian keys.

## Reviewer notes

### Mechanism

The router (a diamond whose owner is the AddressManager) sends dcsSettleVault to DCSVaultEntry 0xa1d585aa. At expiry, checkTradeExpiry (DCSLogic 362-411) reads the final spot price: a per-vault admin override, else OracleEntry 0x7c9a5aaa, which returns a global admin override or the vault's adapter; the Pyth source is 0x271aca3e. Its updateAssetPrices takes any caller's update data, has Pyth 0x4305fb66 parse it within 4 s before to 10 s after the timestamp, and stores the result. The price decides whether the vault converts; settleVault then pays the deposits from the treasury to the trade winner. A forged Pyth update (13 guardian keys) at the expiry timestamp forces or blocks conversion against depositors. FCN vaults read the same oracle for knock-in barriers (FCNVaultLogic 70, 502).

Rating: (1) a CRQC holder misprices settlement of users' deposits; (2) the CegaAdmin role, held by a 2-signature multisig and by one plain key account, can switch the adapter or set overrides with one setting; (3) one known operator: LOW. The path is open for a new trade (not paused) and dormant today; a dispute or override set by an admin key is not counted as protection.

### Checks

- Block 26,650,000. The router holds nothing. The treasury holds about $28,776 (USDC, USDT, WBTC and 2.762715809590197196 ETH), which a forged price cannot reach today: none of the 506 vaults is traded, and the six awaiting settlement are defaulted, which settleVault refuses.
- The CegaAdmin multisig is also the treasury's proxy admin. Its 6 owners (getOwners) were read; stETH balance 0.
- CegaAdmin holders, from every RoleGranted and RoleRevoked log since block 18,670,829: the multisig and 0x2ca8b500, granted at block 19,870,216. The deployer's was revoked at block 18,901,311.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26650000.
- 2026-12-17: filed for #3368; proposed LOW (one known operator).
- 2026-12-27: both questions answered: a second account, a plain key, holds CegaAdmin; no vault waits for a Pyth price. Value moved from the treasury's holdings to 0, since a forged price cannot reach them today. Confirmed at LOW.
