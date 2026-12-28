---
id: redstonecoreoracle-0d99c644-fixed-signer
format: 2
title: Euler ezETH price adapter stops if three RedStone signers take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the oracle lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d99c644eadc9237550430d1aca226690eac4e4f'
  name: RedstoneCoreOracle
  code: verified
  code_url: https://etherscan.io/address/0x0d99c644eadc9237550430d1aca226690eac4e4f#code
  copies: 127
  family: 367d52f980a4141ae7dc5c889d917ebf
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new adapter with RedStone's current signers before three of the five fixed signer keys move to
  real code.
evidence_level: source
checks:
- id: update
  source: '0x0d99c644eadc9237550430d1aca226690eac4e4f'
  file: lib/euler-price-oracle/src/adapter/redstone/RedstoneCoreOracle.sol
  line: 98
  has: getOracleNumericValueFromTxMsg(feedId)
  says: updatePrice takes the price from the signed RedStone payload
  for:
  - what
- id: signers
  source: '0x0d99c644eadc9237550430d1aca226690eac4e4f'
  file: lib/euler-price-oracle/lib/redstone-oracles-monorepo/packages/evm-connector/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol
  lines:
  - 16
  - 31
  has: '0x9c5AE89C4Af6aA32cE58588DBaF90d18a855B6de'
  says: five signer addresses are constants; any other reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x0d99c644eadc9237550430d1aca226690eac4e4f'
  file: lib/euler-price-oracle/lib/redstone-oracles-monorepo/packages/evm-connector/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol
  line: 13
  has: return 3;
  says: three unique signers are required
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x0d99c644eadc9237550430d1aca226690eac4e4f'
  file: lib/euler-price-oracle/lib/redstone-oracles-monorepo/packages/evm-connector/contracts/libs/SignatureLib.sol
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: the signer is recovered with ecrecover
  for:
  - what
- id: index
  source: '0x0d99c644eadc9237550430d1aca226690eac4e4f'
  file: lib/euler-price-oracle/lib/redstone-oracles-monorepo/packages/evm-connector/contracts/core/RedstoneConsumerBase.sol
  line: 224
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: each recovered address is checked against the fixed list
  for:
  - what
- id: cache
  storage: '0x0d99c644eadc9237550430d1aca226690eac4e4f'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the price cache has never been written
  for:
  - what
- id: "who-sends"
  source: "0x0d99c644eadc9237550430d1aca226690eac4e4f"
  file: "lib/euler-price-oracle/src/adapter/redstone/RedstoneCoreOracle.sol"
  line: 78
  has: "function updatePrice(uint48 timestamp) external {"
  says: "updatePrice doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-0d99c644, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedstoneCoreOracle (verified, an Euler ezETH/USD adapter): price updates need 3 of 5 RedStone
    signer keys fixed in the code (all plain at the block), recovered with all gas, no ERC-1271, no owner. One or
    two migrated signers leave the threshold met; three stop updates for good. Re-rated from MEDIUM to INFORMATIONAL
    PQ-17; holds nothing, price cache empty, no known user. The refuter agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: five constant signers with revert otherwise (PrimaryProdDataServiceConsumerBase.sol:16-31), threshold 3, ecrecover in SignatureLib:25; no setter or proxy"
  claims: "7df56c7c01708162f9e936b31f4034162668fec4ef933a868a25c1b67bcac375"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "156626053fb3fa399291970b7634b91ae7e161500a843cbe59780e352be97752"
related: []
---

## What happens

This Euler adapter caches an ezETH price signed with ECDSA by three of five RedStone keys fixed in its code. A package from a signer whose account takes real code is refused; once three signers move, no update passes. Readers of the oracle cannot make it vouch. Its cache is still empty.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0x0d99c644eadc9237550430d1aca226690eac4e4f#code) accepts five fixed addresses, and getUniqueSignersThreshold returns 3.

## Reviewer notes

### Mechanism

updatePrice (RedstoneCoreOracle.sol line 98) calls getOracleNumericValueFromTxMsg; RedstoneConsumerBase recovers each package's signer with ecrecover (SignatureLib line 25) and calls getAuthorisedSignerIndex (line 224), which compares it with five constant addresses and reverts otherwise; at least three unique signers are required. A package whose signer has real code recovers nothing and reverts the call, so a relayer must leave it out; with three of five migrated, the threshold cannot be met. The contract is not a proxy and has no setter for signers or threshold. Amended text: readers of the oracle need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999; 127 addresses run this code.
- Ruled out: an upgrade or setter for the signers: the adapter is not a proxy and its source has no such function
- Ruled out: one or two migrated signers: three others still meet the threshold of three
- Ruled out: consumers: no dependent was found and the cache slot is zero, so no price has been stored

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
