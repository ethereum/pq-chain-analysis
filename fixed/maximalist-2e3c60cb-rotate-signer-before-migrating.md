---
id: maximalist-2e3c60cb-rotate-signer-before-migrating
format: 2
title: Maximalist whitelist signers need replacing before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: 'Dormant: no signer is set; a signer that later moves to real code stops counting until the owner
  replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  name: Maximalist
  code: verified
  code_url: https://etherscan.io/address/0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x737e2a0bb15f6642e4e97b9661511b2dffdde8b6'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace a signer key with setTierOneSignerAddress or setTierTwoSignerAddress before that signer's account
  moves to real code.
evidence_level: source
checks:
- id: verify
  source: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  file: contracts/Maximalist.sol
  lines:
  - 86
  - 90
  has: if (_tierTwoSignerPublicKey == signer) {
  says: verify recovers the signer with ECDSA and compares it with the two stored signer keys
  for:
  - evidence-1
  - justification
  - what
- id: mint-guard
  source: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  file: contracts/Maximalist.sol
  lines:
  - 37
  - 44
  has: require(tier != 0, "You are not whitelisted or have provided an invalid signature");
  says: whitelistMint mints only when verify returns a signer tier
  for:
  - what
- id: setters
  source: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  file: contracts/Maximalist.sol
  lines:
  - 65
  - 71
  has: function setTierTwoSignerAddress(address _signer) external onlyOwner {
  says: the owner can replace either signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: toggle
  source: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  file: contracts/Maximalist.sol
  lines:
  - 61
  - 63
  has: _whitelistSaleLive = !_whitelistSaleLive;
  says: the owner can turn the whitelist sale on
  for:
  - what
- id: slot-t1
  storage: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  slot: '0xb'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the tier-one signer key is unset
  for:
  - justification
  - what
- id: slot-t2
  storage: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  slot: '0xc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the tier-two signer key is unset
  for:
  - justification
  - what
- id: slot-flags
  storage: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  slot: '0x9'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: both sale flags are off
  for:
  - what
- id: slot-supply
  storage: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  slot: '0xd'
  is: '0x00000000000000000000000000000000000000000000000000000000000026f1'
  says: _whitelistSupply is 9969, which confirms the storage layout read for slots 9, 11 and 12
  for:
  - what
- id: wl-reverts
  call: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  fn: whitelistMint(uint256,bytes)()
  args:
  - 1
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: Whitelist sale is not live
  says: the whitelist mint is off at the block
  for:
  - what
- id: owner-live
  call: '0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4'
  fn: owner()(address)
  is: '0x737e2a0bb15f6642e4e97b9661511b2dffdde8b6'
  says: the owner who can set signers and reopen the sale
  for:
  - action
  - evidence-2
  - what
- id: owner-eoa
  nonce: '0x737e2a0bb15f6642e4e97b9661511b2dffdde8b6'
  min: 25
  says: the owner has sent transactions, a live key
  for:
  - action
  - what
- id: owner-code
  code: '0x737e2a0bb15f6642e4e97b9661511b2dffdde8b6'
  is: empty
  says: the owner is an account without code
  for:
  - action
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
- who: r-2e3c60cb, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-143, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate: Maximalist whitelist mint checks two owner-set signer keys (unset,
    sale off); live owner can set them. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-143"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "98bfc274e2a5c7f06e7e4fa7bed9f2d32667a04ebe61c8a69cf08c8d0c273df0"
related: []
---

## What happens

This NFT's whitelist mint needs an ECDSA signature from one of two signer keys the owner stores. Both keys are unset and the sale is off, so the mint is dormant; the owner can set keys and reopen it. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4#code) recovers the signer with ECDSA and compares it with the two stored signer keys.
- [setTierOneSignerAddress and setTierTwoSignerAddress](https://etherscan.io/address/0x2e3c60cb0fa32d0dfb04c776f1cf25ccb55c53a4#code) let the owner replace either key.

## Reviewer notes

### Mechanism

whitelistMint (Maximalist.sol lines 37-45) runs canMint (tx.origin == msg.sender, supply below _whitelistSupply), requires _whitelistSaleLive, quantity <= 2, then verify (lines 85-93) recovers the signer of keccak256(msg.sender, quantity) under the eth_sign prefix with OpenZeppelin ECDSA 4.7 and returns tier 2 or 1 when it equals _tierTwoSignerPublicKey or _tierOneSignerPublicKey; tier 0 reverts. The owner sets both keys (lines 65-71) and toggles the sale (lines 61-63). At block 26,438,999: slot 9 (both sale flags) is 0, slots 11 and 12 (the two signer keys) are 0, slot 13 holds 9969 (_whitelistSupply, which confirms the layout), totalSupply is 20, and a whitelistMint call reverts with 'Whitelist sale is not live'. ECDSA.recover reverts when ecrecover returns zero (lines 171-173), so an unset key never matches. The owner 0x737e…e8b6 has no code and nonce 25, so it is a live key that can set signers and reopen the sale.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: verify has none (lines 85-93).
- Ruled out: path closed for good: the owner is a live EOA (nonce 25, no code) and can call setTierOneSignerAddress, setTierTwoSignerAddress and toggleWhitelistSale.
- Ruled out: a rated issue with nobody migrating: the recovery goes through Solidity's ecrecover with all gas forwarded, no fixed gas amount; no replays are listed for this address.
- Ruled out: a direct path for minters: publicMint needs no signature but is off at the block ('Public sale is not live'); the owner's gift mints without a signature to any address.
- Ruled out: funds at stake: the contract holds 0 ETH and neither mint takes payment (neither function is payable).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
