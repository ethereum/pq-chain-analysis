---
id: sales721foreth-36269737-rotate-signer-before-migrating
format: 2
title: NFT flash-sale server key must rotate before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Purchases need a server key's ECDSA signature; the owner can replace that key, so it is a notice.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x36269737ce4e71c63a73934892a62a94b8ea271e'
  name: Sales721ForEth
  code: verified
  code_url: https://etherscan.io/address/0x36269737ce4e71c63a73934892a62a94b8ea271e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2043c22055991f17518fe50590db0804fefcd939'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new server key with setServerAddress or setTestServerAddress before a key's account moves to real
  code.
evidence_level: source
checks:
- id: recover
  source: '0x36269737ce4e71c63a73934892a62a94b8ea271e'
  file: contracts/Sales721ForEth.sol
  lines:
  - 587
  - 591
  has: require(ecrecover(hash, v, r, s) == serverAddress, "verify prod server sign failed");
  says: purchase recovers the signer with ecrecover and compares it with the stored prod or test server key
  for:
  - evidence-1
  - justification
  - what
- id: setters
  source: '0x36269737ce4e71c63a73934892a62a94b8ea271e'
  file: contracts/Sales721ForEth.sol
  lines:
  - 566
  - 572
  has: function setServerAddress(address targetAddress) public onlyOwner {
  says: the owner can replace the prod and test server keys
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x36269737ce4e71c63a73934892a62a94b8ea271e'
  fn: owner()(address)
  is: '0x2043c22055991f17518fe50590db0804fefcd939'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-live
  nonce: '0x2043c22055991f17518fe50590db0804fefcd939'
  is: 2034
  says: the owner is an account that has sent 2,034 transactions
  for:
  - action
  - justification
  - what
- id: owner-eoa
  code: '0x2043c22055991f17518fe50590db0804fefcd939'
  is: empty
  says: the owner has no code
  for:
  - justification
  - what
- id: server
  call: '0x36269737ce4e71c63a73934892a62a94b8ea271e'
  fn: serverAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the prod server key is unset
  for:
  - what
- id: testserver
  call: '0x36269737ce4e71c63a73934892a62a94b8ea271e'
  fn: testServerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the test server key is unset
  for:
  - what
- id: counter
  call: '0x36269737ce4e71c63a73934892a62a94b8ea271e'
  fn: getCurrentSaleID()(uint256)
  is: '1'
  says: the sale counter is still at its initial value 1, so no sale or auction was ever created
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-36269737-2, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-126, the reader who settled the row (also its author)
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Sales721ForETH, used alone: purchase is checked against a server key the owner stores, with ECDSA
    and no ERC-1271 path. Dormant at the block: both keys unset, no sale ever created, 0 ETH held; the owner, a
    live EOA, can set the keys. A key whose account takes real code stops counting, so it is a PQ-17 migration notice,
    INFORMATIONAL, re-rated from LOW. Corrections: I narrowed two sentences of the author''s text (the first sentence,
    and dropping ''open sales'' from the dormancy sentence); the refuter agreed with the card before that narrowing,
    and its answer is kept as refute-before-edit.json. The first refuter gave no answer.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: purchase checks a stored server key with ECDSA, both keys unset and no sale created (dormant), live owner sets the keys. INFORMATIONAL PQ-17 fits."
  claims: "f31964705e243b6a9d3f9da286a25ecaa5624de80a37cd13d9f184faf1342a91"
related: []
---

## What happens

This NFT sale contract checks each purchase against a server key stored by its owner, with ECDSA. It is dormant: both keys are unset and no sale was ever made; the owner can set the keys. A key whose account takes real code stops signing; an EIP-7702 delegation keeps working.

## Evidence

- [purchase](https://etherscan.io/address/0x36269737ce4e71c63a73934892a62a94b8ea271e#code) requires ecrecover(hash, v, r, s) to equal serverAddress or testServerAddress.
- [setServerAddress and setTestServerAddress](https://etherscan.io/address/0x36269737ce4e71c63a73934892a62a94b8ea271e#code) let the owner replace either key.

## Reviewer notes

### Mechanism

purchase (lines 579-669) first requires ecrecover(hash, v, r, s) to equal serverAddress for a sale marked prod, else testServerAddress (lines 587-591); it then loads the flash sale, takes payment and moves the seller's NFTs to the buyer. setServerAddress and setTestServerAddress (lines 566-572) are onlyOwner. At the block both keys read zero, getCurrentSaleID is 1 (the counter starts at 1, so no sale or auction was ever created), and the owner is an EOA with nonce 2034. A key holder that moves its account to real code no longer matches its stored key, so purchases of that environment fail until the owner sets a new key.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a server key with code: purchase has none (lines 587-591).
- Ruled out: a fixed gas amount for the recovery: purchase uses the plain ecrecover builtin, which forwards all gas (line 588).
- Ruled out: a proxy or implementation: the address is not a proxy, review data shows no proxies or copies running this code, and owner() is set.
- Ruled out: closed for good: the keys are unset, but the owner is a live EOA (nonce 2034, no code) that can set them and whitelist sellers.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
