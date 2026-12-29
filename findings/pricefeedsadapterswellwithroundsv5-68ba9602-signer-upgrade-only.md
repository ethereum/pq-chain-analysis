---
id: pricefeedsadapterswellwithroundsv5-68ba9602-signer-upgrade-only
format: 2
title: swETH/ETH price feed stops updating once signers move to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once four of five signers have real code, updates stop and readers can''t make them vouch; only an upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x68ba9602b2aee30847412109d2ee89063bf08ec2'
  name: PriceFeedsAdapterSwellWithRoundsV5
  code: verified
  code_url: https://etherscan.io/address/0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3#code
  proxy_of: '0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3'
  copies: 1
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the adapter to replace a data-signer key before that signer moves its account to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: ecrecover
  source: '0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3'
  file: contracts/__C0/@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: each data package's signer is recovered with a plain ecrecover
  for:
  - what
- id: index
  source: '0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3'
  file: contracts/__C0/@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol
  line: 212
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is looked up in the authorised signer list
  for:
  - what
- id: signers
  source: '0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3'
  file: contracts/swell/PriceFeedsAdapterSwellWithRounds.sol
  lines:
  - 33
  - 44
  has: if (signerAddress == 0x8BB8F32Df04c8b654987DAaeD53D6B6091e3B774) { return 0; }
  says: the authorised signers are five addresses fixed in the code; any other reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3'
  file: contracts/swell/PriceFeedsAdapterSwellWithRounds.sol
  lines:
  - 18
  - 20
  has: return 2;
  says: two distinct authorised signers are required
  for:
  - evidence-1
  - what
- id: count
  source: '0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3'
  file: contracts/__C0/@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol
  line: 237
  has: uniqueSignerCountForDataFeedIds[dataFeedIdIndex] < getUniqueSignersThreshold()
  says: values are counted per distinct authorised signer up to the threshold
  for:
  - what
- id: update
  source: '0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3'
  file: contracts/__C0/redstone-oracles-monorepo/packages/on-chain-relayer/contracts/core/RedstoneAdapterBase.sol
  lines:
  - 66
  - 77
  has: uint256[] memory oracleValues = getOracleNumericValuesFromTxMsg(dataFeedsIdsArray);
  says: the price update takes its values from the signed packages
  for:
  - what
- id: feed
  source: '0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3'
  file: contracts/swell/PriceFeedsAdapterSwellWithRoundsV5.sol
  lines:
  - 8
  - 13
  has: bytes32 constant private SWETH_ETH_ID = bytes32("SWETH/ETH");
  says: the deployed version serves one feed, SWETH/ETH
  for:
  - what
- id: impl-slot
  storage: '0x68ba9602b2aee30847412109d2ee89063bf08ec2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000293af9ca6c6f4b1ec799328d1759ef213a5e57a3'
  says: the proxy runs implementation 0x293af9ca
  for:
  - notes
- id: admin-slot
  storage: '0x68ba9602b2aee30847412109d2ee89063bf08ec2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000008223a6271d1e0bda019ee55d545d7b86eff1f573'
  says: the proxy's EIP-1967 admin is 0x8223a627
  for:
  - action
  - evidence-2
  - justification
- id: admin-upgrade
  selector: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: upgrade(address,address)
  says: the admin contract has the ProxyAdmin upgrade function
  for:
  - action
  - evidence-2
  - justification
- id: admin-owner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the ProxyAdmin is owned by 0x6906f3a0
  for:
  - action
  - evidence-2
  - justification
- id: safe-threshold
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owner is a multisig with threshold two
  for:
  - evidence-2
  - justification
- id: safe-owners
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getOwners()(address[])
  is:
  - '0xDed99B7F82A3DdaDa95bC102F7D172e74d24A981'
  - '0xeCad2Ed2847E2b5474e95A74e84d9532F7cf66B1'
  - '0x52acD229E2550518400d3aF420B80cfA843A5e6d'
  says: the multisig has three owners
  for:
  - notes
- id: threshold-live
  call: '0x68ba9602b2aee30847412109d2ee89063bf08ec2'
  fn: getUniqueSignersThreshold()(uint8)
  is: '2'
  says: the proxy requires two signers at the block
  for:
  - notes
- id: last-update
  call: '0x68ba9602b2aee30847412109d2ee89063bf08ec2'
  fn: getTimestampsFromLatestUpdate()(uint128,uint128)
  is:
  - 1748615410000
  - 1748615423
  says: the latest update was mined at 1748615423 (2025-05-30 14:30 UTC)
  for:
  - what
- id: round
  call: '0x68ba9602b2aee30847412109d2ee89063bf08ec2'
  fn: getLatestRoundId()(uint256)
  is: '10835'
  says: the proxy's storage holds 10,835 price rounds
  for:
  - notes
- id: signer-0-code
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 holds no code
  for:
  - notes
- id: signer-1-code
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 holds no code
  for:
  - notes
- id: signer-2-code
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 holds no code
  for:
  - notes
- id: signer-3-code
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 holds no code
  for:
  - notes
- id: signer-4-code
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 holds no code
  for:
  - notes
- id: who-sends
  source: '0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3'
  file: 'contracts/swell/PriceFeedsAdapterSwellWithRoundsV4.sol'
  line: 13
  has: 'function requireAuthorisedUpdater(address updater) public view override virtual {'
  says: 'only the updater accounts named in the code send an update; the signing keys are not asked'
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
reviews:
- who: r-68ba9602, the row's refuter
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-10, the reader who settled the row
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The live RedStone swETH/ETH price-feed proxy (added in #227 behind its removed implementation):
    a price counts only with two of five data-signer keys fixed in the implementation, by plain ecrecover, no ERC-1271
    path; no signer has code. The ProxyAdmin, owned by a 2-of-3 Safe, can upgrade to new keys. Re-rated HIGH to
    INFORMATIONAL (a migration notice, PQ-17). Last update 2025-05-30; not closed. The refuter agreed with every
    part; the author''s question on who holds the keys stays.'
- who: "reader-10"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and source checks hold: plain ecrecover against five constant signers, threshold 2, upgradeable via ProxyAdmin owned by a 2-of-3 Safe; no ERC-1271 path or signer setter"
  claims: "bdbef8cb7251ed25db9a59af5dd732ecbd4d5312d6a99348565ce4fd10e61ae6"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: four of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and only an upgrade replaces them"
  claims: "1a4a355b60bcde9ed1de371ae6fa571bbf89179cb0dba1e2f2375886ca4c71c1"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block; the readers record answers the closed question, and the signed path stays as the card says."
  claims: "07dc4ba68c7dc724d34579aaa3adaf74ddf78d0f52dca50168bb0f79670a8d3e"
related: []
---

## What happens

This swETH/ETH price adapter takes a new price only when two of five data-signer keys fixed in its code sign it with ECDSA. A signer with real code stops counting until an upgrade, and readers of the feed can't make it vouch. Its last update was on 30 May 2025.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0x293af9ca6c6f4b1ec799328d1759ef213a5e57a3#code) accepts only five addresses fixed in the code, and the threshold is two.
- [The proxy](https://etherscan.io/address/0x68ba9602b2aee30847412109d2ee89063bf08ec2#code) is upgraded through a ProxyAdmin owned by a contract with two-of-three owners.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase.sol lines 66-77) is the only function that writes the price: it checks the sender against fixed updater addresses, then reads the signed data packages appended to the calldata through getOracleNumericValuesFromTxMsg. For each package, RedstoneConsumerBase.sol (lines 208-212) recovers the signer with a plain ecrecover (SignatureLib.sol line 25, all gas forwarded) and calls getAuthorisedSignerIndex, which in PriceFeedsAdapterSwellWithRounds.sol (lines 33-44) compares the address with five constants and reverts otherwise. A value counts only when two distinct authorised signers sign it (threshold 2, lines 18-20; count check RedstoneConsumerBase.sol line 237). V5 keeps one feed, SWETH/ETH. The updater check limits who sends the transaction, not who signs. No function changes the signer list: only replacing the implementation through the proxy's ProxyAdmin (0x8223a627, owned by a 2-of-3 Safe 0x6906f3a0) does. The proxy's EIP-1967 implementation slot names 0x293af9ca at the block. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): the swETH price feed 0x061bb36f until block 22,582,039, and three older price feeds; that feed was upgraded to another source then. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for signers with real code: getAuthorisedSignerIndex compares the recovered address with constants only (PriceFeedsAdapterSwellWithRounds.sol lines 33-44).
- Ruled out: a fixed gas budget for the recovery: SignatureLib calls ecrecover in Solidity, which forwards all gas (line 25).
- Ruled out: a setter for the signer keys or a direct price write: none in the implementation; updateDataFeedsValues is the only function that writes a price.
- Ruled out: signers that already hold code: all five data-signer addresses hold no code at block 26,438,999.
- Ruled out: an unused implementation: this address is the proxy that holds the feed's state (round 10,835, last update 2025-05-30); its implementation 0x293af9ca has its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: the question about its readers is answered by that search and closed (#6131).
