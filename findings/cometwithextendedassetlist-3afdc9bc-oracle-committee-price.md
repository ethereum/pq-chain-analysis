---
id: cometwithextendedassetlist-3afdc9bc-oracle-committee-price
format: 2
title: "Compound's USDT market lends on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged UNI price lets a borrower take the market's USDT; Compound governance or Chainlink can switch feeds."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-29
block: 26738500
contract:
  address: "0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"
  name: "CometWithExtendedAssetList"
  project: compound
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3afdc9bca9213a35503b077a6072f3d0d5ab0840#code
  proxy_of: "0xd8e843aba728b375acc45e47d08f1879bf7b80b9"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0"
value:
  usd: 204242217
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
  source: "0xd8e843aba728b375acc45e47d08f1879bf7b80b9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 345
  has: "(, int price, , , ) = IPriceFeed(priceFeed).latestRoundData();"
  says: "the market's price is the feed's latest answer"
  for: [what, evidence-1]
- id: collateral-price
  source: "0xd8e843aba728b375acc45e47d08f1879bf7b80b9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 399
  has: "getPrice(asset.priceFeed),"
  says: "a borrower's collateral is valued at its asset's feed price"
  for: [what, evidence-1, notes]
- id: borrow-gate
  source: "0xd8e843aba728b375acc45e47d08f1879bf7b80b9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 993
  has: "if (!isBorrowCollateralized(src)) revert NotCollateralized();"
  says: "withdrawing the base asset into a borrow is allowed when that valuation covers it"
  for: [what, notes]
- id: project
  source: "0xd8e843aba728b375acc45e47d08f1879bf7b80b9"
  file: "contracts/CometWithExtendedAssetList.sol"
  line: 14
  has: "* @author Compound"
  says: "the verified source names Compound"
  for: [project]
- id: coll-feed
  call: "0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"
  data: "0x3b3bec2e0000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f984"
  is: "0x00000000000000000000000000000000000000000000000000000000000000030000000000000000000000001f9840a85d5af5bf1d1762f925bdaddc4201f984000000000000000000000000553303d460ee0afb37edff9be42922d8ff63220e0000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000096fd865af4400000000000000000000000000000000000000000000000000000a4502144dca00000000000000000000000000000000000000000000000000000b84c09a3b9300000000000000000000000000000000000000000000000041b75928396749000000"
  says: "UNI collateral is priced by the Chainlink UNI / USD proxy 0x553303d4, with a borrow factor of 0.68"
  for: [evidence-2, notes]
- id: coll-agg
  call: "0x553303d460ee0afb37edff9be42922d8ff63220e"
  fn: "aggregator()(address)"
  is: "0xdef8c51d7c1040637a198effc39613865b32ea51"
  says: "the UNI / USD proxy reads the OCR aggregator 0xdef8c51d"
  for: [evidence-2, notes]
- id: feed-owner
  call: "0x553303d460ee0afb37edff9be42922d8ff63220e"
  fn: "owner()(address)"
  is: "0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca"
  says: "the Chainlink proxy's owner 0x21f73d42 can point it at another aggregator"
  for: [justification, action]
- id: agg-sig
  source: "0xdef8c51d7c1040637a198effc39613865b32ea51"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: agg-quorum
  source: "0xdef8c51d7c1040637a198effc39613865b32ea51"
  file: "src/OCR2Aggregator.sol"
  line: 665
  has: "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");"
  says: "a report carries f + 1 node signatures"
  for: [evidence-2, notes]
- id: agg-bound
  call: "0xdef8c51d7c1040637a198effc39613865b32ea51"
  fn: "maxAnswer()(int256)"
  is: 95780971304118053647396689196894323976171195136475135
  says: "the aggregator's upper bound on an answer is far above any real price"
  for: [notes]
- id: governor
  call: "0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"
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
- id: v-base
  call: "0xdac17f958d2ee523a2206206994597c13d831ec7"
  fn: "balanceOf(address)(uint256)"
  args: ["0x3afdc9bca9213a35503b077a6072f3d0d5ab0840"]
  is: 48898615276274
  says: "the market holds 48,898,615 USDT"
  for: [notes]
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
  data: "0x99a88ec40000000000000000000000003afdc9bca9213a35503b077a6072f3d0d5ab0840000000000000000000000000d8e843aba728b375acc45e47d08f1879bf7b80b9"
  is: "0x"
  says: "the second timelock can replace the market's code"
  for: [evidence-3, notes]
- id: second-stranger
  call: "0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0"
  from: "0x9999999999999999999999999999999999999999"
  data: "0x99a88ec40000000000000000000000003afdc9bca9213a35503b077a6072f3d0d5ab0840000000000000000000000000d8e843aba728b375acc45e47d08f1879bf7b80b9"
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
- who: "skylenet:T-01a260f8-5500-71c1-baba-a6a338031058"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdrawBase gates borrows on isBorrowCollateralized (:993) pricing UNI via getPrice (:399,:345) from OCR2 aggregator needing f+1 ecrecover sigs (:665,:677); baseToken is USDT"
  claims: "ae643879ae644f12c9dd16d0d3c63e6f58b750af4a0594d4f23ebdd7ce7eb2ca"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: MEDIUM holds: forged committee price on a collateral feed; the timelock (owns proxy admin, governor) or the Chainlink proxy owner switches feeds, none PQ yet. Feed-path checks pass; no refusals."
  claims: "9d4c0d2284cda2b0e9ccdbd7a8a39bb233b3e597c6b48502a98647654826ccb0"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only the second-route line, its seven `second-` checks, `related` and one History line differ from main. Safe 5-of-8, 1-day timelock, 2-day timelock, proxy admin re-ran ok. MEDIUM stands."
  claims: "4443a13001be1dfea70f4d3e511b9a0d3812c8c54ea26fba9ba97623c25ae208"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Diff vs main: five `second-` checks (waits 86,400 and 172,800 s, canceller Safe, its threshold 5, 11 owners), one notes sentence, one History line; they match what I read. MEDIUM stands."
  claims: "fc032edd62eeebcd32c0f0840441577183bf0028d0c93c09cd0a877a6b295529"
related: [safe-8baccca3-admin-owner-keys]
---

## What happens

Compound's USDT market lends USDT against collateral it values at Chainlink prices. UNI's price is a UNI / USD report that a committee of node keys signs with ECDSA. A forged report that inflates UNI lets a borrower withdraw the USDT the market holds.

## Evidence

- [getPrice](https://etherscan.io/address/0xd8e843aba728b375acc45e47d08f1879bf7b80b9#code) takes each feed's latest answer, and a borrow is allowed when collateral valued at those prices covers it.
- UNI collateral reads the [UNI / USD aggregator](https://etherscan.io/address/0xdef8c51d7c1040637a198effc39613865b32ea51#code), which accepts a report carrying f + 1 node signatures checked with ECDSA recovery.
- A second route: five forged owner keys of [the Safe](https://etherscan.io/address/0x8baccca3e83843555867b3865d7689d099406567) that orders Compound's upgrades replace the market's code after three days.

## Reviewer notes

### Mechanism

withdraw (line 930) reaches withdrawBase, which lets the base balance go negative (a borrow) only if isBorrowCollateralized passes (line 993). That function values each collateral at getPrice(asset.priceFeed) (line 399); getPrice returns latestRoundData's answer (line 345). UNI's feed is the Chainlink UNI / USD proxy 0x553303d4 itself, over OCR aggregator 0xdef8c51d: a transmitted report needs exactly f + 1 signatures (line 665), each recovered with ecrecover and matched to an active signer (line 677). maxAnswer is about 9.6e52. UNI's supply cap bounds the collateral deposited, not its forged value, so a small deposit at a forged price can borrow the market's USDT.

The second route waits 86,400 seconds in the first timelock and 172,800 in the second. Only in the first can another account cancel: the 5-of-11 Safe 0xbbf3f142.

### Checks

- Value basis held: what the market holds at block 26,738,500, including 48,898,615 USDT (check v-base) and its users' collateral, priced by the scaffold.
- Who can fix it: the feed addresses sit in the implementation's asset configuration, so Compound's timelock 0x6d903f60, which owns the proxy admin, installs an implementation with other feeds; the Chainlink proxy's owner 0x21f73d42 can point its proxy at another aggregator. Either needs a feed whose reports carry post-quantum signatures, which does not exist yet.
- Only UNI's feed was followed to its aggregator; the other collateral feeds (several Chainlink proxies, CAPO wrappers and a constant feed for wUSDM, deUSD and sdeUSD) were not read.
- isSupplyPaused and isWithdrawPaused were false at block 26,738,500 (read, not a check).
- eth_getCode at block 26,738,500: 1,878 bytes
- EIP-1967 implementation slot at block 26,738,500: 0xd8e843aba728b375acc45e47d08f1879bf7b80b9
- EIP-1967 admin slot at block 26,738,500: 0x6eab7c2e26333037754c5eb53230cc15f2fa6ff0
- Sourcify/Blockscout for 0x3afdc9bca9213a35503b077a6072f3d0d5ab0840: verified, name TransparentUpgradeableProxy
- Sourcify/Blockscout for 0xd8e843aba728b375acc45e47d08f1879bf7b80b9: verified, name CometWithExtendedAssetList
- value at block 26,738,500: 0.00 ETH + 12 priced tokens = $204,242,217

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-29: #6541: moved to block 26,738,500. The proxy admin is now 0x6eab7c2e, still owned by the timelock 0x6d903f60, whose admin is now the governor 0xefed08b7. MEDIUM kept, back to candidate.
- 2026-12-30: a second route added (#209): the forged owners of Safe 0x8baccca3 reach the same money. Rating unchanged: the owners can swap their keys.
- 2026-12-31: both waits of the second route checked, and who can cancel it (#209).
