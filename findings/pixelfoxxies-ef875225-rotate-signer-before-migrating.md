---
id: pixelfoxxies-ef875225-rotate-signer-before-migrating
format: 2
title: Pixel Foxxies whitelist mint stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The sale is closed and nothing breaks unless the signer moves to real code; the owner can set a new
  signer.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xef875225472a30982323f68e3263cfa3ff4c39ae'
  name: PixelFoxxies
  code: verified
  code_url: https://etherscan.io/address/0xef875225472a30982323f68e3263cfa3ff4c39ae#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1e83fc26d0b213e8baf749a7f02ac7bb2ee9fd82'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Set a new whitelist signer with setUpWhiteList before reopening the sale if the current signer's account
  takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xef875225472a30982323f68e3263cfa3ff4c39ae'
  file: contracts/PixelFoxxies.sol
  lines:
  - 111
  - 113
  has: recoveredAddress == _whiteListConfig.whitelistSigner
  says: the signature is recovered with ECDSA and must equal the stored whitelist signer
  for:
  - evidence-1
  - justification
  - what
- id: free
  source: '0xef875225472a30982323f68e3263cfa3ff4c39ae'
  file: contracts/PixelFoxxies.sol
  line: 105
  has: 'require(0 == msg.value, "PixelFoxxies: incorrect Ether value");'
  says: the whitelist mint takes no ETH
  for:
  - what
- id: ended
  source: '0xef875225472a30982323f68e3263cfa3ff4c39ae'
  file: contracts/PixelFoxxies.sol
  line: 102
  has: 'require(block.timestamp < _whiteListConfig.endTime, "PixelFoxxies: whiteList sale ended");'
  says: minting stops after the configured end time
  for:
  - what
- id: setter
  source: '0xef875225472a30982323f68e3263cfa3ff4c39ae'
  file: contracts/PixelFoxxies.sol
  lines:
  - 59
  - 71
  has: 'whiteListConfig = WhiteListConfig({whitelistSigner: whitelistSigner, startTime: _startTime, endTime: _endTime});'
  says: the owner-only setUpWhiteList replaces the signer and the sale window
  for:
  - action
  - evidence-2
  - justification
  - what
- id: config
  call: '0xef875225472a30982323f68e3263cfa3ff4c39ae'
  fn: whiteListConfig()(address,uint32,uint32)
  is:
  - '0x37e56b311455957fff5b81cdbf899c7077e2e726'
  - 1634414400
  - 1637442000
  says: the stored signer and a sale window that ended at 1,637,442,000 (2021-11-20)
  for:
  - justification
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time is past the end of the sale window
  for:
  - justification
  - what
- id: owner
  call: '0xef875225472a30982323f68e3263cfa3ff4c39ae'
  fn: owner()(address)
  is: '0x1e83fc26d0b213e8baf749a7f02ac7bb2ee9fd82'
  says: the owner who can call setUpWhiteList
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x1e83fc26d0b213e8baf749a7f02ac7bb2ee9fd82'
  is: empty
  says: the owner is an account without code
  for:
  - what
- id: owner-nonce
  nonce: '0x1e83fc26d0b213e8baf749a7f02ac7bb2ee9fd82'
  is: 36
  says: the owner has sent transactions and is presumed live
  for:
  - what
- id: signer-eoa
  code: '0x37e56b311455957fff5b81cdbf899c7077e2e726'
  is: empty
  says: the stored signer has no code today, so its signatures still count
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-ef875225, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PixelFoxxies: whitelist mints need an ECDSA signature from one stored signer, no ERC-1271; the
    live owner can setUpWhiteList. Sale window closed 2021-11-20 but reopenable (1,352 of 4,500 minted). Key-rotation
    notice: INFORMATIONAL (PQ-17), from LOW. Refuter agreed; holds nothing.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "0e4ffc10a8eec22e9c4ec5c46e2a7fa2cff1a86ed5de661a725dceecffb26c7b"
related: []
---

## What happens

Pixel Foxxies mints free NFTs to buyers with a whitelist signature from one stored ECDSA key. The sale ended in November 2021 and is dormant; the owner can reopen it and replace the signer. If the signer's account takes real code, its signatures stop counting; an EIP-7702 delegation still works.

## Evidence

- [mintWhiteListTokens](https://etherscan.io/address/0xef875225472a30982323f68e3263cfa3ff4c39ae#code) recovers the signature with ECDSA and requires it to match the stored whitelist signer.
- [setUpWhiteList](https://etherscan.io/address/0xef875225472a30982323f68e3263cfa3ff4c39ae#code) lets the owner replace the signer and the sale window at any time.

## Reviewer notes

### Mechanism

mintWhiteListTokens (lines 88-127) loads whiteListConfig, requires a set signer and block.timestamp inside [startTime, endTime), requires msg.value == 0, builds an EIP-712 digest of (buyer, maxCount), recovers it with OpenZeppelin ECDSA.recover (line 111) and requires the result to equal whiteListConfig.whitelistSigner (line 113), then mints up to maxCount per buyer. setUpWhiteList (lines 59-74, onlyOwner) replaces the signer and the window. At block 26,438,999 the signer is 0x37e56b311455957fff5b81cdbf899c7077e2e726 (no code, nonce 30), the window ended at 1,637,442,000 (2021-11-20) while the block time is 1,794,969,479, 1,351 of 4,500 tokens are minted, and the owner 0x1e83fc26d0b213e8baf749a7f02ac7bb2ee9fd82 is an account without code (nonce 36), so the sale could be reopened.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: line 111 uses ECDSA.recover only, with no isValidSignature call.
- Ruled out: a closed path: the sale window has ended, but the owner is a live account without code and setUpWhiteList can set a new window and signer.
- Ruled out: money at stake: the mint takes no ETH (line 105) and the address holds 0 ETH and none of its own tokens at the block; whose is left empty because nothing is held or released.
- Ruled out: a fixed gas amount: the recovery is OpenZeppelin ECDSA.recover, which forwards all gas; no replay or recovery fails under the change alone (the dossier lists none).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
