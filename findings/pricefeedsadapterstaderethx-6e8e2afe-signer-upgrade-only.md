---
id: pricefeedsadapterstaderethx-6e8e2afe-signer-upgrade-only
format: 2
title: ETHx price feed signers must stay off real code until an upgrade
status: candidate
severity: INFORMATIONAL
justification: 'Once four of five signers have real code, updates stop and readers can''t make them vouch; only an upgrade helps.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6e8e2afe11c26ba3c470979df350a5ea669fdac4'
  name: PriceFeedsAdapterStaderEthx
  code: verified
  code_url: https://etherscan.io/address/0xeb9cdd70f7a6827808595394fb4f2d22394c34b2#code
  proxy_of: '0xeb9cdd70f7a6827808595394fb4f2d22394c34b2'
  copies: 2
  family: 53cc62cfb65e680bfc9802d028fd66d5
  upgradeable: 'yes'
  admin: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Upgrade the proxy to new signer keys before four of the five listed signers move their accounts to real
  code.
evidence_level: source
checks:
- id: readers
  ref: "https://github.com/ethereum/pq-chain-analysis/blob/01e8fec479d275af733a8e28b6b859c969c0bfd6/feed-readers/README.md"
  says: "the search for contracts that read this one, and what it found"
  for: [notes, justification]
- id: rec
  source: '0xeb9cdd70f7a6827808595394fb4f2d22394c34b2'
  file: '@redstone-finance/evm-connector/contracts/core/RedstoneConsumerBase.sol'
  lines:
  - 208
  - 212
  has: signerIndex = getAuthorisedSignerIndex(signerAddress);
  says: each signed package is recovered with ecrecover and the address is looked up in the signer list
  for:
  - justification
  - what
- id: signers
  source: '0xeb9cdd70f7a6827808595394fb4f2d22394c34b2'
  file: contracts/staderEthx/PriceFeedsAdapterStaderEthx.sol
  lines:
  - 34
  - 45
  has: revert SignerNotAuthorised(signerAddress);
  says: five constant addresses are the only authorised signers; any other reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: thr
  call: '0x6e8e2afe11c26ba3c470979df350a5ea669fdac4'
  fn: getUniqueSignersThreshold()(uint8)
  is: '2'
  says: two distinct signers are required
  for:
  - evidence-1
  - justification
  - what
- id: idx4
  call: '0x6e8e2afe11c26ba3c470979df350a5ea669fdac4'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x9c5ae89c4af6aa32ce58588dbaf90d18a855b6de'
  is: '4'
  says: the fifth fixed key is authorised signer 4
  for:
  - evidence-1
- id: other
  call: '0x6e8e2afe11c26ba3c470979df350a5ea669fdac4'
  fn: getAuthorisedSignerIndex(address)(uint8)
  args:
  - '0x0000000000000000000000000000000000000001'
  reverts_with: '0xec459bc00000000000000000000000000000000000000000000000000000000000000001'
  says: any other address is refused as a signer
  for:
  - evidence-1
- id: impl
  storage: '0x6e8e2afe11c26ba3c470979df350a5ea669fdac4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000eb9cdd70f7a6827808595394fb4f2d22394c34b2'
  says: the proxy runs the adapter that fixes the signer keys
  for:
  - justification
  - what
- id: admin
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: getProxyAdmin(address)(address)
  args:
  - '0x6e8e2afe11c26ba3c470979df350a5ea669fdac4'
  is: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  says: this ProxyAdmin controls the proxy
  for:
  - action
- id: adminowner
  call: '0x8223a6271d1e0bda019ee55d545d7b86eff1f573'
  fn: owner()(address)
  is: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  says: the ProxyAdmin's owner, a Safe, can upgrade the implementation
  for:
  - action
  - justification
  - what
- id: safeowners
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: getThreshold()(uint256)
  is: '2'
  says: the owning Safe needs two of its owners
  for:
  - action
- id: safenonce
  call: '0x6906f3a09bcc1b7cd3b0c8626724299618df4472'
  fn: nonce()(uint256)
  is: '69'
  says: the owning Safe has executed 69 transactions, so it is in use
  for:
  - action
- id: ts
  storage: '0x6e8e2afe11c26ba3c470979df350a5ea669fdac4'
  slot: '0x3d01e4d77237ea0f771f1786da4d4ff757fcba6a92933aa53b1dcef2d6bd6fe2'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'no update timestamps were ever saved: the feed was never updated'
  for:
  - what
- id: val
  call: '0x6e8e2afe11c26ba3c470979df350a5ea669fdac4'
  fn: getValueForDataFeed(bytes32)(uint256)
  args:
  - '0x4554487800000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x0565ce2a4554487800000000000000000000000000000000000000000000000000000000'
  says: the ETHx value is zero, so reading it reverts
  for:
  - what
- id: updater
  nonce: '0x378ab7b007b0cf1af7e10b78f3287d6f2bb4955f'
  is: 5683
  says: the fixed updater account is live and could start updates
  for:
  - notes
- id: who-sends
  source: '0xeb9cdd70f7a6827808595394fb4f2d22394c34b2'
  file: 'contracts/staderEthx/PriceFeedsAdapterStaderEthx.sol'
  line: 22
  has: 'function requireAuthorisedUpdater(address updater) public view override virtual {'
  says: 'only the updater accounts named in the code send an update; the signing keys are not asked'
  for:
  - what
  - justification
  - notes
- id: primary-prod
  source: '0x767619674cc4758cf64bf19de46964dac8fb7b11'
  file: MergedPriceFeedAdapterWithRoundsPrimaryProd.sol
  lines:
  - 12
  - 23
  has: '0x9c5AE89C4Af6aA32cE58588DBaF90d18a855B6de'
  says: RedStone's primary production adapter names the same five signer keys
  for:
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
- who: r-6e8e2afe, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-17, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: PriceFeedsAdapterStaderEthx proxy (verified implementation): updates need 2 of 5 signer addresses
    fixed in code, plain ecrecover, no ERC-1271, no setter; only a ProxyAdmin upgrade (owner a 2-of-3 Safe, 69 txs)
    replaces them. Dormant but open: no price stored yet; the fixed updater is live. Candidate. PQ-17, INFORMATIONAL.
    Refuter agreed.'
- who: "reader-17"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PriceFeedsAdapterStaderEthx proxy (verified implementation): updates need 2 of 5 signer addresses fixed in code, plain ecrecover, no ERC-1271, no setter; only a ProxyAdmin upgrade (owner a 2-of-3 S..."
  claims: "ae5949ac863dbd3bd72dd330907dd8b04f7dcbd849777895722418198d8b41b2"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: four of five signers with real code stop the feed (threshold and signers read from the chain), readers can't make them vouch, and only an upgrade replaces them"
  claims: "d5f09f91f2eecfab38fa025320cbe9051938a0941f6b609893ecb333c3501540"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The pinned readers record says none found, and the feed has never stored a price, so nothing relies on it and a halt locks no funds; INFORMATIONAL holds."
  claims: "c078e5a93d6ca71f1947076f5bab2bddafb637cf2d8892f030ee35ccb36ea4bc"
related: []
---

## What happens

This ETHx price feed stores a price only when two of five signer keys fixed in its code sign it with ECDSA. It has never stored one. Once four of the keys move to real code, updates stop until the proxy is upgraded. Readers of the feed can't make the key vouch; an EIP-7702 delegation still works.

## Evidence

- [getAuthorisedSignerIndex](https://etherscan.io/address/0xeb9cdd70f7a6827808595394fb4f2d22394c34b2#code) accepts only five fixed addresses as signers, and two distinct signers are required.

## Reviewer notes

### Mechanism

The proxy delegates to PriceFeedsAdapterStaderEthx 0xeb9cdd70 (EIP-1967 slot). updateDataFeedsValues (RedstoneAdapterBase, lines 66-78) first requires msg.sender to be the fixed updater 0x378ab7b0 (lines 22-26 of the adapter), then reads the signed payload: each package is recovered with ecrecover (RedstoneConsumerBase line 208) and the address goes to getAuthorisedSignerIndex, which maps five constant addresses to indexes 0-4 and reverts for any other (adapter lines 34-45). At least two distinct signers per feed are needed (getUniqueSignersThreshold returns 2, adapter lines 18-20; checked at RedstoneConsumerBase line 287). No function changes the signers; the ProxyAdmin 0x8223a627, owned by a 2-of-3 Safe 1.3.0 (nonce 69), can upgrade the implementation and so replace them. At the block the update timestamps are zero and the stored ETHx value is zero, so getValueForDataFeed reverts: the feed has never been updated. The updater 0x378ab7b0 is a plain account with nonce 5,683 and can start updates at any time, so the path is dormant, not closed. All five signers are plain accounts at the block. Readers of the feed can't make the key vouch and the contract never calls it: third-party.

### Checks

- Readers, from a search of calls, contract code and storage writes up to block 26,730,000 (check `readers`): none found. So a halt locks nobody's money for good: INFORMATIONAL (the census on #6070).
- Whose keys: the five signers are the keys RedStone's own primary production adapter names (check `primary-prod`). The updater's holder is not established, which changes nothing: only the Safe behind the ProxyAdmin can act. No reader and no stored price: nobody depends on the feed yet.
- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a replaceable signer set (rotate-signer-before-migrating): the five signers are constants in getAuthorisedSignerIndex (adapter lines 34-45) and no setter exists; only an upgrade through the ProxyAdmin replaces them.
- Ruled out: an ERC-1271 or code-size path for signers with code: the recovered address is only compared with the constants.
- Ruled out: the old row's name PriceFeedsAdapterSwell: at the block the proxy runs PriceFeedsAdapterStaderEthx (ETHx feed); the card describes that code.
- Ruled out: closed for good: the feed was never updated, but the updater key is live (nonce 5,683) and the ProxyAdmin's Safe is active (nonce 69).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: its readers named from a search; the rating stays (#6070).
- 2026-12-28: open questions answered: no reader was found, and the signers are RedStone's production keys (#6194).
