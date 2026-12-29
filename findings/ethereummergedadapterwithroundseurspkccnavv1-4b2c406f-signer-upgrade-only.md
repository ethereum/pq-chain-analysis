---
id: ethereummergedadapterwithroundseurspkccnavv1-4b2c406f-signer-upgrade-only
format: 2
title: Price feed stops updating if its signers move accounts to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Once three of five signers have real code, updates stop and readers can''t make them vouch; only an upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b2c406f0dbf7624a32971277da7b4c43a7a942b'
  name: EthereumMergedAdapterWithRoundsEurspkccNavV1
  code: verified
  code_url: https://etherscan.io/address/0xa219348b7c00118fe143c484d79248bc74fdd3be#code
  proxy_of: '0xa219348b7c00118fe143c484d79248bc74fdd3be'
  copies: 3
  family: 566ee5477c2dffbcc79c9c56d07e3c58
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 502
impact: liveness
unfixed: third-party
action: Upgrade the adapter to a new signer list before three or more of its five signer accounts move to real code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: name
  source: '0xa219348b7c00118fe143c484d79248bc74fdd3be'
  file: contracts/ethereumEurspkccNav/EthereumMergedAdapterWithRoundsEurspkccNavV1.sol
  line: 8
  has: contract EthereumMergedAdapterWithRoundsEurspkccNavV1 is MergedPriceFeedAdapterWithRoundsPrimaryProd
  says: the verified name of the code the proxy runs
  for:
  - name
- id: feedid
  source: '0xa219348b7c00118fe143c484d79248bc74fdd3be'
  file: contracts/ethereumEurspkccNav/EthereumMergedAdapterWithRoundsEurspkccNavV1.sol
  line: 17
  has: return bytes32("eurSPKCC_NAV");
  says: the feed it serves is eurSPKCC_NAV
  for:
  - what
- id: recover
  source: '0xa219348b7c00118fe143c484d79248bc74fdd3be'
  file: '@redstone-finance/evm-connector/contracts/libs/SignatureLib.sol'
  line: 43
  has: signerAddress = ecrecover(signedHash, v, r, s);
  says: each data package signer is recovered with ecrecover
  for:
  - what
- id: lookup
  source: '0xa219348b7c00118fe143c484d79248bc74fdd3be'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  line: 243
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: the recovered address is looked up in the authorised signer list
  for:
  - what
- id: signers
  source: '0xa219348b7c00118fe143c484d79248bc74fdd3be'
  file: '@redstone-finance/evm-adapters/contracts/price-feeds/data-services/MergedPriceFeedAdapterWithRoundsPrimaryProd.sol'
  lines:
  - 15
  - 22
  has: revert SignerNotAuthorised(signerAddress);
  says: five constant signer addresses are accepted; any other reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: threshold
  call: '0x4b2c406f0dbf7624a32971277da7b4c43a7a942b'
  fn: getUniqueSignersThreshold()(uint8)
  is: 3
  says: three distinct authorised signers are needed
  for:
  - action
  - evidence-1
  - justification
  - what
- id: impl
  storage: '0x4b2c406f0dbf7624a32971277da7b4c43a7a942b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000a219348b7c00118fe143c484d79248bc74fdd3be'
  says: the proxy runs the adapter implementation
  for:
  - evidence-2
- id: admin
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x4b2c406f0dbf7624a32971277da7b4c43a7a942b'
  is: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  says: the ProxyAdmin is this proxy's admin and can upgrade it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: paowner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the ProxyAdmin's owner, who can upgrade
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safethr
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: 2
  says: the owner is a Safe that needs two signatures
  for:
  - evidence-2
- id: who-sends
  source: '0xa219348b7c00118fe143c484d79248bc74fdd3be'
  file: 'contracts/ethereumEurspkccNav/EthereumMergedAdapterWithRoundsEurspkccNavV1.sol'
  line: 20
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
- who: r-4b2c406f, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: EUR price-feed adapter proxy: 3 of 5 hard-coded ECDSA signers; only an upgrade (ProxyAdmin owned
    by a 2-of-3 Safe) replaces them. PQ-17 INFORMATIONAL, filed as signer-upgrade-only. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Verified adapter: 3 of 5 hard-coded ECDSA signers, no setter, no 1271; the ProxyAdmin owned by a live 2-of-3 Safe can upgrade the list. PQ-17 INFORMATIONAL fits."
  claims: "f53e522be831a0a0b77f6418288581ce9a7c79d84fc795a9d0f08f7f31aa0fea"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: three of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and only an upgrade replaces them"
  claims: "127289eff87538edfea8c34dce4ac5b68550c5ab49071d31bfeb43b90a2ba5cc"
- who: "CPerezz:census-01a28342-StampB, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: 3-of-5 constant signers, upgrade only via a Safe-owned ProxyAdmin (checked); readers named from a search (MultiATM, oracle wrapper): swaps settle in one transaction, so a halt locks no user funds"
  claims: "66e1088692851a539093d92b9aa623bd7f45807e99948fd4d25d112680d9163c"
related: []
---

## What happens

This EURSPKCC NAV price feed accepts a new value only when three of five signer addresses fixed in its code sign it with ECDSA. A signer whose account takes real code stops counting. The list changes only by upgrading the proxy. Readers of the feed can't make the key vouch.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0xa219348b7c00118fe143c484d79248bc74fdd3be#code) accepts only five fixed signer addresses and needs three distinct ones.
- The [proxy](https://etherscan.io/address/0x4b2c406f0dbf7624a32971277da7b4c43a7a942b#code) is upgraded by a ProxyAdmin owned by a Safe that needs two signatures.

## Reviewer notes

### Mechanism

updateDataFeedsValues (RedstoneAdapterBase line 93) checks msg.sender against fixed updaters, then extracts the signed data packages from calldata. _extractDataPackage (RedstoneConsumerBase line 239-243) recovers each package signer with ecrecover (SignatureLib line 42) and passes it to getAuthorisedSignerIndex, which returns an index only for five constant addresses (MergedPriceFeedAdapterWithRoundsPrimaryProd lines 15-19) and reverts otherwise. getUniqueSignersThreshold returns 3. The list lives in implementation code; the EIP-1967 proxy points at 0xa219…d3be, its admin slot holds ProxyAdmin 0x8223…f573, whose owner is a Safe 1.3.0 with threshold 2 of 3 owners. Upgrading the implementation is the only way to change the signers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Readers of the feed lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): MultiATM 0xbd6ad96f and the oracle wrapper 0x87c4e3a0. MultiATM holds its operator's reserves; a user's swap pays in and out in one transaction. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for signers with code: getAuthorisedSignerIndex compares the recovered address with constants only and the library calls ecrecover directly.
- Ruled out: a setter for the signer list: there is none; the adapter has no storage for signers (initialize is empty), so only an upgrade replaces it.
- Ruled out: an unset or already-migrated key: all five signer addresses have no code at the block, and recent recoveries in the dossier come from them.
- Ruled out: a rated issue: the dossier lists no replay that fails under EIP-8151 alone and the recovery forwards all gas through Solidity's ecrecover; nothing breaks unless signers move to real code.
- Ruled out: the two other addresses of this code family are separate rows and not described here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
