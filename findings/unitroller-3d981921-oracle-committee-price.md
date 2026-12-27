---
id: unitroller-3d981921-oracle-committee-price
format: 2
title: "A forged oracle price could cost Compound V2 borrowers their collateral"
status: confirmed
severity: MEDIUM
justification: "A forged price liquidates healthy borrowers for almost nothing; Compound governance can replace the oracle."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x3d9819210a31b4961b30ef54be2aed79b9c9cd3b"
  name: "Unitroller"
  project: compound
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3d9819210a31b4961b30ef54be2aed79b9c9cd3b#code
  proxy_of: "0xbafe01ff935c7305907c33bf824352ee5979b526"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0x6d903f6003cca6255d85cca4d3b5e5146dc33925"
value:
  usd: 25815699
  whose: users
  basis: escrow
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Move each market to a price oracle whose reports carry post-quantum signatures, once one exists."
evidence_level: executed
checks:
- {"id": "liquidatable", "source": "0xbafe01ff935c7305907c33bf824352ee5979b526", "file": "contracts/Comptroller.sol", "line": 497, "has": "if (shortfall == 0) {", "says": "an account can be liquidated once its collateral is valued below its debt", "for": ["what", "evidence-1"]}
- {"id": "value", "source": "0xbafe01ff935c7305907c33bf824352ee5979b526", "file": "contracts/Comptroller.sol", "line": 745, "has": "vars.oraclePriceMantissa = oracle.getUnderlyingPrice(asset);", "says": "that value uses the oracle price", "for": ["what", "evidence-1", "notes"]}
- {"id": "seize-price", "source": "0xbafe01ff935c7305907c33bf824352ee5979b526", "file": "contracts/Comptroller.sol", "line": 791, "has": "uint priceCollateralMantissa = oracle.getUnderlyingPrice(CToken(cTokenCollateral));", "says": "the collateral a liquidator receives is counted at the same price", "for": ["what", "notes"]}
- {"id": "answer", "source": "0x8cf42b08ad13761345531b839487aa4d113955d9", "file": "contracts/PriceOracle/PriceOracle.sol", "line": 161, "has": ") = priceFeed.latestRoundData();", "says": "the oracle takes each feed's latest answer", "for": ["evidence-2", "notes"]}
- {"id": "oracle", "call": "0x3d9819210a31b4961b30ef54be2aed79b9c9cd3b", "fn": "oracle()(address)", "is": "0x8cf42b08ad13761345531b839487aa4d113955d9", "says": "the price oracle the markets use", "for": ["evidence-2", "justification"]}
- {"id": "feed", "call": "0x8cf42b08ad13761345531b839487aa4d113955d9", "data": "0xe48a5f7b0000000000000000000000004ddc2d193948926d02f9b1fe9e1daa0718270ed5", "is": "0x00000000000000000000000000000000000000000000000000000000000000120000000000000000000000005f4ec3df9cbd43714fe2740f5e3616155c5b84190000000000000000000000000000000000000000000000000000000000000000", "says": "ETH collateral is priced by the Chainlink ETH / USD feed", "for": ["evidence-2", "notes"]}
- {"id": "aggregator", "call": "0x5f4ec3df9cbd43714fe2740f5e3616155c5b8419", "fn": "aggregator()(address)", "is": "0x7d4e742018fb52e48b08be73d041c18b21de6fb5", "says": "that feed reads this aggregator", "for": ["evidence-2"]}
- {"id": "sig", "source": "0x7d4e742018fb52e48b08be73d041c18b21de6fb5", "file": "src/OCR2Aggregator.sol", "line": 677, "has": "address signerAddress = ecrecover(h, uint8(rawVs[i])+27, rs[i], ss[i]);", "says": "each node signature on a price report is recovered with ecrecover", "for": ["what", "evidence-2"]}
- {"id": "quorum", "source": "0x7d4e742018fb52e48b08be73d041c18b21de6fb5", "file": "src/OCR2Aggregator.sol", "line": 665, "has": "require(rs.length == hotVars.f + 1, \"wrong number of signatures\");", "says": "a report carries f + 1 node signatures", "for": ["notes"]}
- {"id": "min", "call": "0x7d4e742018fb52e48b08be73d041c18b21de6fb5", "fn": "minAnswer()(int192)", "is": 1, "says": "the lowest price the aggregator accepts is far below any real one", "for": ["notes"]}
- {"id": "incentive", "call": "0x3d9819210a31b4961b30ef54be2aed79b9c9cd3b", "fn": "liquidationIncentiveMantissa()(uint256)", "is": 1080000000000000000, "says": "a liquidator receives 8% more than it repays, at the oracle price", "for": ["notes"]}
- {"id": "seize-on", "call": "0x3d9819210a31b4961b30ef54be2aed79b9c9cd3b", "fn": "seizeGuardianPaused()(bool)", "is": false, "says": "taking collateral is not paused", "for": ["notes"]}
- {"id": "debt", "call": "0x5d3a536e4d6dbd6114cc1ead35777bab948e3643", "fn": "borrowBalanceStored(address)(uint256)", "args": ["0x08cfd293d687b6cee139219a607acbbc10a6eb25"], "is": 2188234709330255911866358, "says": "the largest borrower owes about 2.19 million DAI", "for": ["evidence-3", "notes"]}
- {"id": "coll", "call": "0x4ddc2d193948926d02f9b1fe9e1daa0718270ed5", "fn": "balanceOf(address)(uint256)", "args": ["0x08cfd293d687b6cee139219a607acbbc10a6eb25"], "is": 47035258708742, "says": "its cETH, worth about 9,457 ETH", "for": ["evidence-3", "notes", "whose"]}
- {"id": "impl", "call": "0x3d9819210a31b4961b30ef54be2aed79b9c9cd3b", "fn": "comptrollerImplementation()(address)", "is": "0xbafe01ff935c7305907c33bf824352ee5979b526", "says": "the comptroller runs this implementation, which its admin can replace", "for": ["proxy_of", "upgradeable", "notes"]}
- {"id": "admin", "call": "0x3d9819210a31b4961b30ef54be2aed79b9c9cd3b", "fn": "admin()(address)", "is": "0x6d903f6003cca6255d85cca4d3b5e5146dc33925", "says": "the admin is Compound's timelock", "for": ["justification", "action"]}
- {"id": "set", "source": "0xbafe01ff935c7305907c33bf824352ee5979b526", "file": "contracts/Comptroller.sol", "line": 834, "has": "oracle = newOracle;", "says": "the admin can set another oracle", "for": ["justification", "action"]}
- {"id": "team", "source": "0xbafe01ff935c7305907c33bf824352ee5979b526", "file": "contracts/Comptroller.sol", "line": 13, "has": "@author Compound", "says": "the verified comptroller names Compound", "for": ["project"]}
- {"id": "fork-run", "ref": "https://github.com/ethereum/pq-chain-analysis/blob/d63ab6d067b5513f09dfd70f9d8fc749b5730e58/eth-holders/README.md", "says": "the record of the fork run: forged prices liquidate the ten largest accounts", "for": ["notes"]}
sources:
- who: "parithosh:01a257b2-46d3"
  date: 2026-12-26
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Liquidation needs a shortfall at oracle price (497, 745, 791); ETH feed reads an OCR2 aggregator that ecrecovers f+1 signatures, minAnswer 1; 9,457 ETH collateral reads on node; $25.8M matches feeds."
  claims: "fd8d5c742547141d2b0a595675e30039c1878c9e378aaac9db127b5633e8e87e"
- who: "skylenet:T-01a2b5b1-fc98-74b2-99d6-7911234e9663, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 18 checks hold; the pinned fork record shows the ten largest debtors liquidated for 12,604.41 ETH and 127.80 WBTC, 5,815,699, as the notes say"
  claims: "2d02047afed8334a54c3e7c6833068978e11a18d73811a6b1d80dcb8f7439fca"
related:
- cometwithextendedassetlist-a17581a9-oracle-committee-price
---

## What happens

Compound V2 lets a liquidator repay a borrower's debt and take collateral, both counted at Chainlink prices that nodes sign with ECDSA. A quantum computer that forges a near-zero ETH price could take a healthy borrower's collateral for almost nothing.

## Evidence

- The [comptroller](https://etherscan.io/address/0xbafe01ff935c7305907c33bf824352ee5979b526#code) allows a liquidation once collateral, valued at the oracle price, falls short of the debt.
- ETH is priced by a [Chainlink aggregator](https://etherscan.io/address/0x7d4e742018fb52e48b08be73d041c18b21de6fb5#code) that recovers each node signature on a report with ecrecover.
- The [largest borrower](https://etherscan.io/address/0x08cfd293d687b6cee139219a607acbbc10a6eb25) holds collateral worth about 9,457 ETH against a debt of 2.19 million DAI.

## Reviewer notes

### Mechanism

liquidateBorrowAllowed needs a shortfall (line 497), which getHypotheticalAccountLiquidityInternal computes from the oracle price of each collateral (745). liquidateCalculateSeizeTokens divides by the same collateral price (791), so a price near zero turns a small repayment into all of it. A repayment is capped at half the debt, which no longer binds. The oracle returns the feed's answer with no bound; the aggregator accepts any answer from 1 up. A report needs f + 1 signatures and a sender on the transmitter list, an ECDSA account.

### Checks

- Executed on a fork of block 26,700,000 by replacing the aggregator answers, the stand-in for a forged report. At an ETH and a WBTC price of $0.01, 97.50 DAI and 20.44 USDC liquidated the ten largest accounts in debt and took 12,604.41 ETH and 127.80 WBTC, $25,815,699 at the honest prices. That sum is the value, basis escrow; smaller accounts add to it and were not counted. At the honest price the same call on the largest account reverted. For WBTC the forged feed was Chainlink BTC / USD, whose aggregator 0x4a3411ac has the same ecrecover check.
- Borrowing is paused on all 20 markets, so the cash in them is not what is at stake; collateral of accounts in debt is. Accounts in debt were found from borrow and repay events.
- Fix: the timelock sets another oracle (Comptroller line 834) by governance vote, once a feed with post-quantum signatures exists: MEDIUM, as on cometwithextendedassetlist-a17581a9-oracle-committee-price.
- eth_getCode at block 26,700,000: 1,499 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: a DELEGATECALL opcode or an upgrade selector is present; upgradeable left empty
- admin() at block 26,700,000: 0x6d903f6003cca6255d85cca4d3b5e5146dc33925
- Sourcify for 0x3d9819210a31b4961b30ef54be2aed79b9c9cd3b: verified, name Unitroller
- value at block 26,700,000: 0.00 ETH + 4 priced tokens = $299

### History

- 2026-12-26: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written; the liquidation executed on a fork.
- 2026-12-26: finder: checks added for facts the notes stated without one.
