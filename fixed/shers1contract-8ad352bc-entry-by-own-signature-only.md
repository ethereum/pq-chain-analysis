---
id: shers1contract-8ad352bc-entry-by-own-signature-only
format: 2
title: SHER NFT whitelist buyers whose accounts take real code can no longer mint
status: confirmed
severity: INFORMATIONAL
justification: Only a buyer who moves its own account to real code loses the whitelist mint, which is paused at
  the block.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  name: SHERS1Contract
  code: verified
  code_url: https://etherscan.io/address/0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x58e2c833e7dab378cf9ec3d8fd10c89214678991'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before reopening the whitelist, tell buyers to mint from an account without real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: wl-sig
  source: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  file: SHERS1Contract.sol
  lines:
  - 2150
  - 2153
  has: require(check(hash, code, signature)==msg.sender
  says: the whitelist mint requires the recovered signer to equal the caller
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  file: SHERS1Contract.sol
  line: 2171
  has: return ECDSA.recover(digest, signature);
  says: the whitelist signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecrec
  source: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  file: SHERS1Contract.sol
  line: 520
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls Solidity's ecrecover with no gas amount
  for:
  - notes
- id: no-1271
  selector: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - what
- id: wl-paused
  call: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  fn: pauseWL()(bool)
  is: 'true'
  says: the whitelist mint is paused at the block
  for:
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  fn: paused()(bool)
  is: 'false'
  says: the contract as a whole is not paused
  for:
  - notes
- id: setter
  source: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  file: SHERS1Contract.sol
  lines:
  - 2095
  - 2096
  has: function setPauseWL(bool _bool) external onlyOwner{
  says: the owner sets or lifts the whitelist pause
  for:
  - action
  - evidence-2
  - what
- id: owner
  call: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  fn: owner()(address)
  is: '0x58e2c833e7dab378cf9ec3d8fd10c89214678991'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x58e2c833e7dab378cf9ec3d8fd10c89214678991'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x58e2c833e7dab378cf9ec3d8fd10c89214678991'
  is: 108
  says: the owner has sent 108 transactions
  for:
  - notes
- id: supply
  call: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  fn: totalSupply()(uint256)
  is: '42'
  says: tokens minted
  for:
  - notes
- id: wl-minted
  call: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  fn: mintedWhitelistedNFTs()(uint256)
  is: '14'
  says: tokens minted through the whitelist
  for:
  - notes
- id: public-mint
  source: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  file: SHERS1Contract.sol
  lines:
  - 2141
  - 2148
  has: require(cost * _nftCount == msg.value
  says: the public mint takes no signature and charges cost per token
  for:
  - notes
- id: cost
  call: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  fn: cost()(uint256)
  is: '100000000000000000'
  says: the public price per token
  for:
  - notes
- id: cost-wl
  call: '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  fn: costWL()(uint256)
  is: '60000000000000000'
  says: the whitelist price per token
  for:
  - notes
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-20
reviews:
- who: r-8ad352bc, the row's refuter
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-165, the reader who settled the row
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Not EIP-7702 logic: the SHER NFT collection, whose whitelist mint requires an ECDSA signature that
    recovers to the caller, with no ERC-1271 path. Moved to PQ-21, INFORMATIONAL, liveness; the whitelist is paused
    at the block and its owner, a live key, can reopen it. The buyer both signs and sends, so the vouch covers it:
    no unfixed, headed for fixed/. Refuter agrees; card checked and stamped.'
- who: "reader-165"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintNFTwhitelist requires check(...)==msg.sender (SHERS1Contract.sol:2153) via ECDSA.recover, no 1271 selector; pauseWL true, owner EOA can reopen via setPauseWL"
  claims: "c6242f485444bff772a0d85fe1ac113a4496b140effb22b2e044b0598f966f87"
related: []
---

## What happens

The SHER NFT whitelist mint requires an ECDSA signature that recovers to its caller, with no ERC-1271 path. A buyer whose account takes real code can no longer mint there; an EIP-7702 delegation keeps working. The whitelist is paused at the block; its owner, an account without code, can reopen it.

## Evidence

- [mintNFTwhitelist](https://etherscan.io/address/0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c#code) requires the address recovered from the buyer's signature to equal the caller.
- [pauseWL](https://etherscan.io/address/0x8ad352bcf64fe11ff4195a7473b0396e1a5c338c#readContract) is true at the block, and setPauseWL lets the owner reopen the whitelist.

## Reviewer notes

### Mechanism

mintNFTwhitelist (lines 2150-2161) requires pauseWL to be false (line 2151) and check(hash, code, signature) to equal msg.sender (line 2153), then mints to msg.sender. check calls _verify, which recovers the EIP-712 digest with OpenZeppelin ECDSA.recover (line 2171); that calls Solidity's ecrecover (line 520). The code holds no isValidSignature(bytes32,bytes) selector. At the block paused() is false, pauseWL is true, 42 tokens are minted, 14 of them through the whitelist. setPauseWL (lines 2095-2096) is onlyOwner; owner() is 0x58e2c833e7dab378cf9ec3d8fd10c89214678991, an account without code with nonce 108. The contract holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: EIP-7702 account logic (the row's earlier root issue): the recovered address is compared with msg.sender (line 2153), not with the contract's own address; this address is an NFT collection with its own owner and 42 minted tokens.
- Ruled out: a direct call for the same act: mintNFT (lines 2141-2148) mints without a signature, but at the public price (cost is 0.1 ETH, costWL 0.06 ETH) and from the public allocation, not the whitelist's.
- Ruled out: path closed for good: pauseWL is true, but setPauseWL is onlyOwner and the owner is an account without code with nonce 108.
- Ruled out: a fixed gas amount: ECDSA.recover uses Solidity's ecrecover (line 520), which sets no gas amount.
- Ruled out: an ERC-1271 path: the isValidSignature(bytes32,bytes) selector is absent from the code.
- Ruled out: unfixed: the buyer both sends the call and is the signer, so a vouch by the buyer's own account covers it under the amended text.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.
