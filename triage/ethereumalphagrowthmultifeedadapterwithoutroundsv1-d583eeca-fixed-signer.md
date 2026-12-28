---
id: ethereumalphagrowthmultifeedadapterwithoutroundsv1-d583eeca-fixed-signer
format: 2
title: Five fixed RedStone signers must keep plain keys or this adapter is redeployed
status: candidate
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the feed lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd583eecaa7bbde0d8ad3c84b8dac4d9612f823b4'
  name: EthereumAlphaGrowthMultiFeedAdapterWithoutRoundsV1
  code: verified
  code_url: https://etherscan.io/address/0xd583eecaa7bbde0d8ad3c84b8dac4d9612f823b4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Deploy a new adapter with a new signer list before any of the five RedStone signer accounts takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xd583eecaa7bbde0d8ad3c84b8dac4d9612f823b4'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 43
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each package signature is recovered with ecrecover
  for:
  - justification
  - what
- id: index
  source: '0xd583eecaa7bbde0d8ad3c84b8dac4d9612f823b4'
  file: '@redstone-finance/eth-contracts/contracts/price-feeds/data-services/MultiFeedAdapterWithoutRoundsPrimaryProd.sol'
  lines:
  - 15
  - 21
  has: revert SignerNotAuthorised(signerAddress);
  says: the recovered address must be one of five constants, otherwise the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0xd583eecaa7bbde0d8ad3c84b8dac4d9612f823b4'
  fn: getUniqueSignersThreshold()(uint8)
  is: '3'
  says: three distinct signers are needed
  for:
  - evidence-1
  - justification
  - what
- id: noproxy
  selector: '0xd583eecaa7bbde0d8ad3c84b8dac4d9612f823b4'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - action
  - justification
- id: s0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 has no code
  for:
  - what
- id: s1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: s2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: s3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: s4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 has no code
  for:
  - what
- id: "who-sends"
  source: "0xd583eecaa7bbde0d8ad3c84b8dac4d9612f823b4"
  file: "@redstone-finance/eth-contracts/contracts/price-feeds/without-rounds/MultiFeedAdapterWithoutRounds.sol"
  line: 56
  has: "function updateDataFeedsValuesPartial(bytes32[] memory dataFeedsIds) public {"
  says: "updateDataFeedsValuesPartial doesn't limit who sends it: any account can bring the signature"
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
- who: r-d583eeca, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-23, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone multi-feed adapter (EthereumAlphaGrowthMultiFeedAdapterWithoutRoundsV1): a price is
    stored only when 3 of 5 signers fixed as constants in code sign it (ecrecover, all gas forwarded), and the sender
    is one of nine fixed updaters; no proxy, no setter, no ERC-1271. Re-rated MEDIUM -> INFORMATIONAL PQ-17 (migration
    notice: needs signers to move their accounts to code; holds nothing). Fix: a new adapter with a new list. Candidate:
    which feeds it holds and whether it is updated (only its logs show it). Refuter agreed; its wording note (a
    recovery failure reverts the whole update) does not change what the card says; no correction by the reader.'
- who: "reader-23"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: five constant signers in getAuthorisedSignerIndex (MultiFeedAdapterWithoutRoundsPrimaryProd.sol 15-21), threshold 3 on node, ecrecover only, no setter or upgrade"
  claims: "f64a7fd9fd68e346a54d3a5c7e5c4c12602321e4e33c8581845fca0567e21167"
related: []
---

## What happens

The adapter stores a price only when a package carries ECDSA signatures from three distinct signers out of five addresses written in its code. A signer whose account takes real code stops counting. Readers of the feed cannot make it vouch; a 7702 delegation still works. All five have no code today.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0xd583eecaa7bbde0d8ad3c84b8dac4d9612f823b4#code) accepts five fixed addresses and reverts on any other; the threshold is 3.

## Reviewer notes

### Mechanism

updateDataFeedsValuesPartial (MultiFeedAdapterWithoutRounds.sol line 56) reads the RedStone payload from calldata; for each data package RedstoneConsumerBase recovers the signer with SignatureLib.recoverSignerAddress (ecrecover, line 43) and calls getAuthorisedSignerIndex (line 243), which compares it with five constant addresses and reverts otherwise (MultiFeedAdapterWithoutRoundsPrimaryProd.sol lines 12-23). getUniqueSignersThreshold returns 3. The child contract only adds a msg.sender allow-list of updaters in _validateBlockTimestamp, which does not use signatures. The contract is not a proxy and has no setter for the list. Amended text: readers of the feed need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an upgrade path: no proxy slots, no DELEGATECALL and no upgrade selector (tool facts), and no owner().
- Ruled out: an ERC-1271 path for signers with code: recoverSignerAddress only calls ecrecover and reverts on address zero.
- Ruled out: the updater allow-list (MAIN/FALLBACK/MANUAL/OEV and five others): it compares msg.sender, so EIP-8151 does not touch it.

### Questions

- Which data feeds this adapter holds and whether it was updated recently: the probed feeds ETH, BTC, USDC, weETH and wstETH hold no value at the block, and only the adapter's ValueUpdate logs can tell whether it is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
