---
id: moonheadszoomers-1542b054-rotate-signer-before-migrating
format: 2
title: NFT whitelist signer must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The whitelist sale accepts one stored signer key; the owner can replace it before that key's account
  takes real code.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1542b05412dfecd80e734929f9087f8766934275'
  name: MoonHeadsZooMers
  code: verified
  code_url: https://etherscan.io/address/0x1542b05412dfecd80e734929f9087f8766934275#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdbc7b76554556d2db77d289b18e0b6422e12f4da'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Replace the whitelist signer with setWhiteListSigner before moving that signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x1542b05412dfecd80e734929f9087f8766934275'
  file: MoonHeadsZooMers.sol
  line: 2435
  has: address result = ECDSA.recover(digest, signature);
  says: the ticket signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x1542b05412dfecd80e734929f9087f8766934275'
  file: MoonHeadsZooMers.sol
  line: 2436
  has: require(result == whiteListeSigner, "bad signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: wl-path
  source: '0x1542b05412dfecd80e734929f9087f8766934275'
  file: MoonHeadsZooMers.sol
  lines:
  - 2418
  - 2419
  has: verifyWhitelistSignature(signature, msg.sender, price, maxPerWallet);
  says: a whitelist mint runs that signature check
  for:
  - what
- id: setter
  source: '0x1542b05412dfecd80e734929f9087f8766934275'
  file: MoonHeadsZooMers.sol
  lines:
  - 2539
  - 2541
  has: function setWhiteListSigner(address signer) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
- id: onlyowner
  source: '0x1542b05412dfecd80e734929f9087f8766934275'
  file: MoonHeadsZooMers.sol
  line: 1896
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: onlyOwner admits only the stored owner
  for:
  - action
  - justification
- id: owner
  call: '0x1542b05412dfecd80e734929f9087f8766934275'
  fn: owner()(address)
  is: '0xdbc7b76554556d2db77d289b18e0b6422e12f4da'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-live
  nonce: '0xdbc7b76554556d2db77d289b18e0b6422e12f4da'
  min: 1
  says: the owner account has sent transactions and has no code, so it can call the setter
  for:
  - action
  - justification
- id: wl-active
  call: '0x1542b05412dfecd80e734929f9087f8766934275'
  fn: whitelistSaleIsActive()(bool)
  is: true
  says: the whitelist sale is open at the block
  for:
  - what
- id: signer-slot
  storage: '0x1542b05412dfecd80e734929f9087f8766934275'
  slot: 9
  is: '0x000000000000000000000001e6eaf5d5ea47006236782f519f9bc209d5557c4e'
  says: the stored signer (low 20 bytes) is 0xe6eaf5d5ea47006236782f519f9bc209d5557c4e, packed with the whitelist
    flag set
  for:
  - what
- id: signer-eoa
  code: '0xe6eaf5d5ea47006236782f519f9bc209d5557c4e'
  is: empty
  says: the stored signer's account has no code at the block
  for:
  - what
- id: withdraw
  source: '0x1542b05412dfecd80e734929f9087f8766934275'
  file: MoonHeadsZooMers.sol
  lines:
  - 2562
  - 2563
  has: function withdraw() external onlyOwner {
  says: the sale revenue goes out through the owner's withdraw
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1542b054, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NFT whitelist signer must be rotated before its account takes real code. MoonHeadsZooMers sells NFTs
    to whitelisted buyers who show a signature from one stored signer key; that whitelist sale is open. If that
    key''s account takes real code, it stops counting and whitelist mints fail; an EIP-7702 delegation keeps working.
    Replace the whitelist signer with setWhiteListSigner before moving that signer''s account to real code. INFORMATIONAL
    PQ-17 (confirmed), kept from the old entry. Refuter agree. Reader (overnight rule): whose set to null (no check
    shows whose money it is).'
related: []
---

## What happens

MoonHeadsZooMers sells NFTs to whitelisted buyers who show a signature from one stored signer key; that whitelist sale is open. If that key's account takes real code, it stops counting and whitelist mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [verifyWhitelistSignature](https://etherscan.io/address/0x1542b05412dfecd80e734929f9087f8766934275#code) recovers the signature with ECDSA and requires the result to equal the stored signer.
- [setWhiteListSigner](https://etherscan.io/address/0x1542b05412dfecd80e734929f9087f8766934275#code) lets the owner replace that signer.

## Reviewer notes

### Mechanism

buyTokenWithWhiteList (lines 2412-2419) requires whitelistSaleIsActive and calls verifyWhitelistSignature, which recovers the signer of an EIP-712 ticket with ECDSA.recover (line 2435) and requires it to equal the stored whiteListeSigner (line 2436). setWhiteListSigner, onlyOwner, replaces that value (line 2539). At the block the stored signer is 0xe6eaf5d5...7c4e (slot 9, packed with the whitelist flag), an account with no code that never sent a transaction; the owner is an account with no code that has sent 409 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the check recovers with ECDSA and compares addresses, with no other branch (lines 2433-2436).
- Ruled out: a direct path without a signature: buyTokens (lines 2395-2396) needs no signature but requires saleIsActive, which is false at the block; the owner can open it with setSaleState (line 2531), so buyers are not stuck.
- Ruled out: a break under the change with nobody migrating: the code gives the recovery no fixed gas amount; the dossier shows no gas-limit issue and no replay.
- Ruled out: the contract holds no ETH or tokens at the block; its owner takes sale revenue through withdraw.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
