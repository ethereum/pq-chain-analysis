---
id: avalanchedemoexample-ac455974-fixed-signer
format: 2
title: Demo price reader fails if either of its two fixed signers takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the feed lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  name: AvalancheDemoExample
  code: verified
  code_url: https://etherscan.io/address/0xac455974edc1dc7a20a51696a28d8f098f0f6968#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep both demo signer keys free of real code while prices are read here, or deploy a new consumer before
  either key moves to code.
evidence_level: source
checks:
- id: recover
  source: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 27
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each package's signer is recovered with ecrecover
  for:
  - what
- id: lookup
  source: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  line: 242
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is looked up in the authorised signer list
  for:
  - action
  - what
- id: signer0
  source: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  file: '@redstone-finance/evm-connector/contracts/data-services/AvalancheDemoConsumerBase.sol'
  line: 19
  has: if (signerAddress == 0x3a7d971De367FE15D164CDD952F64205F2D9f10c) {
  says: the first authorised signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signer1
  source: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  file: '@redstone-finance/evm-connector/contracts/data-services/AvalancheDemoConsumerBase.sol'
  line: 21
  has: '} else if (signerAddress == 0x41ed5321B76C045f5439eCf9e73F96c6c25B1D75) {'
  says: the second authorised signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notauth
  source: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  file: '@redstone-finance/evm-connector/contracts/data-services/AvalancheDemoConsumerBase.sol'
  line: 24
  has: revert SignerNotAuthorised(signerAddress);
  says: any other recovered address makes the call revert
  for:
  - evidence-1
  - what
- id: threshold
  source: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  file: contracts/AvalancheDemoExample.sol
  lines:
  - 10
  - 12
  has: return 2;
  says: two distinct signers are required
  for:
  - evidence-1
  - justification
  - what
- id: count
  source: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  line: 318
  has: revert InsufficientNumberOfUniqueSigners(
  says: fewer distinct signers than the threshold makes the request revert
  for:
  - what
- id: thresholdcall
  call: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  fn: getUniqueSignersThreshold()(uint8)
  args: []
  is: '2'
  says: the deployed contract requires two unique signers
  for:
  - evidence-1
  - what
- id: bytes0
  bytecode: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  has: 3a7d971de367fe15d164cdd952f64205f2d9f10c
  says: the first signer address is in the runtime code
  for:
  - action
  - justification
- id: bytes1
  bytecode: '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  has: 41ed5321b76c045f5439ecf9e73f96c6c25b1d75
  says: the second signer address is in the runtime code
  for:
  - action
  - justification
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xac455974edc1dc7a20a51696a28d8f098f0f6968'
  is: '0'
  says: the contract holds no ETH
  for:
  - what
- id: "who-sends"
  source: "0xac455974edc1dc7a20a51696a28d8f098f0f6968"
  file: "contracts/AvalancheDemoExample.sol"
  line: 14
  has: "function getLatestPrice(bytes32 dataFeedId) public override view returns (uint256) {"
  says: "any account reads the price, with signed data it brings itself"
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
- who: r-ac455974, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: refuted
  note: 'disagree: action: empty, but a notice must say what to do first; it should read e.g. ''Keep both demo signer
    keys as plain or EIP-7702 accounts, or deploy a new consumer before either moves to code.'' (the card was edited
    after this answer)'
- who: reader-22, the reader who settled the row (also its author)
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone AvalancheDemoExample (verified): a price is returned only when both signer keys fixed
    in the code sign (threshold 2), recovered with all gas, no setter, no ERC-1271; view functions only, 0 ETH.
    Re-rated MEDIUM to INFORMATIONAL, PQ-17 (a migration notice). The refuter objected that the action was empty;
    the reader filled it (keep both demo keys free of real code, or deploy a new consumer).'
- who: "reader-22"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: RedStone AvalancheDemoExample (verified): a price is returned only when both signer keys fixed in the code sign (threshold 2), recovered with all gas, no setter, no ERC-1271; view functions only, 0..."
  claims: "67ceee9cc5d962fb93783ab7bf50bc31e7aee3392ef4d5de0ac1151e5a1a2c1d"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: a view-only price reader, 0 ETH; the reader search is named (traces 24.0M to the block, plus every code and storage change) and found none; two constant signers, so third-party."
  claims: "ae60b525336661ab8254f21fca64299e240769532644481c932db4e0e7159ead"
related: []
---

## What happens

This demo contract returns a price only when both of two signer keys written into its code sign it with ECDSA. If either key's account moves to real code, every price request fails. Readers of the feed cannot make it vouch; an EIP-7702 delegation keeps working. It holds no ETH.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0xac455974edc1dc7a20a51696a28d8f098f0f6968#code) accepts only two addresses fixed in the code, and the threshold of unique signers is 2.

## Reviewer notes

### Mechanism

getLatestPrice and getLatestPricesForManyAssets (view functions, AvalancheDemoExample.sol lines 14-22) read signed price packages appended to the calldata. _extractDataPackage (RedstoneConsumerBase.sol) recovers each package's signer with ecrecover (SignatureLib.sol line 27) and calls getAuthorisedSignerIndex (line 242), which returns 0 or 1 for two constant addresses and reverts for any other (AvalancheDemoConsumerBase.sol lines 19-24). _getAggregatedValues reverts with InsufficientNumberOfUniqueSigners when fewer than getUniqueSignersThreshold() = 2 distinct signers signed a feed (line 318). So both keys must sign; if either account takes real code, its recovery returns nothing under EIP-8151 and every request reverts. The contract is not a proxy and has no storage-backed signer list or setter, so only a new deployment changes the keys. Amended text: readers of the feed need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for signers with code: the recovery goes straight to ecrecover and the index lookup (SignatureLib.sol line 27, AvalancheDemoConsumerBase.sol lines 19-24).
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all available gas, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: the keys already moved: both signer addresses have no code and nonce 0 at the block; they sign off chain.
- Ruled out: a rated issue: the functions are view and return a price only; nothing is held or released here.
- Readers. Searched, none found: no transaction, call or static call reached this address in blocks 24,000,000 to 26,438,999 (execution traces of the archive), so nothing on chain reads prices here. Every contract's code and storage changes, blocks 14,000,000 to 26,700,000: none holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: census reading: readers searched in the execution traces, none found (#6058 to #6061).
