---
id: bountygames-67e6e27d-rotate-signer-before-migrating
format: 2
title: Bounty Games signed mints stop if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  name: BountyGames
  code: verified
  code_url: https://etherscan.io/address/0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  file: contracts/BountyGames.sol
  line: 31
  has: require(recoverAddress(msg.sender, maxFreeMints, signature) == _signerAddress, "user cannot mint");
  says: a mint signature is accepted only if the recovered address equals the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa
  source: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  file: contracts/BountyGames.sol
  line: 192
  has: return ECDSA.recover(_hash(account, maxFreeMints), signature);
  says: the signature is recovered with ECDSA
  for:
  - notes
- id: freemint
  source: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  file: contracts/BountyGames.sol
  lines:
  - 51
  - 57
  has: external validSignature(maxFreeMints, signature) {
  says: freeMint needs the signer's signature and mints to the caller
  for:
  - what
  - whose
- id: wlmint
  source: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  file: contracts/BountyGames.sol
  lines:
  - 63
  - 66
  has: external payable validSignature(maxFreeMints, signature) {
  says: whitelistMint at the lower price needs the signer's signature
  for:
  - what
- id: setter
  source: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  file: contracts/BountyGames.sol
  lines:
  - 195
  - 197
  has: function setSignerAddress(address signerAddress) external onlyOwner {
  says: the owner can replace the signer
  for:
  - action
  - evidence-1
  - justification
- id: dates
  source: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  file: contracts/BountyGames.sol
  lines:
  - 87
  - 90
  has: function setSalesDates(uint start, uint end) external onlyOwner {
  says: the owner can set new sale dates
  for:
  - what
- id: signer
  storage: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  slot: '0x9'
  is: '0x0000000000000000000000003115fef0931af890bd4e600fd5f19591430663c1'
  says: the stored signer at the block
  for:
  - what
- id: signer-code
  code: '0x3115fef0931af890bd4e600fd5f19591430663c1'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: owner
  call: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  fn: owner()(address)
  is: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
  says: the owner at the block
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-nonce
  nonce: '0xb8c2a8ca44e96d970802dfd9261662c81c17f47d'
  min: 296
  says: the owner is a live account that has sent transactions
  for:
  - action
  - justification
- id: active
  call: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  fn: isSalesActive()(bool)
  is: false
  says: the sale is not active at the block
  for:
  - what
- id: end
  call: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  fn: endSalesTimestamp()(uint256)
  is: 1643569200
  says: the sale ended at 1643569200, 2022-01-30
  for:
  - what
- id: paid
  source: '0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73'
  file: contracts/BountyGames.sol
  lines:
  - 42
  - 44
  has: function mint(uint quantity) external payable {
  says: the paid mint needs no signature, only an open sale and the full price
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-67e6e27d, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-83, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: BountyGames: free and discounted mints require a signature that recovers the stored signer; setSignerAddress
    lets the owner (account without code, 296 transactions) replace it. Sale closed since 2022-01-30; the owner
    can reopen it. Paid mint and NFT unlocks use no signature. Migration notice, PQ-17, INFORMATIONAL (from LOW).
    Refuter agreed; no corrections by the reader.'
- who: "reader-83"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover shows free and allowlist mints require the stored signer; setSignerAddress is the owner's; active and end read the sale closed since January 2022"
  claims: "c3022a60228d4742498dc2cce90770deaa2703ab31f688cff93c027639fd1d38"
related: []
---

## What happens

Bounty Games lets allowlisted buyers mint free or discounted NFTs with a signature from one stored signer key. If that key's account takes real code, these mints fail; an EIP-7702 delegation keeps working. The sale closed in January 2022; the owner can reopen it.

## Evidence

- The [verified source](https://etherscan.io/address/0x67e6e27da4aead180d1b1dd220aa7cb1d3a60b73#code) accepts a mint signature only when it recovers the stored signer; the owner can replace it with setSignerAddress.

## Reviewer notes

### Mechanism

freeMint and whitelistMint (lines 51-71) run the validSignature modifier (line 31), which recovers an EIP-712 signature over (maxFreeMints, msg.sender) with OpenZeppelin ECDSA (line 192) and requires it to equal _signerAddress (storage slot 9, 0x3115fef0931af890bd4e600fd5f19591430663c1 at the block, an account with no code). setSignerAddress (lines 195-197, onlyOwner) replaces it. Both mints also need isSalesActive (line 84), false at the block: the window ended at 1643569200 (2022-01-30). setSalesDates (lines 87-90, onlyOwner) can reopen it. The owner 0xb8c2...f47d is an account with no code and nonce 296. The paid mint (lines 42-48) needs no signature, so a buyer can still mint at full price while the sale is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the modifier compares only the ECDSA result (line 31, line 192).
- Ruled out: a closed path: the sale window is over, but the owner, an account with no code that has sent 296 transactions, can reopen it with setSalesDates.
- Ruled out: an effect under EIP-8151 with nobody migrating: the recovery goes through the ECDSA library with all gas forwarded, and no replay is listed for this code.
- Ruled out: the lock and release of tokens (arrest, release, canUnlock false at the block, 442 tokens held by the contract) uses no signature and is not affected.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
