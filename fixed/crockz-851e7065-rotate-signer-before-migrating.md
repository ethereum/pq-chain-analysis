---
id: crockz-851e7065-rotate-signer-before-migrating
format: 2
title: Crockz presale mint refuses its whitelist signer once it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the whitelist signer moves to real code; the live owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  name: Crockz
  code: verified
  code_url: https://etherscan.io/address/0x851e706568adbaae61e37698e9f40dd047be4cba#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9afadeef236fbb9d074bc761001acd4392951fe9'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call setWhitelistSigner with a new key before the whitelist signer's account moves to real code.
evidence_level: source
checks:
- id: recover
  source: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  file: Crockz.sol
  line: 3564
  has: return ECDSA.recover(getDigest(sender), signature);
  says: the presale signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: match
  source: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  file: Crockz.sol
  line: 3576
  has: require(recoverSigner(sender, signature) == whitelistSigner
  says: the recovered address must equal the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: presale
  source: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  file: Crockz.sol
  line: 3745
  has: isUserWhileList(msg.sender, signature )
  says: preSalesMint requires the whitelist signature
  for:
  - what
- id: rotate
  source: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  file: Crockz.sol
  line: 3559
  has: function setWhitelistSigner(address _address) external onlyOwner {
  says: the owner can replace the whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  fn: owner()(address)
  is: '0x9afadeef236fbb9d074bc761001acd4392951fe9'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0x9afadeef236fbb9d074bc761001acd4392951fe9'
  is: empty
  says: the owner has no code
  for:
  - justification
- id: owner-live
  nonce: '0x9afadeef236fbb9d074bc761001acd4392951fe9'
  min: 31
  says: the owner has sent transactions
  for:
  - what
- id: signer
  call: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  fn: whitelistSigner()(address)
  is: '0x3d1a8098e21ddcd3634be29024c3968d0d26486c'
  says: the stored whitelist signer
  for:
  - what
- id: signer-eoa
  code: '0x3d1a8098e21ddcd3634be29024c3968d0d26486c'
  is: empty
  says: the whitelist signer has no code yet
  for:
  - notes
- id: paused
  call: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  fn: paused()(bool)
  is: true
  says: the contract is paused at the block
  for:
  - what
- id: presale-off
  call: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  fn: isPreSalesActivated()(bool)
  is: false
  says: the presale window is closed at the block
  for:
  - what
- id: settime
  source: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  file: Crockz.sol
  line: 3622
  has: function setPreSalesTime(uint256 _startTime, uint256 _endTime)
  says: the owner can set a new presale window
  for:
  - what
- id: setpaused
  source: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  file: Crockz.sol
  line: 3845
  has: function setPaused(bool _state) external  onlyOwner {
  says: the owner can unpause
  for:
  - what
- id: public
  source: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  file: Crockz.sol
  line: 3775
  has: function publicSalesMint(uint256 _mintQty)
  says: the public mint takes no signature argument
  for:
  - notes
- id: settime-owner
  source: '0x851e706568adbaae61e37698e9f40dd047be4cba'
  file: Crockz.sol
  line: 3624
  has: onlyOwner
  says: setPreSalesTime is owner-only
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
- who: r-851e7065, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Crockz: the presale mint accepts only an ECDSA signature from the stored whitelist signer (no
    code, nonce 0), no ERC-1271; publicSalesMint needs no signature. Nothing breaks unless the signer key holder
    moves to code: migration notice, LOW to INFORMATIONAL, PQ-17. The contract is paused with the presale closed;
    the owner (live, 31 transactions) can reopen it and can replace the signer with setWhitelistSigner first. Refuter
    agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "a4eb7bbab88e3e70969f286de7e874d71624c0c2c591e03ac5119d45906e55f3"
related: []
---

## What happens

Crockz lets whitelisted buyers mint in its presale with an ECDSA signature from a stored whitelist signer. If that signer's account takes real code, presale mints fail until the owner sets a new signer; an EIP-7702 delegation works. It is paused and the presale closed; the owner can reopen both.

## Evidence

- [isUserWhileList](https://etherscan.io/address/0x851e706568adbaae61e37698e9f40dd047be4cba#code) requires the recovered signer to equal the stored whitelistSigner.
- [setWhitelistSigner](https://etherscan.io/address/0x851e706568adbaae61e37698e9f40dd047be4cba#code) lets the owner replace the whitelist signer.

## Reviewer notes

### Mechanism

preSalesMint (line 3738) runs the modifier isUserWhileList(msg.sender, signature) (line 3745), which requires recoverSigner(sender, signature) == whitelistSigner (line 3576). recoverSigner calls ECDSA.recover over an EIP-712 digest of the sender (line 3564), which reaches ecrecover (line 914). There is no ERC-1271 path. whitelistSigner is a storage variable set by setWhitelistSigner, onlyOwner (line 3559). At block 26,438,999 the signer is 0x3d1a8098e21ddcd3634be29024c3968d0d26486c, an account with no code and nonce 0; the owner 0x9afadeef236fbb9d074bc761001acd4392951fe9 has no code and nonce 31. The contract is paused, the presale window is closed (isPreSalesActivated false), nothing was sold in either sale and one token was gifted; the owner can reopen the window with setPreSalesTime and unpause with setPaused.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: path closed for good: the presale is closed and the contract paused at the block, but the owner is a live account without code (nonce 31) and setPreSalesTime and setPaused are onlyOwner, so the path can reopen.
- Ruled out: an ERC-1271 path for a signer with code: recoverSigner uses ECDSA.recover only (line 3564).
- Ruled out: key unset: whitelistSigner is a non-zero account without code at the block.
- Ruled out: a direct path: publicSalesMint (line 3775) mints without a signature at a public price, so the mint itself stays open; only the whitelist presale needs the signer.
- Ruled out: breaks by itself: ECDSA.recover uses Solidity's ecrecover, which forwards all gas; no fixed gas amount.
- Ruled out: value: the contract holds 0 ETH at the block, so whose money is left unstated.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
