---
id: bear-e67b39f9-rotate-signer-before-migrating
format: 2
title: 'Billionaire Bears: set a signer and replace it before it takes real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves to real code; the owner can set or replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  name: BEAR
  code: verified
  code_url: https://etherscan.io/address/0xe67b39f92844ce0fea3958198e64db8f58f141cd#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a whitelist signer whose account has no real code, and replace it with changeSigner before it takes
  real code.
evidence_level: source
checks:
- id: recover
  source: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  file: BEAR.sol
  line: 1938
  has: require(signatureContract == ecrecover(
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: phase
  source: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  file: BEAR.sol
  line: 1936
  has: if(whitelistedPhase){
  says: the signature is checked only in the whitelist phase
  for:
  - evidence-1
  - what
- id: setter
  source: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  file: BEAR.sol
  lines:
  - 1837
  - 1839
  has: function changeSigner(address signer) public onlyOwner {
  says: the owner replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: flip
  source: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  file: BEAR.sol
  lines:
  - 1914
  - 1915
  has: function flipSaleState() public onlyOwner {
  says: the owner can open the sale
  for:
  - what
- id: owner
  call: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  fn: owner()(address)
  is: '0xc314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0xc314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee'
  is: empty
  says: the owner is an account with no code
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xc314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee'
  is: 1
  says: the owner has sent one transaction
  for:
  - what
- id: sale
  call: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  fn: saleIsActive()(bool)
  is: false
  says: the sale is off at the block
  for:
  - evidence-3
  - what
- id: supply
  call: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  fn: totalSupply()(uint256)
  is: 0
  says: no token was ever minted
  for:
  - evidence-3
  - what
- id: whitelist
  call: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  fn: whitelistedPhase()(bool)
  is: true
  says: the whitelist phase is on
  for:
  - what
- id: slot10
  storage: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  slot: '0xa'
  is: '0x000000000000000000000000c314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee'
  says: slot 10 holds the owner, which fixes the storage layout
  for:
  - what
- id: slot16
  storage: '0xe67b39f92844ce0fea3958198e64db8f58f141cd'
  slot: '0x10'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: whitelistedPhase is on and the signer packed beside it is zero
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
- who: r-e67b39f9, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-115, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BEAR NFT: in the whitelist phase mintBEAR accepts a pass only from the one stored signer, replaceable
    only by the owner with changeSigner, no ERC-1271 path. PQ-17 migration notice, re-rated LOW to INFORMATIONAL:
    it breaks only if the signer''s account takes real code. Dormant at the block: sale off, nothing minted, signer
    unset; the owner, a live account without code, can set one. The refuter agreed on every part; no corrections.'
- who: "reader-115"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintBEAR compares ecrecover with signatureContract (BEAR.sol:1938) in the whitelist phase; changeSigner is onlyOwner (1837); node shows sale off, supply 0, signer unset, owner an EOA"
  claims: "50fdc5904fccb064cfabf85088cc146db13c66011d65cd35c5f1c4e00a2cf151"
related: []
---

## What happens

In the whitelist phase the mint accepts only a pass signed by one stored key, which the owner replaces. At this block the sale is off, no bear was ever minted and the signer is unset; the owner can set both. A signer whose account takes real code is refused, so whitelist mints fail until replaced.

## Evidence

- [mintBEAR](https://repo.sourcify.dev/contracts/full_match/1/0xe67b39f92844ce0fea3958198e64db8f58f141cd/) recovers the pass with ecrecover and accepts only the stored signer.
- [changeSigner](https://repo.sourcify.dev/contracts/full_match/1/0xe67b39f92844ce0fea3958198e64db8f58f141cd/) replaces that key; the owner that calls it is an account with no code.
- The [contract](https://etherscan.io/address/0xe67b39f92844ce0fea3958198e64db8f58f141cd#readContract) reports the sale off and a total supply of zero at this block.

## Reviewer notes

### Mechanism

mintBEAR (line 1929) requires saleIsActive (line 1930), the price, maxPurchase, MAX and a 20-per-wallet cap. While whitelistedPhase is true (line 1936) it requires the deadline and that ecrecover of the eth-signed hash of (this, msg.sender, deadline) equals signatureContract (line 1938). Under EIP-8151 a signer with real code recovers nothing, so the comparison fails and the mint reverts. changeSigner (line 1837) is onlyOwner and is the only writer of signatureContract. flipSaleState (line 1914) toggles the sale; includeEveryone (line 1921) ends the whitelist phase for good, after which mintBEAR checks no signature. Storage slot 16 holds whitelistedPhase (low byte, 1) packed with signatureContract (zero); slot 10 holds the owner, matching owner(). At the block saleIsActive() is false, totalSupply() is 0, and owner() is 0xc314bafca5e152a1ed8ceb9dbdc2f518c1d1b9ee, an account with no code and nonce 1, which can call changeSigner, flipSaleState and includeEveryone.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: mintBEAR compares ecrecover's answer only (line 1938), and the source has no isValidSignature.
- Ruled out: the path being closed for good: the owner is an account with no code, and changeSigner and flipSaleState are onlyOwner.
- Ruled out: a signature rechecked after another party relied on it: the pass is checked in the same call that mints.
- Ruled out: a fixed gas amount: Solidity's ecrecover forwards all gas.
- Ruled out: the pass being the only way in: includeEveryone, by the owner, ends the whitelist phase and the mint then checks no signature.
- Ruled out: an implementation used by proxies: the address is not a proxy and its own state holds the owner and price set by its constructor.
- Ruled out: the key holder: the signer is unset, so there is none to name.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
