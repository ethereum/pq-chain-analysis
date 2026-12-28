---
id: priceoracle-822b4c47-fixed-signer
format: 2
title: Price oracle stops accepting prices if its signer takes real code
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the oracle lose the price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x822b4c4713433c6b88547845850a39343bf0957e'
  name: PriceOracle
  code: verified
  code_url: https://etherscan.io/address/0x822b4c4713433c6b88547845850a39343bf0957e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new price oracle with another signer before the signing account moves to real code.
evidence_level: source
checks:
- id: getprice
  source: '0x822b4c4713433c6b88547845850a39343bf0957e'
  file: src/PriceOracle.sol
  lines:
  - 42
  - 45
  has: if (!_verifyMessage(id, maxAge, message)) {
  says: getPrice reverts unless the message verifies
  for:
  - what
- id: recover
  source: '0x822b4c4713433c6b88547845850a39343bf0957e'
  file: lib/oracle/contracts/ReservoirOracle.sol
  lines:
  - 80
  - 103
  has: return signerAddress == RESERVOIR_ORACLE_ADDRESS;
  says: the recovered signer must equal the fixed oracle address
  for:
  - evidence-1
  - justification
  - what
- id: immutable
  source: '0x822b4c4713433c6b88547845850a39343bf0957e'
  file: lib/oracle/contracts/ReservoirOracle.sol
  line: 23
  has: address immutable RESERVOIR_ORACLE_ADDRESS;
  says: the signer address is immutable
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ctor
  source: '0x822b4c4713433c6b88547845850a39343bf0957e'
  file: src/PriceOracle.sol
  line: 12
  has: constructor(address reservoirSigner) ReservoirOracle(reservoirSigner) {}
  says: the signer is set only at deployment
  for:
  - action
- id: signer
  bytecode: '0x822b4c4713433c6b88547845850a39343bf0957e'
  has: 7f00000000000000000000000032da57e736e05f75aa4fae2e9be60fd904492726
  says: the deployed code embeds the signer 0x32da57e7…2726
  for:
  - justification
  - what
- id: delegation
  code: '0x32da57e736e05f75aa4fae2e9be60fd904492726'
  is: delegation
  target: '0x096965cceb716c99256a0fe5994873c184a8b1a6'
  says: the signer holds an EIP-7702 delegation, not real code
  for:
  - what
- id: "who-sends"
  source: "0x822b4c4713433c6b88547845850a39343bf0957e"
  file: "src/PriceOracle.sol"
  line: 16
  has: "function getPrice("
  says: "any account can ask for a price and brings the signed message"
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
- who: r-822b4c47, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-24, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PriceOracle (verified): getPrice accepts only messages signed by RESERVOIR_ORACLE_ADDRESS, immutable
    from deployment, no setter, no proxy, recovery with all gas; the signer holds an EIP-7702 delegation today,
    which still recovers. Re-rated from MEDIUM to INFORMATIONAL PQ-17; holds nothing, no known caller. The refuter
    agreed.'
- who: "reader-24"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyMessage (ReservoirOracle.sol:103) accepts only the immutable signer set in the constructor; no setter, no proxy, no ERC-1271; node shows the signer is a 7702 delegation"
  claims: "f02d248492dcb35293631ec810e3b9b0db0f31d221d34e1978cf1a2ac054e8cf"
related: []
---

## What happens

This oracle returns an NFT price only when the message is signed by one signer fixed at deployment. If that signer's account takes real code, every price check reverts; an EIP-7702 delegation, which the signer has today, keeps working. Readers of the oracle cannot make it vouch.

## Evidence

- [_verifyMessage](https://etherscan.io/address/0x822b4c4713433c6b88547845850a39343bf0957e#code) recovers the signature and accepts it only from the immutable oracle address.

## Reviewer notes

### Mechanism

getPrice (PriceOracle.sol 16-59) decodes the message and calls _verifyMessage (ReservoirOracle.sol 33-104), which recovers the signer with ecrecover and returns true only if it equals RESERVOIR_ORACLE_ADDRESS, an immutable set in the constructor (line 23, 27-29). The deployed code embeds 0x32da57e736e05f75aa4fae2e9be60fd904492726. No setter exists; the contract is not a proxy. The recovery is a STATICCALL with all remaining gas (GAS STATICCALL), so no fixed gas amount. Amended text: readers of the oracle need the key's signature and lose the price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: fixed gas: the precompile call forwards all gas (opcodes GAS, STATICCALL in the runtime code).
- Ruled out: a way to replace the signer: the address is immutable and no function sets it (PriceOracle.sol 9-60).
- Ruled out: the signer already having real code: at the block it holds an EIP-7702 delegation, which EIP-8151 still recovers.
- Ruled out: who relies on it: no dependents are listed and getPrice is a view function, so the 90-day transaction count says nothing; not claimed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
