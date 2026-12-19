---
id: metabountybabies-cb80807c-rotate-signer-before-migrating
format: 2
title: 'MetaBountyBabies: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: 'The sale is paused and sold out. If the owner reopens it, a signer with real code breaks mints until replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  name: MetaBountyBabies
  code: verified
  code_url: https://etherscan.io/address/0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 49
impact: liveness
action: Replace the signer with updateSignerAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  file: contracts/MBHBabies.sol
  line: 164
  has: address signerOwner = signatureWallet(
  says: mint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  file: contracts/MBHBabies.sol
  line: 170
  has: 'require(signerOwner == signerAddress, "MBB: Not authorized to mint");'
  says: the recovered address must be the signer it keeps in storage
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  file: contracts/MBHBabies.sol
  line: 343
  has: function updateSignerAddress
  says: updateSignerAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x26260112a8506c11f88ca59a1aae44c626c51f08'
  is: empty
  says: the address recovered in the latest signature check on record has no code
  for:
  - action
  - evidence-3
  - justification
  - what
- id: pause-condition
  source: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  file: contracts/MBHBabies.sol
  line: 82
  has: 'require(!PAUSE, "MBB: Sales not open");'
  says: 'mint runs only while the sale is not paused'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: cap-condition
  source: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  file: contracts/MBHBabies.sol
  line: 158
  has: 'require(total + _tokenAmount <= MAX_ELEMENTS, "MBB: Max limit");'
  says: 'mint also needs the minted count plus the amount within MAX_ELEMENTS'
  for:
  - what
  - evidence-1
  - notes
- id: mint-reverts
  call: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  fn: mint(uint256,uint256,bytes)
  args:
  - '1'
  - '1'
  - '0x'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'MBB: Sales not open'
  says: 'The sale is paused at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: total
  call: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  fn: totalToken()(uint256)
  is: 8888
  says: '8,888 tokens are minted'
  for:
  - what
  - evidence-3
  - notes
- id: max
  call: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  fn: MAX_ELEMENTS()(uint256)
  is: 8888
  says: 'The supply cap is 8,888, so no positive amount fits either'
  for:
  - what
  - evidence-3
  - notes
- id: pause-setter
  source: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  file: contracts/MBHBabies.sol
  lines:
  - 268
  - 269
  has: 'function setPause(bool _pause) public onlyAdmin { PAUSE = _pause;'
  says: 'An admin can lift the pause'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: cap-setter
  source: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  file: contracts/MBHBabies.sol
  lines:
  - 282
  - 283
  has: 'function setMaxElement(uint256 _max) public onlyOwner { MAX_ELEMENTS = _max;'
  says: 'An owner can raise the cap'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: owner-admin
  call: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  fn: hasAdminRole(address)(bool)
  args:
  - '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
  is: true
  says: 'The owner holds the admin role'
  for:
  - what
  - evidence-2
  - notes
- id: freemint-cap
  source: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  file: contracts/MBHBabies.sol
  line: 188
  has: 'require(total + _tokenAmount <= MAX_ELEMENTS, "MBB: Max limit");'
  says: 'freeMint, the other signed function, needs the same room under the cap'
  for:
  - what
  - notes
- id: owner
  call: '0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee'
  fn: owner()(address)
  is: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
  says: 'The owner can lift the pause, raise the cap and replace the signer'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: owner-code
  code: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
  is: empty
  says: 'The owner has no code'
  for:
  - evidence-3
  - notes
- id: owner-nonce
  nonce: '0x377cd1a239dd56a79307ffad7e05034efaa4af90'
  min: 1
  says: 'The owner''s transaction count at the block'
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
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mint (MBHBabies.sol:164-170) checks stored signer, no 1271; paused (Sales not open revert), 8888/8888; owner holds admin, can unpause, raise cap, replace signer"
  claims: "b5726f54005a0754d36c0dc5b33bb09021f030dc0faff7cc9b1f3516a2d7ef3b"
related: []
---

## What happens

MetaBountyBabies's signed mints are dormant: the sale is paused and all 8,888 tokens are minted. The owner can reopen it; then mints need the stored signer's ECDSA signature, and fail if that signer takes real code. EIP-7702 delegations still work. The owner can replace the signer first.

## Evidence

- [mint](https://etherscan.io/address/0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee#code) runs only while unpaused and under the cap, and checks an ECDSA signature against the stored signer.
- [setPause, setMaxElement and updateSignerAddress](https://etherscan.io/address/0xcb80807cab428c2deb00fc7dc31d5363dd6fc0ee#code) reopen the sale and replace the signer; the owner can call them.
- The sale is paused, 8,888 of 8,888 minted; the owner is [0x377c…af90](https://etherscan.io/address/0x377cd1a239dd56a79307ffad7e05034efaa4af90), an account without code.

## Reviewer notes

### Mechanism

mint (contracts/MBHBabies.sol, line 151) recovers a signer on line 164 and tests it on line 170 against the signer it keeps in storage. Neither isValidSignature selector is in the code, so that account is never asked. updateSignerAddress (contracts/MBHBabies.sol, line 343) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: the sale is paused (a one-token mint reverts with "MBB: Sales not open", line 82), and totalToken() and MAX_ELEMENTS are both 8,888, so mint (line 158) and freeMint (line 188) would also stop at the cap. The owner, an account without code that has sent transactions and holds the admin role, can lift the pause with setPause (line 268) and raise the cap with setMaxElement (line 282); the path is not closed for good. Other admins were not listed; only the owner's role was read.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the paused, sold-out sale and the owner's setPause and setMaxElement that reopen it; migration notice and rating stand.
