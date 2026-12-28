---
id: arbitrumprodexample-9eb4a2be-fixed-signer
format: 2
title: RedStone demo price reader fails if one of its five signers takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the feed lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9eb4a2be80abcaa9d6135041244b2327d09892d8'
  name: ArbitrumProdExample
  code: verified
  code_url: https://etherscan.io/address/0x9eb4a2be80abcaa9d6135041244b2327d09892d8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a consumer with a new signer list before any of these five signers moves its account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x9eb4a2be80abcaa9d6135041244b2327d09892d8'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 27
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each data package's signer is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: lookup
  source: '0x9eb4a2be80abcaa9d6135041244b2327d09892d8'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  line: 242
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is looked up in the authorised signer list
  for:
  - evidence-1
- id: list
  source: '0x9eb4a2be80abcaa9d6135041244b2327d09892d8'
  file: '@redstone-finance/evm-connector/contracts/data-services/ArbitrumProdDataServiceConsumerBase.sol'
  lines:
  - 16
  - 31
  has: if (signerAddress == 0x345Efd26098e173F811e3B9Af1B0e0a11872B38b) {
  says: the authorised signers are five addresses written as constants in the code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: notsigner
  source: '0x9eb4a2be80abcaa9d6135041244b2327d09892d8'
  file: '@redstone-finance/evm-connector/contracts/data-services/ArbitrumProdDataServiceConsumerBase.sol'
  line: 30
  has: revert SignerNotAuthorised(signerAddress);
  says: any other recovered address makes the read revert
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x9eb4a2be80abcaa9d6135041244b2327d09892d8'
  file: contracts/ArbitrumProdExample.sol
  lines:
  - 10
  - 12
  has: return 5;
  says: this contract requires five distinct signers
  for:
  - action
  - evidence-2
  - what
- id: thresholdcall
  call: '0x9eb4a2be80abcaa9d6135041244b2327d09892d8'
  fn: getUniqueSignersThreshold()(uint8)
  is: 5
  says: the threshold at the block is 5
  for:
  - evidence-2
- id: count
  source: '0x9eb4a2be80abcaa9d6135041244b2327d09892d8'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 317
  - 320
  has: revert InsufficientNumberOfUniqueSigners(
  says: a feed with fewer signers than the threshold reverts
  for:
  - evidence-2
  - what
- id: view
  source: '0x9eb4a2be80abcaa9d6135041244b2327d09892d8'
  file: contracts/ArbitrumProdExample.sol
  line: 14
  has: function getLatestPrice(bytes32 dataFeedId) public override view returns (uint256) {
  says: the price functions are read-only
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9eb4a2be80abcaa9d6135041244b2327d09892d8'
  is: 0
  says: the contract holds no ETH
  for:
  - what
- id: s0
  code: '0x345efd26098e173f811e3b9af1b0e0a11872b38b'
  is: empty
  says: signer 0 has no code at the block
  for:
  - justification
- id: s1
  code: '0xbd0c5ccd85d5831b10e3e49527b8cd67e2efaf39'
  is: empty
  says: signer 1 has no code at the block
  for:
  - justification
- id: s2
  code: '0x2f3e8ec88c01593d10ca9461c807660ff2d8db28'
  is: empty
  says: signer 2 has no code at the block
  for:
  - justification
- id: s3
  code: '0xb7f154bb5491565d215f4eb1c3fe3e84960627af'
  is: empty
  says: signer 3 has no code at the block
  for:
  - justification
- id: s4
  code: '0xe6b0de8f4b31f137d3c59b5a0a71e66e7d504ef9'
  is: empty
  says: signer 4 has no code at the block
  for:
  - justification
- id: "who-sends"
  source: "0x9eb4a2be80abcaa9d6135041244b2327d09892d8"
  file: "contracts/ArbitrumProdExample.sol"
  line: 14
  has: "function getLatestPrice(bytes32 dataFeedId) public override view returns (uint256) {"
  says: "any account reads the price, with signed data it brings itself"
  for:
  - what
  - justification
  - notes
- id: key1
  bytecode: "0x9eb4a2be80abcaa9d6135041244b2327d09892d8"
  has: "bd0c5ccd85d5831b10e3e49527b8cd67e2efaf39"
  says: "signer 1 is a constant in the code"
  for:
  - what
  - justification
- id: key2
  bytecode: "0x9eb4a2be80abcaa9d6135041244b2327d09892d8"
  has: "2f3e8ec88c01593d10ca9461c807660ff2d8db28"
  says: "signer 2 is a constant in the code"
  for:
  - what
  - justification
- id: key3
  bytecode: "0x9eb4a2be80abcaa9d6135041244b2327d09892d8"
  has: "b7f154bb5491565d215f4eb1c3fe3e84960627af"
  says: "signer 3 is a constant in the code"
  for:
  - what
  - justification
- id: key4
  bytecode: "0x9eb4a2be80abcaa9d6135041244b2327d09892d8"
  has: "e6b0de8f4b31f137d3c59b5a0a71e66e7d504ef9"
  says: "signer 4 is a constant in the code"
  for:
  - what
  - justification
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: MEDIUM
  pattern: PQ-17
reviews:
- who: r-9eb4a2be, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-25, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read-only RedStone example consumer needing all five ECDSA signers written into its code (threshold
    5), with no setter or proxy; any one signer taking real code makes every price read revert. PQ-17 notice, INFORMATIONAL
    from MEDIUM; holds nothing. Refuter agrees.'
- who: "reader-25"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: five constant signers with threshold 5; all view functions; holds 0 ETH; no owner or ERC-1271"
  claims: "968a9a6b375c99986b0b55f9bd8332249b3b249dfe816ecf5b6cb9ae2dd2dbc5"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five constant signers (all must sign), codeless, nonce 0, read-only, no funds; reader search named (none found); every part has a check; no Questions"
  claims: "694bd7252a0929f19d3fb13afa42ae1e37ecda9bbdba237448c975886159c5e1"
related: []
---

## What happens

This read-only RedStone example holds no funds and returns a price only when all five signers fixed in its code sign it with ECDSA. If any of them moves its account to real code, every price read reverts. Readers of the feed cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- The [verified source](https://etherscan.io/address/0x9eb4a2be80abcaa9d6135041244b2327d09892d8#code) recovers each price package with ecrecover and accepts only five signer addresses written in the code.
- Its [threshold](https://etherscan.io/address/0x9eb4a2be80abcaa9d6135041244b2327d09892d8#readContract) is 5, so every one of the five must sign each price.

## Reviewer notes

### Mechanism

getLatestPrice and getLatestPricesForManyAssets (ArbitrumProdExample.sol, view) call _securelyExtractOracleValuesAndTimestampFromTxMsg (RedstoneConsumerBase.sol). For each data package appended to the calldata it recovers the signer with ecrecover (SignatureLib.sol line 27) and calls getAuthorisedSignerIndex (line 242), which compares it with five constant addresses and reverts SignerNotAuthorised for any other (ArbitrumProdDataServiceConsumerBase.sol lines 16-31). Each feed needs getUniqueSignersThreshold distinct signers, overridden to 5 (ArbitrumProdExample.sol line 11), else InsufficientNumberOfUniqueSigners (RedstoneConsumerBase.sol lines 317-320). The contract has no storage-backed signer list, no setter and no proxy, so the list changes only with a new deployment. Under EIP-8151 a signer whose account has real code recovers nothing, so its package is refused and no feed can reach five signers. Amended text: readers of the feed need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: none in SignatureLib or RedstoneConsumerBase; a zero recovery reverts InvalidSignature.
- Ruled out: a setter or upgrade: the list is constants in getAuthorisedSignerIndex, not storage; the tool found no proxy slots, no upgrade selector, and no owner.
- Ruled out: a gas limit on the recovery: Solidity ecrecover forwards all gas, so nothing breaks with nobody migrating.
- Ruled out: key state: all five signer addresses have no code and nonce 0 at the block, and each one maps to its index 0-4.
- Ruled out: a direct path: the prices come only from signed packages; there is no function that sets or returns a price without signatures.
- Readers. Searched, none found: no transaction, call or static call reached this address in blocks 24,000,000 to 26,438,999 (execution traces of the archive), so nothing on chain reads prices here. Every contract's code and storage changes, blocks 14,000,000 to 26,700,000: none holds it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: checks tie the five signers to the contract.
- 2026-12-28: census reading: readers searched in the execution traces, none found (#6058 to #6061).
