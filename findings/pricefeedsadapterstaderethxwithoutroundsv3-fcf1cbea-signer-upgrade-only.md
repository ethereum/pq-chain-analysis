---
id: pricefeedsadapterstaderethxwithoutroundsv3-fcf1cbea-signer-upgrade-only
format: 2
title: ETHx price adapter stops updating if its signers' accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once four of five signers have real code, updates stop and readers can''t make them vouch; only an upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcf1cbead3daefe4f345442c5fb8fdb08757478a'
  name: PriceFeedsAdapterStaderEthxWithoutRoundsV3
  code: verified
  code_url: https://etherscan.io/address/0x5f2041733b06dd040e3e46158ba93a04767427b6#code
  proxy_of: '0x5f2041733b06dd040e3e46158ba93a04767427b6'
  copies: 2
  family: d8eaba330cd60f6f5c5de6802fecc2e7
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the adapter to new signer addresses before any of its five signer keys' accounts moves to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: ecdsa
  source: '0x5f2041733b06dd040e3e46158ba93a04767427b6'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 25
  has: return ecrecover(signedHash, v, r, s);
  says: the signer of each data package is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: index
  source: '0x5f2041733b06dd040e3e46158ba93a04767427b6'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 220
  - 224
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address must be an authorised signer, else the call reverts
  for:
  - evidence-1
  - what
- id: signers
  source: '0x5f2041733b06dd040e3e46158ba93a04767427b6'
  file: contracts/staderEthx/PriceFeedsAdapterStaderEthxWithoutRoundsV3.sol
  lines:
  - 48
  - 54
  has: else if (signerAddress == 0x9c5AE89C4Af6aA32cE58588DBaF90d18a855B6de) { return 4; } else { revert SignerNotAuthorised(signerAddress);
  says: five signer addresses are written in the code; any other address reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fixed-in-code
  bytecode: '0x5f2041733b06dd040e3e46158ba93a04767427b6'
  has: 738bb8f32df04c8b654987daaed53d6b6091e3b774
  says: the first signer address is pushed as a constant in the implementation's runtime code, not read from storage
  for:
  - action
  - evidence-2
  - what
- id: threshold
  call: '0xfcf1cbead3daefe4f345442c5fb8fdb08757478a'
  fn: getUniqueSignersThreshold()(uint8)
  is: 2
  says: two distinct signers are required
  for:
  - evidence-1
  - what
- id: quorum
  source: '0x5f2041733b06dd040e3e46158ba93a04767427b6'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 299
  - 302
  has: revert InsufficientNumberOfUniqueSigners(
  says: the update reverts with fewer than the threshold of distinct signers
  for:
  - evidence-1
  - what
- id: zero-refused
  call: '0xfcf1cbead3daefe4f345442c5fb8fdb08757478a'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000000'
  reverts_with: '0xec459bc0'
  says: the zero address, what a failed recovery gives, is refused with SignerNotAuthorised
  for:
  - what
- id: feed-id
  call: '0xfcf1cbead3daefe4f345442c5fb8fdb08757478a'
  fn: getDataFeedIds()(bytes32[])
  is:
  - '0x4554487800000000000000000000000000000000000000000000000000000000'
  says: the adapter serves one feed, ETHx
  for:
  - what
- id: upgrade-fn
  selector: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: upgrade(address,address)
  says: the proxy admin has an upgrade function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-of-proxy
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: getProxyImplementation(address)(address)
  args:
  - '0xfcf1cbead3daefe4f345442c5fb8fdb08757478a'
  is: '0x5f2041733b06dd040e3e46158ba93a04767427b6'
  says: this proxy admin manages the adapter proxy and reports its current implementation
  for:
  - action
  - evidence-2
- id: admin-owner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the owner of the proxy admin, who can upgrade
  for:
  - action
  - evidence-2
- id: safe-threshold
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two of its owners
  for:
  - evidence-2
  - justification
- id: safe-owners
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getOwners()(address[])
  is:
  - '0xded99b7f82a3ddada95bc102f7d172e74d24a981'
  - '0xecad2ed2847e2b5474e95a74e84d9532f7cf66b1'
  - '0x52acd229e2550518400d3af420b80cfa843a5e6d'
  says: the Safe has three owners
  for:
  - notes
- id: last-update
  call: '0xfcf1cbead3daefe4f345442c5fb8fdb08757478a'
  fn: getTimestampsFromLatestUpdate()(uint128,uint128)
  is:
  - 1737025980000
  - 1737025991
  says: the last update was at block time 1,737,025,991, 2025-01-16 11:13 UTC
  for:
  - evidence-3
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the pinned block is at 2026-11-18, 22 months after the last update
  for:
  - evidence-3
  - what
- id: signer0-code
  code: '0x8bb8f32df04c8b654987daaed53d6b6091e3b774'
  is: empty
  says: signer 0 has no code at the block
  for:
  - notes
- id: signer1-code
  code: '0xdeb22f54738d54976c4c0fe5ce6d408e40d88499'
  is: empty
  says: signer 1 has no code at the block
  for:
  - notes
- id: signer2-code
  code: '0x51ce04be4b3e32572c4ec9135221d0691ba7d202'
  is: empty
  says: signer 2 has no code at the block
  for:
  - notes
- id: signer3-code
  code: '0xdd682daec5a90dd295d14da4b0bec9281017b5be'
  is: empty
  says: signer 3 has no code at the block
  for:
  - notes
- id: signer4-code
  code: '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: empty
  says: signer 4 has no code at the block
  for:
  - notes
- id: updater
  source: '0x5f2041733b06dd040e3e46158ba93a04767427b6'
  file: contracts/staderEthx/PriceFeedsAdapterStaderEthxWithoutRoundsV3.sol
  lines:
  - 27
  - 37
  has: revert UpdaterNotAuthorised(updater);
  says: updates are accepted only from five updater addresses, compared with msg.sender
  for:
  - notes
- id: who-sends
  source: '0x5f2041733b06dd040e3e46158ba93a04767427b6'
  file: 'contracts/staderEthx/PriceFeedsAdapterStaderEthxWithoutRoundsV3.sol'
  line: 27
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
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fcf1cbea, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: RedStone ETHx price adapter proxy (now PriceFeedsAdapterStaderEthxWithoutRoundsV3, not the Venus
    XVS code the old row named): an update needs ECDSA signatures from two of five signer keys fixed in the code,
    and only an upgrade by the 2-of-3 Safe that owns the ProxyAdmin can replace them. Re-rated from LOW to INFORMATIONAL
    PQ-17 on the same root issue: updates stop only if signer accounts take real code. Last update 2025-01-16, so
    it is dormant, not closed. The refuter agreed; who reads this feed is not established.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: getAuthorisedSignerIndex (PriceFeedsAdapterStaderEthxWithoutRoundsV3.sol:45-56) accepts five constant signers and reverts otherwise; threshold 2; only a ProxyAdmin upgrade (2-of-3 Safe) changes them"
  claims: "f20946cccb6a1351df691ce42a6809485818235b558e33951ec9ec34ac220b84"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: four of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and only an upgrade replaces them"
  claims: "f619047919cf02639c58dc6fa612a89ec4b22f6446d16e253a9b174f52a200a0"
- who: "CPerezz:census-01a28342-StampE, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only reader is price feed 0x1ba0c3c2; adapter's last update was 2025-01-16 and still is at 26,730,000, and it keeps answering its last value, so a key move changes nothing; 22 checks ok."
  claims: "7cc67966d9195166dcbb4b5da1081c1d1fb08a240fc0f2fb781e945489151ad1"
related: []
---

## What happens

This adapter stores an ETHx price that at least two of five signer keys in its code sign with ECDSA. A signer with real code is refused; below two usable signers, updates stop until an upgrade, and readers can't make a key vouch. Its last update was on 2025-01-16.

## Evidence

- [The adapter's code](https://etherscan.io/address/0x5f2041733b06dd040e3e46158ba93a04767427b6#code) recovers each signature with ECDSA, accepts five fixed signer addresses and needs two distinct ones.
- The signer list changes only with new code, which the [proxy admin](https://etherscan.io/address/0x8223a6271d1e0bda019ee55d545d7b86eff1f573), owned by a 2-of-3 Safe, can install.
- The [adapter](https://etherscan.io/address/0xfcf1cbead3daefe4f345442c5fb8fdb08757478a#readProxyContract) last stored a price on 2025-01-16.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase, line 94) first requires msg.sender to be one of five updater addresses fixed in the code (PriceFeedsAdapterStaderEthxWithoutRoundsV3, lines 27-37), then checks the data timestamps and calls getOracleNumericValuesFromTxMsg. For every signed data package appended to the calldata, _extractDataPackage (RedstoneConsumerBase, lines 216-224) recovers the signer with Solidity's ecrecover (SignatureLib, line 25) and asks getAuthorisedSignerIndex, which returns an index for five constant addresses (lines 45-56) and reverts for any other, including the zero address. _getAggregatedValues (lines 296-303) reverts unless at least getUniqueSignersThreshold() = 2 distinct signers gave a value for ETHx; the median is stored. The signer list is code, not storage (the first signer appears as a PUSH20 in the implementation's bytecode), so only an upgrade of the transparent proxy changes it: ProxyAdmin 0x8223...f573 holds upgrade(address,address) and is owned by Safe 1.3.0 0x6906...4472 with threshold 2 of 3 owners. At the block no signer address has code and none has sent a transaction. The packed timestamps slot shows the last update at block time 1,737,025,991 (2025-01-16 11:13 UTC), against 1,794,969,479 (2026-11-18) at the block: the feed is dormant, but nothing in the code closes it; an authorised updater can resume with fresh packages. Readers of the feed can't make the key vouch and the contract never calls it: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): the price feed 0x1ba0c3c2. The feed keeps its last price, and its updates had already stopped, so a key's move changes nothing for a reader. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a setter for the signers or the threshold: both are pure or view functions returning constants (lines 23-25, 45-56); the signer address is a PUSH20 in the bytecode.
- Ruled out: the updater gate: it compares msg.sender with constants (lines 27-37), no signature, so an updater with real code is not refused by the change.
- Ruled out: the signers' current state: all five have no code and nonce 0 at the block, so none is refused today.
- Ruled out: the earlier row named the code PriceFeedsAdapterVenusMainnetXvsV2; at the block the proxy runs PriceFeedsAdapterStaderEthxWithoutRoundsV3 (EIP-1967 slot and ProxyAdmin getProxyImplementation), with one feed, ETHx; this card describes that code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
