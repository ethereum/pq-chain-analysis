---
id: redstonemainnetpriceprovider-2e597e6c-fixed-signer
format: 2
title: Unused RedStone price provider stops if three signer keys take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, readers of the oracle lose the fresh price and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  name: RedstoneMainnetPriceProvider
  code: verified
  code_url: https://etherscan.io/address/0x2e597e6c827a8527413c19065ec0725e03eeac6e#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Before a third signer account moves to real code, move any reader of this provider to one that accepts the
  signers' new keys.
evidence_level: source
checks:
- id: ecdsa
  source: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: each data package's signer comes from ecrecover
  for:
  - evidence-1
  - what
- id: index
  source: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  line: 239
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered signer must be an authorised node
  for:
  - evidence-1
  - what
- id: nodes
  source: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  file: '@redstone-finance/evm-connector/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol'
  lines:
  - 16
  - 31
  has: revert SignerNotAuthorised(signerAddress);
  says: the five signer addresses are constants in the code; any other signer reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thrsrc
  source: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  file: '@redstone-finance/evm-connector/contracts/data-services/PrimaryProdDataServiceConsumerBase.sol'
  lines:
  - 12
  - 14
  has: return 3;
  says: three distinct signers are needed
  for:
  - justification
  - what
- id: thr
  call: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  fn: getUniqueSignersThreshold()(uint8)
  is: 3
  says: the threshold at the block is 3
  for:
  - what
- id: bytes
  bytecode: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  has: 8bb8f32df04c8b654987daaed53d6b6091e3b774
  says: signer 0's address is compiled into the runtime code
  for:
  - what
- id: open
  source: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  file: contracts/core/RedstonePriceProvider.sol
  line: 48
  has: function updatePrice(bytes32[] memory dataFeedIds_) external {
  says: the update function is external with no access check and takes signed packages
  for:
  - what
- id: feedonly
  source: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  file: contracts/core/RedstonePriceProvider.sol
  lines:
  - 97
  - 103
  has: feeds[feedId_] = tokens_;
  says: the governor's only function rewrites a feed's token list, not the signers
  for:
  - action
  - justification
- id: impl
  storage: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no EIP-1967 implementation: the address runs its own code'
  for:
  - action
  - justification
- id: noup1
  selector: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  fn: upgradeTo(address)
  absent: true
  says: no upgrade function
  for:
  - action
  - justification
- id: noup2
  selector: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: no upgrade-and-call function
  for:
  - action
  - justification
- id: cweth
  storage: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  slot: '0x49e349d4f386739afdf8e55db7675b584d46c3b2a603eef62554e21dc437b5db'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the cached WETH price (cache mapping, slot 1) is empty
  for:
  - what
- id: cusdc
  storage: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  slot: '0x84893e0f271e5f8233d24aa85ba38e0d2ed8f0fc8f608c286ccee51e6c35dd6e'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the cached USDC price is empty
  for:
  - what
- id: stale
  call: '0x2e597e6c827a8527413c19065ec0725e03eeac6e'
  fn: getPriceInUsd(address)(uint256,uint256)
  args:
  - '0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2'
  reverts_with: price-too-behind
  says: 'reading the WETH price fails: no fresh price is stored'
  for:
  - what
- id: agg
  call: '0xfba0816a81bcabbf3829bed28618177a2bf0e82a'
  fn: providersAggregator()(address)
  is: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  says: the address provider this contract trusts names the price aggregator
  for:
  - what
- id: p0
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 0
  is: '0x0000000000000000000000000000000000000000'
  says: aggregator slot 0 is not this provider
  for:
  - what
- id: p1
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 1
  is: '0xdf0425d76ab0e6aba16b3168353b75d909f0915d'
  says: aggregator slot 1 is another provider
  for:
  - what
- id: p2
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 2
  is: '0x0000000000000000000000000000000000000000'
  says: aggregator slot 2 is empty
  for:
  - what
- id: p3
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 3
  is: '0x01c3ffac6ed33b2d4596307b1c5f7b6bf7d0b9cd'
  says: aggregator slot 3 is another provider
  for:
  - what
- id: p4
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 4
  is: '0x6edb5a3c164358cdae4661d2c8da79e70d355fb0'
  says: aggregator slot 4 is another provider
  for:
  - what
- id: p5
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 5
  is: '0x0000000000000000000000000000000000000000'
  says: aggregator slot 5 is empty
  for:
  - what
- id: p6
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 6
  is: '0x0000000000000000000000000000000000000000'
  says: aggregator slot 6 is empty
  for:
  - what
- id: p7
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 7
  is: '0x0000000000000000000000000000000000000000'
  says: aggregator slot 7 is empty
  for:
  - what
- id: p8
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 8
  is: '0x0000000000000000000000000000000000000000'
  says: aggregator slot 8 is empty
  for:
  - what
- id: p9
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 9
  is: '0x0000000000000000000000000000000000000000'
  says: aggregator slot 9 is empty
  for:
  - what
- id: p10
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 10
  is: '0x0000000000000000000000000000000000000000'
  says: aggregator slot 10 is empty
  for:
  - what
- id: p11
  call: '0x37ff84f9ebe44530074142de42469ae40051b92b'
  fn: priceProviders(uint8)(address)
  args:
  - 11
  reverts: true
  says: 'the aggregator has no slot 11: slots 0 to 10 are all'
  for:
  - what
- id: n0
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 has no code
  for:
  - what
- id: n1
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 has no code
  for:
  - what
- id: n2
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 has no code
  for:
  - what
- id: n3
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 has no code
  for:
  - what
- id: n4
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 has no code
  for:
  - what
- id: "who-sends"
  source: "0x2e597e6c827a8527413c19065ec0725e03eeac6e"
  file: "contracts/core/RedstonePriceProvider.sol"
  line: 48
  has: "function updatePrice(bytes32[] memory dataFeedIds_) external {"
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
- who: r-2e597e6c, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-21, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone mainnet price provider (verified): accepts prices only when 3 of 5 signer addresses
    fixed in its code sign; no setter, no upgrade path. Migration notice (PQ-17), re-rated from MEDIUM to INFORMATIONAL.
    Unused at the block (price caches empty, no aggregator slot names it), but anyone can post signed prices, so
    dormant, not closed. Open question on which contracts read it keeps whose empty and the card a candidate. Refuter
    agreed; no corrections.'
- who: "reader-21"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: every claim settled: source and node show ecrecover against five fixed code-less signers, threshold 3, no signer setter or upgrade path, empty cache, no aggregator slot"
  claims: "8ac63690fc65ab6e4ba8270c83bb4dcdee745931cc6bbda633d7c85fefac77a0"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Five constant signers, 3 needed, no code, no upgrade; the card says readers 'searched, none found', and the aggregator slots do not list it; INFORMATIONAL and third-party hold; all checks ok"
  claims: "557272f5e00aaad8a2ed350cc7e6e46d67bd1cb2876af8639b5b1cfb6affdaf6"
related: []
---

## What happens

It stores prices only from packages that three of five signer keys, fixed in its code, sign with ECDSA. Packages from an account with real code are refused; at three such signers, it stops. Readers of the oracle cannot make it vouch; a 7702 delegation still works.

## Evidence

- [The provider's code](https://etherscan.io/address/0x2e597e6c827a8527413c19065ec0725e03eeac6e#code) recovers each package signer with ecrecover and accepts only five constant addresses.

## Reviewer notes

### Mechanism

updatePrice (RedstonePriceProvider.sol line 48) has no access check and passes the requested feed ids to RedStone's _securelyExtractOracleValuesAndTimestampFromTxMsg, which reads signed data packages from calldata. SignatureLib.recoverSignerAddress (line 25) recovers each package signer with the ecrecover builtin, forwarding all gas, and RedstoneConsumerBase (line 239) maps it through getAuthorisedSignerIndex (PrimaryProdDataServiceConsumerBase.sol lines 16-31), which returns an index for five constant addresses and reverts with SignerNotAuthorised for any other, so one refused package reverts the whole update. Each feed needs three distinct signers (getUniqueSignersThreshold returns 3, lines 12-14). The address is not a proxy (EIP-1967 slot empty, no upgradeTo selectors), and the only governor function, updateFeed (lines 97-103), changes which tokens a feed id prices, not the signers. At the block the price cache of WETH and USDC is empty, getPriceInUsd(WETH) reverts price-too-behind, and none of the eleven provider slots of the price aggregator named by the address provider points to this address. Amended text: readers of the oracle need the key's signature and lose the fresh price when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: breaks by itself (gas): ecrecover is the Solidity builtin, which forwards all gas (SignatureLib line 25).
- Ruled out: an ERC-1271 or second path for signers with code: getAuthorisedSignerIndex reverts for any address but the five constants, and updatePrice is the only function that writes the price cache.
- Ruled out: a governor fix: updateFeed only rewrites the token list of a feed id; no function sets signers or code.
- Ruled out: closed for good: the five signer accounts have no code and updatePrice is public, so the path can be used again.
- Readers: searched, none found. No transaction or internal call to this address since block 19,400,000.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
