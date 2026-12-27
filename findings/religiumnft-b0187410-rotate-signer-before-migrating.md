---
id: religiumnft-b0187410-rotate-signer-before-migrating
format: 2
title: Religium NFT owner must hand over its key before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Minting stops only if the owner moves its account to real code; the owner can first transfer ownership.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb018741055e4f5816e9f69968166fd90e9c3dcc8'
  name: ReligiumNFT
  code: verified
  code_url: https://etherscan.io/address/0xb018741055e4f5816e9f69968166fd90e9c3dcc8#code
  copies: 1
  admin: '0xad3f5342775a748309dc192461c4338d3b5ee3b7'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a fresh key with transferOwnership before moving the owner account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xb018741055e4f5816e9f69968166fd90e9c3dcc8'
  file: ReligiumNFT.sol
  line: 2389
  has: return ECDSA.recover(digest, signature);
  says: the voucher's EIP-712 digest is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xb018741055e4f5816e9f69968166fd90e9c3dcc8'
  file: ReligiumNFT.sol
  line: 1853
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover precompile
  for:
  - what
- id: match
  source: '0xb018741055e4f5816e9f69968166fd90e9c3dcc8'
  file: ReligiumNFT.sol
  line: 2402
  has: require(signer == owner(), "Invalid signature");
  says: a voucher counts only if its recovered signer is the current owner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xb018741055e4f5816e9f69968166fd90e9c3dcc8'
  file: ReligiumNFT.sol
  line: 2405
  has: _safeMint(msg.sender, voucher.tokenId);
  says: redeem mints the token to the caller
  for:
  - what
- id: payout
  source: '0xb018741055e4f5816e9f69968166fd90e9c3dcc8'
  file: ReligiumNFT.sol
  line: 2409
  has: '(bool ok, ) = owner().call{value: msg.value}("");'
  says: the price is forwarded to the owner
  for:
  - what
  - whose
- id: rotate
  source: '0xb018741055e4f5816e9f69968166fd90e9c3dcc8'
  file: ReligiumNFT.sol
  lines:
  - 105
  - 108
  has: function transferOwnership(address newOwner) public virtual onlyOwner {
  says: the owner can install a new owner, which becomes the voucher signer
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xb018741055e4f5816e9f69968166fd90e9c3dcc8'
  fn: owner()(address)
  is: '0xad3f5342775a748309dc192461c4338d3b5ee3b7'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xad3f5342775a748309dc192461c4338d3b5ee3b7'
  is: empty
  says: the owner has no code at the block
  for:
  - evidence-2
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xb018741055e4f5816e9f69968166fd90e9c3dcc8'
  is: '0'
  says: the contract keeps no ETH; sale proceeds go to the owner
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b0187410, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: One refuter agreed: vouchers must recover the owner, who can hand the key over by a direct call;
    INFORMATIONAL instead of LOW'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: redeem needs a voucher recovering owner(), who can transfer ownership by a direct call first: PQ-17, INFORMATIONAL."
  claims: "3eadf76f1ff3b867f680346d808fda655a66865742ca0eeb3872820d2ee4f930"
related: []
---

## What happens

Religium NFT mints a token to whoever redeems a voucher signed with the owner's ECDSA key, and sends the price to the owner. If the owner's account takes real code, its vouchers stop counting and minting stops; an EIP-7702 delegation keeps working.

## Evidence

- [redeem](https://repo.sourcify.dev/contracts/full_match/1/0xb018741055e4f5816e9f69968166fd90e9c3dcc8/) recovers the voucher signer with ECDSA and requires it to equal owner().
- The [owner](https://etherscan.io/address/0xad3f5342775a748309dc192461c4338d3b5ee3b7) is an account without code and can call transferOwnership.

## Reviewer notes

### Mechanism

redeem (lines 2392-2414) checks the token is not yet minted, that msg.value equals the voucher price and that the URI hash matches, then _verify (lines 2387-2390) builds the EIP-712 digest and calls ECDSA.recover, which calls ecrecover (line 1853). Line 2402 requires the recovered address to equal owner(). On success it mints to msg.sender and forwards the price to owner() with a plain call. owner() is the Ownable _owner slot; transferOwnership (line 105) is onlyOwner and replaces it. At the block the owner is 0xad3f5342775a748309dc192461c4338d3b5ee3b7, an account with no code and nonce 13, and token 1 is minted.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: redeem compares only the ecrecover result with owner() (line 2402), and ECDSA.recover has no isValidSignature branch.
- Ruled out: a rated issue (vouchers already acted on): the buyer pays inside the same redeem call, so a voided voucher costs the buyer nothing.
- Ruled out: a fixed gas amount: ECDSA.recover calls ecrecover through Solidity's built-in with all gas.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
