---
id: crockz-01123295-rotate-signer-before-migrating
format: 2
title: Crockz whitelist signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the presale is closed and the owner can replace
  the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  name: Crockz
  code: verified
  code_url: https://etherscan.io/address/0x0112329508c09e5112b0ddf881b87804632f44a9#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9afadeef236fbb9d074bc761001acd4392951fe9'
value:
  usd: 9
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the whitelist signer with setWhitelistSigner before that key's account moves to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  file: Crockz.sol
  line: 1024
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses ecrecover
  for:
  - evidence-1
  - what
- id: recover
  source: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  file: Crockz.sol
  line: 3686
  has: require(recoverSigner(sender, signature) == whitelistSigner
  says: the recovered ticket signer must equal the stored whitelistSigner
  for:
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  file: Crockz.sol
  lines:
  - 3849
  - 3856
  has: isUserWhileList(msg.sender, signature )
  says: preSalesMint is gated by the whitelist signature check
  for:
  - evidence-1
  - what
- id: setter
  source: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  file: Crockz.sol
  lines:
  - 3669
  - 3670
  has: function setWhitelistSigner(address _address) external onlyOwner {
  says: the owner can replace the whitelist signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: reopen
  source: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  file: Crockz.sol
  lines:
  - 3732
  - 3740
  has: preSalesStartTime = _startTime;
  says: setPreSalesTime, owner only, sets a new presale window
  for:
  - evidence-2
  - what
- id: owner
  call: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  fn: owner()(address)
  is: '0x9afadeef236fbb9d074bc761001acd4392951fe9'
  says: the owner that can replace the signer and reopen the presale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0x9afadeef236fbb9d074bc761001acd4392951fe9'
  is: 31
  says: the owner is an account that has sent transactions
  for:
  - action
- id: owner-code
  code: '0x9afadeef236fbb9d074bc761001acd4392951fe9'
  is: empty
  says: the owner has no code
  for:
  - notes
- id: signer
  call: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  fn: whitelistSigner()(address)
  is: '0x3d1a8098e21ddcd3634be29024c3968d0d26486c'
  says: the stored whitelist signer
  for:
  - notes
- id: signer-code
  code: '0x3d1a8098e21ddcd3634be29024c3968d0d26486c'
  is: empty
  says: the signer's account has no code today
  for:
  - notes
- id: closed
  call: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  fn: isPreSalesActivated()(bool)
  is: false
  says: the presale is not active at the block
  for:
  - justification
  - what
- id: endtime
  call: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  fn: preSalesEndTime()(uint256)
  is: 1671379199
  says: the presale window ended at 2022-12-18 15:59:59 UTC
  for:
  - what
- id: public
  call: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  fn: isPublicSalesActivated()(bool)
  is: true
  says: the public mint, which needs no signature, is open
  for:
  - notes
- id: withdraw
  source: '0x0112329508c09e5112b0ddf881b87804632f44a9'
  file: Crockz.sol
  lines:
  - 3992
  - 3993
  has: '(bool success, ) = payable(msg.sender).call{value: address(this).balance}("");'
  says: the ETH the contract holds is sale proceeds the owner withdraws
  for:
  - whose
- id: balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0112329508c09e5112b0ddf881b87804632f44a9'
  is: 5000000000000000
  says: the contract holds 0.005 ETH
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-01123295, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-48, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Crockz NFT: presale mints need a ticket signed by whitelistSigner (ECDSA only); the live owner
    can replace it with setWhitelistSigner and reopen the presale with setPreSalesTime. INFORMATIONAL PQ-17 notice,
    not LOW. Refuter agreed.'
- who: "reader-48"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isUserWhileList (Crockz.sol:3686) compares ECDSA.recover with stored whitelistSigner; owner-only setWhitelistSigner and setPreSalesTime; live EOA owner; presale ended 2022-12-18"
  claims: "dd3271db36045fc100eaf4021e57eab7b3e4b599c118107ad467e3626b473eff"
related: []
---

## What happens

Crockz's presale mints NFTs only for wallets holding a whitelist ticket that one stored key signed with ECDSA. The presale closed in December 2022; the owner can reopen it and replace the key. If the key's account takes real code, tickets fail until the key is replaced.

## Evidence

- [preSalesMint](https://etherscan.io/address/0x0112329508c09e5112b0ddf881b87804632f44a9#code) requires the ticket's recovered signer to equal whitelistSigner.
- [setWhitelistSigner](https://etherscan.io/address/0x0112329508c09e5112b0ddf881b87804632f44a9#code) lets the owner replace the key; setPreSalesTime lets the owner reopen the presale.

## Reviewer notes

### Mechanism

preSalesMint (lines 3849-3884) runs the isUserWhileList modifier (line 3686): ECDSA.recover over an EIP-712 digest of msg.sender must equal the stored whitelistSigner, otherwise it reverts. ECDSA.recover calls ecrecover (line 1024) and has no ERC-1271 path. whitelistSigner is set by setWhitelistSigner (lines 3669-3670, onlyOwner). At the block the signer is 0x3d1a8098e21ddcd3634be29024c3968d0d26486c, an account with no code and nonce 0. The presale window ended at 1671379199 (2022-12-18), so isPreSalesActivated() is false; setPreSalesTime (lines 3732-3742, onlyOwner) can reopen it. The owner 0x9afadeef236fbb9d074bc761001acd4392951fe9 has no code and nonce 31, so it is a live key. Public minting (publicSalesMint) is open without a signature at the public price, so the signed path only gives the presale's discount and quota.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: ECDSA.recover only calls ecrecover (line 1024), and isUserWhileList compares its result with whitelistSigner (line 3686).
- Ruled out: path closed for good: the presale window ended in December 2022, but setPreSalesTime is onlyOwner and the owner is a live account without code, so the presale can reopen.
- Ruled out: a direct path: publicSalesMint is open at the block and not paused, but it charges the public price and has its own caps; it does not replace the signed presale.
- Ruled out: breaks by itself: no gas amount is fixed for the recovery, and the dossier lists no replay that fails under EIP-8151 alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
