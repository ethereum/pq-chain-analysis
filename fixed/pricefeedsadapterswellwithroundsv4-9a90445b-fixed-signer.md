---
id: pricefeedsadapterswellwithroundsv4-9a90445b-fixed-signer
format: 2
title: Swell price feed stops updating if its fixed signers move to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if signers move to real code; the five signers are fixed in code with no way to replace
  them.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9a90445b8e05293368f66cf1f7874e3f24d2a392'
  name: PriceFeedsAdapterSwellWithRoundsV4
  code: verified
  code_url: https://etherscan.io/address/0x9a90445b8e05293368f66cf1f7874e3f24d2a392#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: list
  source: '0x9a90445b8e05293368f66cf1f7874e3f24d2a392'
  file: contracts/swell/PriceFeedsAdapterSwellWithRounds.sol
  lines:
  - 33
  - 44
  has: if (signerAddress == 0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774) { return 0; }
  says: the authorised signers are five addresses fixed in the code
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x9a90445b8e05293368f66cf1f7874e3f24d2a392'
  file: contracts/swell/PriceFeedsAdapterSwellWithRounds.sol
  lines:
  - 18
  - 20
  has: return 2;
  says: two distinct signers are required
  for:
  - evidence-1
  - what
- id: recover
  source: '0x9a90445b8e05293368f66cf1f7874e3f24d2a392'
  file: contracts/__C0/@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol
  lines:
  - 208
  - 212
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: each package's signer is recovered and looked up in the fixed list
  for:
  - justification
  - what
- id: lastupdate
  call: '0x9a90445b8e05293368f66cf1f7874e3f24d2a392'
  fn: getBlockTimestampFromLatestUpdate()(uint256)
  is: '1700578631'
  says: the last update was at 2023-11-21
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-9a90445b, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-20, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone swETH price feed adapter (PriceFeedsAdapterSwellWithRoundsV4): updates need 2 of 5 signers,
    all fixed in its code with no way to replace them, so updates stop only once four of them move to real code.
    Re-rated from MEDIUM to INFORMATIONAL PQ-17. Dormant since 2023-11-21 updates; whether anything still reads
    it is a question, so it stays a candidate. The refuter agreed.'
- who: "reader-20"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five constant signers in getAuthorisedSignerIndex (PriceFeedsAdapterSwellWithRounds.sol:33-44), threshold 2 (:18-20), no setter, not a proxy; last update 2023-11-21 per node."
  claims: "b2dcb4fb1554baeee296692ddb381ef0b1ddb78371822005a2e34dfc9e156c5f"
related: []
---

## What happens

This RedStone price feed for swETH accepts a price only when two of five signers, fixed in its code, sign it. If four of them move to real code, no update passes; an EIP-7702 delegation keeps working. Its last update was in November 2023.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0x9a90445b8e05293368f66cf1f7874e3f24d2a392#code) accepts only five signer addresses written in the code, and the threshold is two.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase.sol line 66) checks the caller against fixed updater addresses, then RedstoneConsumerBase recovers each data package signer with ecrecover (lines 208-212) and maps it through getAuthorisedSignerIndex, an if-chain of five constant addresses (PriceFeedsAdapterSwellWithRounds.sol lines 33-44); getUniqueSignersThreshold returns 2. There is no setter and the address is not a proxy, so the signer set cannot change. The five signers hold no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 path for signers with code: none, recovery is ecrecover only (SignatureLib line 25).
- Ruled out: unused implementation: the address itself holds a value and was updated on 2023-11-21 (getTimestampsFromLatestUpdate), so it was used alone; it is dormant, but its fixed updaters could update it again.
- Ruled out: fixed gas: the recovery is a Solidity ecrecover call, which forwards all gas.

### Questions

- Does any contract still read this feed? A reader with logs or a dependents list could say; nothing was found here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
