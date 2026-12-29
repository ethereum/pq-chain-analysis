---
id: exampleredstoneshowroom-f5839a9e-fixed-signer
format: 2
title: Demo price reads stop if the one fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the feed lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  name: ExampleRedstoneShowroom
  code: verified
  code_url: https://etherscan.io/address/0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new showroom with a replaceable signer before the demo signer's account takes real code; this one
  cannot change.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: ecrecover
  source: '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  file: ExampleRedstoneShowroom.sol
  line: 27
  has: return ecrecover(signedHash, v, r, s);
  says: the signer of each data package is recovered with plain ecrecover
  for:
  - justification
  - what
- id: lookup
  source: '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  file: ExampleRedstoneShowroom.sol
  line: 757
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is checked by getAuthorisedSignerIndex
  for:
  - evidence-1
  - justification
  - what
- id: fixed
  source: '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  file: ExampleRedstoneShowroom.sol
  lines:
  - 978
  - 981
  has: if (signerAddress == 0xf786a909D559F5Dee2dc6706d8e5A81728a39aE9) {
  says: only one constant address is authorised; any other reverts SignerNotAuthorised
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  file: ExampleRedstoneShowroom.sol
  lines:
  - 967
  - 969
  has: return 1;
  says: one signer is enough and required for each price
  for:
  - justification
  - what
- id: prices
  source: '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  file: ExampleRedstoneShowroom.sol
  lines:
  - 1011
  - 1019
  has: function getPrices() public view returns(uint256[] memory) {
  says: getPrices is a view function that extracts six signed prices from calldata
  for:
  - what
- id: pkg
  source: '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  file: ExampleRedstoneShowroom.sol
  line: 959
  has: '@redstone-finance/evm-connector/contracts/data-services/RapidDemoConsumerBase.sol'
  says: the signer constant comes from RedStone's rapid-demo consumer base
  for:
  - what
- id: const
  bytecode: '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  has: 73f786a909d559f5dee2dc6706d8e5a81728a39ae9
  says: the signer address is a constant pushed by the runtime code
  for:
  - action
  - what
- id: sel-prices
  selector: '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  fn: getPrices()
  says: getPrices is in the dispatcher
  for:
  - what
- id: signer-code
  code: '0xf786a909d559f5dee2dc6706d8e5a81728a39ae9'
  is: empty
  says: the signer's account has no code at the block, so its signatures recover today
  for:
  - justification
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: who-sends
  source: '0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa'
  file: 'ExampleRedstoneShowroom.sol'
  line: 1011
  has: 'function getPrices() public view returns(uint256[] memory) {'
  says: 'any reader calls it with the signed data in the call'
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
- who: r-f5839a9e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Example RedStone showroom whose view-only getPrices trusts one signer written into its code,
    with no owner, upgrade or ERC-1271. PQ-17 notice, INFORMATIONAL from MEDIUM; holds nothing. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getPrices accepts only one constant signer; no owner, upgrade or ERC-1271; holds nothing"
  claims: "6cb0260a3b77fbf162644470b6c7fc95a1524f07a01d4fe11cc4798c241384f0"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: readers of the feed need the key's signature and lose the fresh price; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "8eef12c4e171f50a0b0bf6f80e6b92cdc79c2918b5df1b17a5905c18c6fe4a09"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Demo showroom, getPrices is view-only and holds no ETH; the readers record (commit 01e8fec) names the search, none found; INFORMATIONAL holds; header facts match; 11 checks ok, every part covered."
  claims: "e4fd261c1c6180dc069df8aa83a7a8c3d86aafa1f5de90c3d9bc6fe6c40014cd"
related: []
---

## What happens

This RedStone demo contract returns six prices from call data signed with ECDSA by one key written into its code. Nothing can replace that key; if its account takes real code, every price read reverts. It holds no ETH; the price read is view-only. Readers of the feed can't make the key vouch.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0xf5839a9ef554ad59453d78867e3d7de2cd7e80aa#code) accepts only the constant 0xf786a909d559f5dee2dc6706d8e5a81728a39ae9 and reverts for any other recovered address.

## Reviewer notes

### Mechanism

getPrices (lines 1011-1019) asks getOracleNumericValuesFromTxMsg for BTC, ETH, BNB, AR, AVAX and CELO. _extractDataPackage recovers each data package's signer with SignatureLib.recoverSignerAddress, a plain ecrecover over r, s, v read from calldata (line 27), and passes it to getAuthorisedSignerIndex (line 757). RapidDemoConsumerBase (lines 971-983) returns index 0 only for the constant 0xf786a909D559F5Dee2dc6706d8e5A81728a39aE9 and reverts SignerNotAuthorised otherwise; the threshold is one signer (line 968). The constant is in the runtime code and the contract has no proxy, no setter and no storage for a signer. Under EIP-8151 a recovery of that key returns nothing once its account holds real code, so every getPrices call reverts; a delegation still recovers. The signer has no code and nonce 0 at the block. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the recovered address is only compared with the constant (lines 978-982).
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all remaining gas, so nothing breaks with nobody migrating.
- Ruled out: a proxy or upgrade: the tool found no DELEGATECALL and no upgrade selector; the signer is a code constant.
- Ruled out: a direct path without a signature: getPrices has none; every other public function is a view helper.
- Ruled out: locked funds: the contract holds no ETH and no priced tokens, and has no payable or transfer function.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
