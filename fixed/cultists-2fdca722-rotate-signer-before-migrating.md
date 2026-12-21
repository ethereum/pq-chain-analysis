---
id: cultists-2fdca722-rotate-signer-before-migrating
format: 2
title: 'Cultists: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: The supply cap is reached (4000 of 4000), so mints revert. The owner can raise it; then real code breaks mints.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  name: Cultists
  code: verified
  code_url: https://etherscan.io/address/0x2fdca7224a77335d76a5d5882d6441473aed2e01#code
  copies: 1
  upgradeable: 'no'
  admin: '0xabada84068ccf1ff180b1506a5a6f3b1d8598dc5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 58
impact: liveness
action: Replace the signer with setCouponSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  file: contracts/Cultists.sol
  line: 63
  has: address signer = ecrecover(digest_, coupon_.v, coupon_.r, coupon_.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  file: contracts/Cultists.sol
  line: 64
  has: require(signer != address(0), 'Zero Address');
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  file: contracts/Cultists.sol
  line: 58
  has: function setCouponSigner
  says: setCouponSigner changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  fn: couponSigner()(address)
  is: '0xabada84068ccf1ff180b1506a5a6f3b1d8598dc5'
  says: The signer it keeps in storage is 0xabada84068ccf1ff180b1506a5a6f3b1d8598dc5 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xabada84068ccf1ff180b1506a5a6f3b1d8598dc5'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  file: contracts/Cultists.sol
  line: 53
  has: if (_totalMinted() + _amount > maxSupply) revert MaxSupplyReached();
  says: The mintCompliance modifier reverts once the ever-minted count would pass maxSupply, before any phase check
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-shut
  call: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  fn: totalSupply()(uint256)
  is: 4000
  says: The supply is 4000 at the block (no burn is exposed, so it equals the ever-minted count)
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-value
  call: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  fn: maxSupply()(uint256)
  is: 4000
  says: The cap is 4000 at the block, so every mint of one or more reverts
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: phase-open
  call: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  fn: phase()(uint8)
  is: 1
  says: The phase is 1 (Whitelist) at the block, so only the cap keeps the signed mint shut
  for:
  - what
  - notes
- id: cap-setter
  source: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  file: contracts/Cultists.sol
  lines:
  - 126
  - 128
  has: function setSupply(uint256 _newSupply) external onlyOwner {
  says: The owner can raise the cap and reopen the mints
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner
  call: '0x2fdca7224a77335d76a5d5882d6441473aed2e01'
  fn: owner()(address)
  is: '0xabada84068ccf1ff180b1506a5a6f3b1d8598dc5'
  says: The owner is the coupon signer's account at the block
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-live
  nonce: '0xabada84068ccf1ff180b1506a5a6f3b1d8598dc5'
  min: 1
  says: The owner's account has sent transactions, so it can raise the cap
  for:
  - what
  - action
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25b36-9d47, Zhipu (GLM)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintCompliance (line 53) reverts MaxSupplyReached: totalSupply() and maxSupply() are both 4000 at the block; setSupply (line 126) can raise the cap, setCouponSigner (line 58) replaces the signer."
  claims: "d19eebe2ca82ca01bfcc93a8b42ac966d2ef94dcf8c22990eb05e7c3924d2173"
related: []
---

## What happens

Cultists checks the stored signer's ECDSA signature for coupon mints, but the supply cap is reached: 4000 of 4000 minted, so every mint reverts. The owner can raise the cap; then a signer that takes real code breaks mints. EIP-7702 delegations still work. The signer can be replaced first.

## Evidence

- [_isVerifiedCoupon](https://etherscan.io/address/0x2fdca7224a77335d76a5d5882d6441473aed2e01#code) recovers the signature with ECDSA against the stored signer; whitelistMint (line 69) sits behind the mintCompliance cap check (line 53).
- [setCouponSigner and setSupply](https://etherscan.io/address/0x2fdca7224a77335d76a5d5882d6441473aed2e01#code) replace the signer and raise the cap; only the owner can call them.
- The supply is 4000 and the cap 4000 at the block, with the phase at 1 (Whitelist). The signer, who is also the owner, is [0xabad…8dc5](https://etherscan.io/address/0xabada84068ccf1ff180b1506a5a6f3b1d8598dc5), an account without code.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (contracts/Cultists.sol, line 62) recovers a signer on line 63 and tests it on line 64 against the signer it keeps in storage (couponSigner() returns 0xabada84068ccf1ff180b1506a5a6f3b1d8598dc5). Neither isValidSignature selector is in the code, so that account is never asked. setCouponSigner (contracts/Cultists.sol, line 58) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the mintCompliance modifier (line 53) reverts while the ever-minted count is at maxSupply, before the phase check; totalSupply() is 4000 and the cap 4000, and no burn is exposed, so the counts are equal. The owner, an account without code that has sent transactions, can raise the cap with setSupply (line 126); the path is not closed for good.
- Ruled out: It last recovered a signature on record on 2023-03-26, recovering 0x76ef…42f5; 58 transactions called the address in the 90 days before the block. 2 different addresses were recovered on record (a wrong signature recovers a random one).
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the reached supply cap and the owner's way to reopen it; migration notice and rating stand.
