---
id: cometwithextendedassetlist-a17581a9-oracle-committee-price
format: 2
title: "Compound's WETH market lends on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged cbETH price lets a borrower take the market's WETH; Compound governance or Chainlink can switch feeds."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0xa17581a9e3356d9a858b789d68b4d866e593ae94"
  name: "CometWithExtendedAssetList"
  project: compound
  label:
  code: verified
  code_url: https://etherscan.io/address/0xa17581a9e3356d9a858b789d68b4d866e593ae94#code
  proxy_of: "0x2a0c96f742dbe81bab9b13628f7f070ff1a5c8f9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0"
value:
  usd: 84554170
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Switch the collateral price feeds to feeds verified with post-quantum signatures once Chainlink offers them."
evidence_level: source
checks:
- id: get-price
  source: "0x2a0c96f742dbe81bab9b13628f7f070ff1a5c8f9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 345
  has: "(, int price, , , ) = IPriceFeed(priceFeed).latestRoundData();"
  says: "the market's price is the feed's latest answer"
  for: [what, evidence-1]
- id: collateral-price
  source: "0x2a0c96f742dbe81bab9b13628f7f070ff1a5c8f9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 399
  has: "getPrice(asset.priceFeed),"
  says: "a borrower's collateral is valued at its asset's feed price"
  for: [what, evidence-1, notes]
- id: borrow-gate
  source: "0x2a0c96f742dbe81bab9b13628f7f070ff1a5c8f9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 993
  has: "if (!isBorrowCollateralized(src)) revert NotCollateralized();"
  says: "withdrawing the base asset into a borrow is allowed when that valuation covers it"
  for: [what, notes]
- id: project
  source: "0x2a0c96f742dbe81bab9b13628f7f070ff1a5c8f9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 14
  has: "* @author Compound"
  says: "the verified source names Compound"
  for: [project]
- id: cbeth-feed
  call: "0xa17581a9e3356d9a858b789d68b4d866e593ae94"
  data: "0x3b3bec2e000000000000000000000000be9895146f7af43049ca1c1ae358b0541ea49704"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000be9895146f7af43049ca1c1ae358b0541ea4970400000000000000000000000023a982b74a3236a5f2297856d4391b2edbbb55490000000000000000000000000000000000000000000000000de0b6b3a76400000000000000000000000000000000000000000000000000000c7d713b49da00000000000000000000000000000000000000000000000000000ce80612991d00000000000000000000000000000000000000000000000000000d87e5559001800000000000000000000000000000000000000000000000010f0cf064dd59200000"
  says: "cbETH collateral is priced by the feed 0x23a982b7, with a borrow factor of 0.9"
  for: [evidence-2, notes]
- id: scaling
  call: "0x23a982b74a3236a5f2297856d4391b2edbbb5549"
  fn: "underlyingPriceFeed()(address)"
  is: "0xf017fcb346a1885194689ba23eff2fe6fa5c483b"
  says: "that feed rescales the Chainlink CBETH / ETH proxy 0xf017fcb3"
  for: [evidence-2, notes]
- id: scaling-read
  source: "0x23a982b74a3236a5f2297856d4391b2edbbb5549"
  file: "contracts/ScalingPriceFeed.sol"
  line: 68
  has: "AggregatorV3Interface(underlyingPriceFeed).latestRoundData();"
  says: "it passes the underlying feed's latest answer through"
  for: [notes]
- id: cbeth-agg
  call: "0xf017fcb346a1885194689ba23eff2fe6fa5c483b"
  fn: "aggregator()(address)"
  is: "0x1e726556244d772d1d50cacb19b87e7205fa509e"
  says: "the CBETH / ETH proxy reads the OCR aggregator 0x1e726556"
  for: [evidence-2, notes]
- id: ocr-sig
  source: "0x1e726556244d772d1d50cacb19b87e7205fa509e"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: ocr-quorum
  source: "0x1e726556244d772d1d50cacb19b87e7205fa509e"
  file: "src/OCR2Aggregator.sol"
  line: 665
  has: "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");"
  says: "a report carries f + 1 node signatures"
  for: [evidence-2, notes]
- id: ocr-max
  call: "0x1e726556244d772d1d50cacb19b87e7205fa509e"
  fn: "maxAnswer()(int256)"
  is: 95780971304118053647396689196894323976171195136475135
  says: "the aggregator's upper bound on an answer is far above any real price"
  for: [notes]
- id: feed-owner
  call: "0xf017fcb346a1885194689ba23eff2fe6fa5c483b"
  fn: "owner()(address)"
  is: "0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca"
  says: "the Chainlink proxy's owner 0x21f73d42 can point it at another aggregator"
  for: [justification, action]
- id: governor
  call: "0xa17581a9e3356d9a858b789d68b4d866e593ae94"
  fn: "governor()(address)"
  is: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  says: "the market's governor is Compound's timelock 0x6d903f60"
  for: [justification]
- id: admin-owner
  call: "0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0"
  fn: "owner()(address)"
  is: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  says: "the proxy admin, which installs an implementation with new feeds, is owned by the timelock"
  for: [justification, action]
- id: v-weth
  call: "0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2"
  fn: "balanceOf(address)(uint256)"
  args: ["0xa17581a9e3356d9a858b789d68b4d866e593ae94"]
  is: 14154850115619455408767
  says: "the market holds 14,155 WETH"
  for: [notes]
- id: r-guardian
  call: '0xa17581a9e3356d9a858b789d68b4d866e593ae94'
  fn: pauseGuardian()(address)
  is: '0xbbf3f1421d886e9b2c5d716b5192ac998af2012c'
  says: a pause guardian can pause the market's actions
  for:
  - notes
- id: r-paused
  call: '0xa17581a9e3356d9a858b789d68b4d866e593ae94'
  fn: isWithdrawPaused()(bool)
  is: 'false'
  says: withdrawals (and so borrows) are not paused at the block
  for:
  - notes
- id: r-governor
  call: '0xa17581a9e3356d9a858b789d68b4d866e593ae94'
  fn: governor()(address)
  is: '0x6d903f6003cca6255d85cca4d3b5e5146dc33925'
  says: the market's governor is Compound's timelock
  for:
  - notes
- id: timelock-admin
  call: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  fn: admin()(address)
  is: "0xefed08b791423c7d7937507cf840e86a7ddc11c1"
  says: "the timelock acts for its admin, Compound's governor 0xefed08b7"
  for: [notes]
- id: second-need
  call: "0x8baccca3e83843555867b3865d7689d099406567"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "the Safe behind the second route needs 5 of its owners"
  for: [evidence-3, notes]
- id: second-1
  call: "0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0"
  fn: "owner()(address)"
  is: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  says: "the market's proxy admin obeys the second timelock"
  for: [evidence-3, notes]
- id: second-2
  call: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  fn: "admin()(address)"
  is: "0xefed08b791423c7d7937507cf840e86a7ddc11c1"
  says: "the second timelock obeys the first"
  for: [evidence-3, notes]
- id: second-3
  call: "0xefed08b791423c7d7937507cf840e86a7ddc11c1"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1", "0x8baccca3e83843555867b3865d7689d099406567"]
  is: true
  says: "the Safe orders what the first timelock does"
  for: [evidence-3, notes]
- id: second-power
  call: "0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0"
  from: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  data: "0x99a88ec4000000000000000000000000a17581a9e3356d9a858b789d68b4d866e593ae940000000000000000000000002a0c96f742dbe81bab9b13628f7f070ff1a5c8f9"
  is: "0x"
  says: "the second timelock can replace the market's code"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x99a88ec4000000000000000000000000a17581a9e3356d9a858b789d68b4d866e593ae940000000000000000000000002a0c96f742dbe81bab9b13628f7f070ff1a5c8f9"
  reverts: true
  says: "nobody else can"
  for: [notes]
- id: second-run
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/c1c6fc3e2a84e3f6c6b468de15ce3e75d989bd1e/multisig-power/fork/ten-largest.txt"
  says: "the run on a fork: the forged owner keys take what the contract holds"
  for: [evidence-3, notes]
- id: second-wait
  call: "0xefed08b791423c7d7937507cf840e86a7ddc11c1"
  fn: "getMinDelay()(uint256)"
  is: 86400
  says: "an order waits 24 hours in the first timelock"
  for: [evidence-3, notes]
- id: second-second-wait
  call: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
  fn: "delay()(uint256)"
  is: 172800
  says: "and waits 48 hours more"
  for: [evidence-3, notes]
- id: second-other-cancel
  call: "0xefed08b791423c7d7937507cf840e86a7ddc11c1"
  fn: "hasRole(bytes32,address)(bool)"
  args: ["0xfd643c72710c63c0180259aba6b2d05451e3591a24e58b62239378085726f783", "0xbbf3f1421d886e9b2c5d716b5192ac998af2012c"]
  is: true
  says: "one other account may cancel in the first 24 hours"
  for: [notes]
- id: second-other-need
  call: "0xbbf3f1421d886e9b2c5d716b5192ac998af2012c"
  fn: "getThreshold()(uint256)"
  is: 5
  says: "it is a Safe that needs five signatures"
  for: [notes]
- id: second-other-owners
  call: "0xbbf3f1421d886e9b2c5d716b5192ac998af2012c"
  fn: "getOwners()(address[])"
  is: ["0x52d4c984e6fd905d5136fa382fe940616c499888", "0xbfefa37ba31b7c4bedea5ed78949f533cd420ab2", "0x4e2f2ea6d7ac6651c60a825d31e025fabd283799", "0x55bea483873291eb3ded185c9962676f107cb4d6", "0x4a3a60ee1007a477edfccb7182ee7f4ef876fa25", "0xd2a79f263ec55dbc7b724ecc20fc7448d4795a0c", "0x9a73d57bb1fb280c5672a13f655675de25f13b70", "0x46b360011a84c5759680852ed90e6db44e18f08c", "0xfc63ef192e26e428f349057544a8786453c94f84", "0x7e4a8391c728fed9069b2962699ab416628b19fa", "0x2b384212edc04ae8bb41738d05ba20e33277bf33"]
  says: "its eleven owners; two of them own this Safe too"
  for: [notes]
sources:
- who: "skylenet:T-01a26074-f93c-7500-b60e-dcbc2f01b310"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran ok at 26,600,000; the borrow path values collateral at a Chainlink answer accepted on f+1 ECDSA signatures, no guard bounds it, the feed is switchable by governance: MEDIUM"
  claims: "a5ba4ccb2b10e16eeca07f01783b9092406ee573783269968e36ebc202945a7c"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: forged committee price on a collateral feed; the timelock (owns proxy admin, governor) or the Chainlink proxy owner switches feeds, none PQ yet. Feed-path checks pass; no refusals."
  claims: "8cc2c1b1b5fc0bd604526a6bce8091ba5b9fa2c8fac7bcd3f038ef7f8f6c51a3"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the second-route line, its seven `second-` checks, `related` and one History line differ from main. Safe 5-of-8, 1-day timelock, 2-day timelock, proxy admin re-ran ok. MEDIUM stands."
  claims: "cf0106a78f7a517b018b3d11c86953816654ad61517adb9281bb8769b563f606"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Diff vs main: five `second-` checks (waits 86,400 and 172,800 s, canceller Safe, its threshold 5, 11 owners), one notes sentence, one History line; they match what I read. MEDIUM stands."
  claims: "0879a727e3ec972414541c4cce44a6f30fd8b2c157016477d506854357cb939a"
related: [safe-8baccca3-admin-owner-keys]
---

## What happens

Compound's WETH market lends WETH against collateral it values at Chainlink prices. cbETH's price is a CBETH / ETH report that a committee of node keys signs with ECDSA. A forged report that inflates cbETH lets a borrower withdraw the WETH the market holds.

## Evidence

- [getPrice](https://etherscan.io/address/0x2a0c96f742dbe81bab9b13628f7f070ff1a5c8f9#code) takes each feed's latest answer, and a borrow is allowed when collateral valued at those prices covers it.
- cbETH collateral reads the [CBETH / ETH aggregator](https://etherscan.io/address/0x1e726556244d772d1d50cacb19b87e7205fa509e#code), which accepts a report carrying f + 1 node signatures checked with ECDSA recovery.
- A second route: five forged owner keys of [the Safe](https://etherscan.io/address/0x8baccca3e83843555867b3865d7689d099406567) that orders Compound's upgrades replace the market's code after three days.

## Reviewer notes

### Mechanism

withdraw (line 930) reaches withdrawBase, which lets the base balance go negative (a borrow) only if isBorrowCollateralized passes (line 993). That function values each collateral at getPrice(asset.priceFeed) (line 399); getPrice returns latestRoundData's answer (line 345). The base asset's feed is a constant. cbETH's feed 0x23a982b7 is a ScalingPriceFeed that passes through the Chainlink CBETH / ETH proxy 0xf017fcb3 (line 68), over OCR aggregator 0x1e726556: a transmitted report needs exactly f + 1 signatures (line 665), each recovered with ecrecover and matched to an active signer (line 677). maxAnswer is about 9.6e52. cbETH's supply cap bounds the collateral deposited, not its forged value, so a small deposit at a forged price can borrow the market's WETH.

The second route waits 86,400 seconds in the first timelock and 172,800 in the second. Only in the first can another account cancel: the 5-of-11 Safe 0xbbf3f142.

### Checks

- Value basis held: what the market holds at block 26,738,500, including 14,155 WETH (check v-weth) and its users' collateral, priced by the scaffold.
- Who can fix it: the feed addresses sit in the implementation's asset configuration, so Compound's timelock 0x6d903f60, which owns the proxy admin, installs an implementation with other feeds; the Chainlink proxy's owner 0x21f73d42 can point the CBETH / ETH proxy at another aggregator. Either needs a feed whose reports carry post-quantum signatures, which does not exist yet.
- Only cbETH's feed was followed to its aggregator. wstETH is priced by a CAPO feed that was not read.
- Sourcify/Blockscout for 0xa17581a9e3356d9a858b789d68b4d866e593ae94: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0x2a0c96f742dbe81bab9b13628f7f070ff1a5c8f9: verified, name CometWithExtendedAssetList
- value at block 26,738,500: 0.00 ETH + 12 priced tokens = $84,554,170
- Review (#1365): an inflated collateral price lets a borrower draw the market's base asset up to what it holds; a deflated one makes healthy positions absorbable. Nothing bounds it: getPrice rejects only non-positive prices, maxAnswer is huge, and the pause guardian 0xbbf3f142 acts only after the fact (r-guardian, r-paused). The timelock 0x6d903f60 (r-governor) or the feed's owner can switch feeds; MEDIUM holds.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-10: confirmed MEDIUM for #1365.
- 2026-12-29: #6541: moved to block 26,738,500. The proxy admin is now 0x6eab7c2e, still owned by the timelock 0x6d903f60, whose admin is now the governor 0xefed08b7. MEDIUM kept, back to candidate.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0x8baccca3 reach the same money. Rating unchanged: the owners can swap their keys.
- 2026-12-31: both waits of the second route checked, and who can cancel it (#209).
