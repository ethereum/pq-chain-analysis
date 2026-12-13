---
id: borroweroperations-24179cd8-oracle-committee-price
format: 2
title: "Liquity mints LUSD on oracle reports a quantum computer could forge"
status: confirmed
severity: MEDIUM
justification: "A forged ETH price mints unbacked LUSD that redeems other borrowers' ETH; Liquity cannot change its oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26600000
contract:
  address: "0x24179cd81c9e782a4096035f7ec97fb8b783e007"
  name: "BorrowerOperations"
  project: liquity
  label:
  code: verified
  code_url: https://etherscan.io/address/0x24179cd81c9e782a4096035f7ec97fb8b783e007#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: none
value:
  usd: 102297181
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Tell borrowers and LUSD holders to move to a system whose price reports carry post-quantum signatures once one exists."
evidence_level: source
checks:
- id: open-price
  source: "0x24179cd81c9e782a4096035f7ec97fb8b783e007"
  file: "contracts/BorrowerOperations.sol"
  line: 160
  has: "vars.price = priceFeed.fetchPrice();"
  says: "opening a trove reads the price feed"
  for: [what, evidence-1]
- id: open-icr
  source: "0x24179cd81c9e782a4096035f7ec97fb8b783e007"
  file: "contracts/BorrowerOperations.sol"
  line: 179
  has: "vars.ICR = LiquityMath._computeCR(msg.value, vars.compositeDebt, vars.price);"
  says: "the deposited ETH is valued at that price"
  for: [what, evidence-1, notes]
- id: open-mcr
  source: "0x24179cd81c9e782a4096035f7ec97fb8b783e007"
  file: "contracts/BorrowerOperations.sol"
  line: 536
  has: "require(_newICR >= MCR,"
  says: "a trove opens when that value covers 110% of its debt"
  for: [what, notes]
- id: mint
  source: "0x24179cd81c9e782a4096035f7ec97fb8b783e007"
  file: "contracts/BorrowerOperations.sol"
  line: 454
  has: "_lusdToken.mint(_account, _LUSDAmount);"
  says: "the borrower is minted the LUSD"
  for: [what, evidence-1]
- id: project
  source: "0x24179cd81c9e782a4096035f7ec97fb8b783e007"
  file: "contracts/BorrowerOperations.sol"
  line: 16
  has: "contract BorrowerOperations is LiquityBase"
  says: "the verified source names Liquity"
  for: [project]
- id: owner-none
  call: "0x24179cd81c9e782a4096035f7ec97fb8b783e007"
  fn: "owner()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the contract has no owner"
  for: [admin, justification]
- id: renounce
  source: "0x24179cd81c9e782a4096035f7ec97fb8b783e007"
  file: "contracts/BorrowerOperations.sol"
  line: 151
  has: "_renounceOwnership();"
  says: "ownership was given up once the addresses were set"
  for: [admin, justification, notes]
- id: bo-feed
  call: "0x24179cd81c9e782a4096035f7ec97fb8b783e007"
  fn: "priceFeed()(address)"
  is: "0x4c517d4e2c851ca76d7ec94b805269df0f2201de"
  says: "the price comes from Liquity's PriceFeed 0x4c517d4e"
  for: [evidence-2, notes]
- id: pf-aggregator
  call: "0x4c517d4e2c851ca76d7ec94b805269df0f2201de"
  fn: "priceAggregator()(address)"
  is: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  says: "the PriceFeed reads the Chainlink ETH / USD proxy 0x5f4ec3df"
  for: [what, evidence-2, notes]
- id: pf-status
  call: "0x4c517d4e2c851ca76d7ec94b805269df0f2201de"
  fn: "status()(uint8)"
  is: 0
  says: "the PriceFeed is using Chainlink"
  for: [notes]
- id: pf-chainlink
  source: "0x4c517d4e2c851ca76d7ec94b805269df0f2201de"
  file: "contracts/PriceFeed.sol"
  line: 209
  has: "return _storeChainlinkPrice(chainlinkResponse);"
  says: "while Chainlink works, the PriceFeed returns its answer"
  for: [what, evidence-2]
- id: pf-prev-round
  source: "0x4c517d4e2c851ca76d7ec94b805269df0f2201de"
  file: "contracts/PriceFeed.sol"
  line: 550
  has: "try priceAggregator.getRoundData(_currentRoundId - 1) returns"
  says: "the deviation check compares the latest round with the round before it"
  for: [notes]
- id: pf-max-dev
  source: "0x4c517d4e2c851ca76d7ec94b805269df0f2201de"
  file: "contracts/PriceFeed.sol"
  line: 45
  has: "uint constant public MAX_PRICE_DEVIATION_FROM_PREVIOUS_ROUND =  5e17; // 50%"
  says: "only a move of more than 50% between two rounds brings in Tellor"
  for: [notes]
- id: cl-agg
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: "aggregator()(address)"
  is: "0x7d4e742018fb52e48b08be73d041c18b21de6fb5"
  says: "the ETH / USD proxy reads the OCR aggregator 0x7d4e7420"
  for: [evidence-2, notes]
- id: agg-sig
  source: "0x7d4e742018fb52e48b08be73d041c18b21de6fb5"
  file: "src/OCR2Aggregator.sol"
  line: 677
  has: "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);"
  says: "each node signature on a report is checked with ECDSA recovery"
  for: [what, evidence-2]
- id: agg-quorum
  source: "0x7d4e742018fb52e48b08be73d041c18b21de6fb5"
  file: "src/OCR2Aggregator.sol"
  line: 665
  has: "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");"
  says: "a report carries f + 1 node signatures"
  for: [evidence-2, notes]
- id: agg-bound
  call: "0x7d4e742018fb52e48b08be73d041c18b21de6fb5"
  fn: "maxAnswer()(int256)"
  is: 95780971304118053647396689196894323976171195136475135
  says: "the aggregator's upper bound on an answer is far above any real price"
  for: [notes]
- id: feed-owner
  call: "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419"
  fn: "owner()(address)"
  is: "0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca"
  says: "the Chainlink proxy's owner 0x21f73d42 can point it at another aggregator"
  for: [justification, action, notes]
- id: feed-safe
  call: "0x21f73d42eb58ba49ddb685dc29d3bf5c0f0373ca"
  fn: "getThreshold()(uint256)"
  is: 4
  says: "that owner is a live Safe needing 4 signatures"
  for: [justification, notes]
- id: redeem-price
  source: "0xa39739ef8b0231dbfa0dcda07d7e29faabcf4bb2"
  file: "contracts/TroveManager.sol"
  line: 944
  has: "totals.price = priceFeed.fetchPrice();"
  says: "redemption reads the same price feed"
  for: [what, notes]
- id: redeem-lot
  source: "0xa39739ef8b0231dbfa0dcda07d7e29faabcf4bb2"
  file: "contracts/TroveManager.sol"
  line: 825
  has: "singleRedemption.ETHLot = singleRedemption.LUSDLot.mul(DECIMAL_PRECISION).div(_price);"
  says: "redeemed LUSD buys ETH at that price"
  for: [what, notes]
- id: redeem-send
  source: "0xa39739ef8b0231dbfa0dcda07d7e29faabcf4bb2"
  file: "contracts/TroveManager.sol"
  line: 1016
  has: "contractsCache.activePool.sendETH(msg.sender, totals.ETHToSendToRedeemer);"
  says: "the redeemer is paid from the ActivePool"
  for: [what, notes]
- id: redeem-tcr
  source: "0xa39739ef8b0231dbfa0dcda07d7e29faabcf4bb2"
  file: "contracts/TroveManager.sol"
  line: 1491
  has: "require(_getTCR(_price) >= MCR, \"TroveManager: Cannot redeem when TCR < MCR\");"
  says: "redemption needs the system's collateral ratio at or above 110%"
  for: [notes]
- id: bo-pool
  call: "0x24179cd81c9e782a4096035f7ec97fb8b783e007"
  fn: "activePool()(address)"
  is: "0xdf9eb223bafbe5c5271415c75aecd68c21fe3d7f"
  says: "borrowers' ETH sits in the ActivePool 0xdf9eb223"
  for: [notes]
- id: v-eth
  call: "0xdf9eb223bafbe5c5271415c75aecd68c21fe3d7f"
  fn: "getETH()(uint256)"
  is: 68966871373521708658224
  says: "the ActivePool holds 68,967 ETH of borrowers' collateral"
  for: [notes]
- id: v-debt
  call: "0xa39739ef8b0231dbfa0dcda07d7e29faabcf4bb2"
  fn: "getEntireSystemDebt()(uint256)"
  is: 24521760760358439152185615
  says: "the system's debt is 24,521,761 LUSD"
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
  note: "tools/verify_card.py, another model, from --prepare: openTrove prices ETH via PriceFeed (BorrowerOperations.sol:160,179,454), fixed to Chainlink proxy 0x5f4ec3df whose OCR aggregator ecrecovers f+1 signatures (OCR2Aggregator.sol:665,677)"
  claims: "6da96f8d71cbbb21dc1e987703572b11e6f5096eb1fe447ed59cb7aaa6a6c271"
related: []
---

## What happens

Liquity mints LUSD against ETH it values at Chainlink's ETH / USD price, a report that a committee of node keys signs with ECDSA. A forged high price lets a borrower mint LUSD against little ETH and redeem it for the ETH other borrowers locked.

## Evidence

- [openTrove](https://etherscan.io/address/0x24179cd81c9e782a4096035f7ec97fb8b783e007#code) values the deposited ETH at the feed's price, needs 110% of the debt, and mints the LUSD.
- The [PriceFeed](https://etherscan.io/address/0x4c517d4e2c851ca76d7ec94b805269df0f2201de#code) returns the [ETH / USD aggregator](https://etherscan.io/address/0x7d4e742018fb52e48b08be73d041c18b21de6fb5#code)'s answer, which needs f + 1 node signatures checked with ECDSA.

## Reviewer notes

### Mechanism

openTrove calls fetchPrice (line 160), values msg.value at that price (line 179), requires ICR >= 110% (line 536) and mints LUSD (line 454). The PriceFeed 0x4c517d4e is using Chainlink (status 0) and returns the ETH / USD proxy 0x5f4ec3df's answer (line 209), over OCR aggregator 0x7d4e7420: f + 1 signatures (line 665), each recovered with ecrecover (line 677); maxAnswer is about 9.6e52. Tellor is consulted only when the latest round moved over 50% from the round before (lines 45, 550), so forged rounds that each move under 50% raise the price without it. The minted LUSD redeems ETH from the ActivePool at the fetched price (TroveManager lines 944, 825, 1016), and a forged low price makes each LUSD buy more ETH.

### Checks

- Value basis escrow: the ETH in the ActivePool 0xdf9eb223 that redemption pays out, 68,967 ETH (check v-eth) priced as the scaffold prices a holding: $102,297,181. BorrowerOperations itself holds about $4,001. An upper bound: redemption needs the system's ratio at or above 110% (line 1491) and charges a fee, so at the real price a forged mint can reach about the collateral over 1.1 less the 24.5M LUSD of debt (check v-debt), before fees.
- Who can fix it: nobody on Liquity's side. The contracts are not proxies, ownership was given up once the addresses were set (line 151), and the PriceFeed's aggregator cannot be changed. Chainlink's proxy owner 0x21f73d42 can point ETH / USD at another aggregator, which needs a feed whose reports carry post-quantum signatures; that does not exist yet. That owner is a 4-signature Safe, so the verification can change and one reachable party acts after a new deployment: MEDIUM, not CRITICAL.
- Not read: the Tellor fallback, and liquidations at a forged low price.
- eth_getCode at block 26,600,000: 14,129 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() and admin() at block 26,600,000: no answer
- Sourcify/Blockscout for 0x24179cd81c9e782a4096035f7ec97fb8b783e007: verified, name BorrowerOperations
- value at block 26,600,000: 0.00 ETH + 2 priced tokens = $4,001

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26600000.
- 2026-12-10: judgment written for issue #1276; proposed MEDIUM.
- 2026-12-10: checked by parithosh:01a25a43-beea: the open question answered by rubric step 2. Chainlink's 4-signature Safe can repoint the ETH / USD proxy the PriceFeed reads, so the verification can change: MEDIUM kept.
