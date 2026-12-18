---
id: bitoxairdrop-e2612b9b-rotate-signer-before-migrating
format: 2
title: BITOX airdrop owner must hand over its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner moves its account to real code; the owner can hand its role to a new key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f'
  name: BITOXAirdrop
  code: verified
  code_url: https://etherscan.io/address/0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f#code
  copies: 1
  upgradeable: 'no'
  admin: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Transfer ownership to a new ECDSA key with transferOwnership before moving the owner's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f'
  file: BITOXAirdrop.sol
  line: 153
  has: if (users[msg.sender] || ecrecover(prefixedHash(amount), v, r, s) != owner) {
  says: airdrop reverts unless the signature recovers to the owner, with no other path
  for:
  - evidence-1
  - justification
  - what
- id: transferfrom
  source: '0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f'
  file: BITOXAirdrop.sol
  line: 157
  has: token.transferFrom(tokenHolder, msg.sender, amount);
  says: a valid claim pays the caller from the token holder
  for:
  - evidence-1
  - what
- id: token
  call: '0xbdda280ee7bccc68f3be60a369b6b1eaee02493c'
  fn: symbol()(string)
  is: BITOX
  says: the airdropped token is BITOX
  for:
  - what
- id: token-of
  call: '0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f'
  fn: token()(address)
  is: '0xbdda280ee7bccc68f3be60a369b6b1eaee02493c'
  says: the airdrop's token address
  for:
  - what
- id: locked
  call: '0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f'
  fn: locked()(bool)
  is: true
  says: the airdrop is locked at the block
  for:
  - what
- id: unlock
  source: '0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f'
  file: BITOXAirdrop.sol
  lines:
  - 119
  - 121
  has: function unlock() public onlyOwner whenLocked {
  says: the owner can unlock the airdrop
  for:
  - what
- id: transfer-owner
  source: '0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f'
  file: BITOXAirdrop.sol
  lines:
  - 69
  - 72
  has: owner = newOwner;
  says: the owner can install a new owner, which is the signing key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f'
  fn: owner()(address)
  is: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  says: the owner, who signs the claims
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0xc33ffac8030c7c50d8994015c88d502a3240dec7'
  min: 96204
  says: the owner has sent transactions, so it is a live key
  for:
  - what
- id: holder-balance
  call: '0xbdda280ee7bccc68f3be60a369b6b1eaee02493c'
  fn: balanceOf(address)(uint256)
  args:
  - '0x521aff68ac6f05f36ae75fc786eec3b310baf68b'
  is: '1000000000000000000'
  says: the token holder has 1 BITOX left
  for:
  - notes
- id: allowance
  call: '0xbdda280ee7bccc68f3be60a369b6b1eaee02493c'
  fn: allowance(address,address)(uint256)
  args:
  - '0x521aff68ac6f05f36ae75fc786eec3b310baf68b'
  - '0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f'
  is: '31522000000000000000000000'
  says: the holder approved this airdrop for 31,522,000 BITOX
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-e2612b9b, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: Bitox airdrop pays on the owner''s ECDSA signature; the live owner can transferOwnership;
    locked but the owner can unlock it. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "0900e7b9831e9f166046120f50aa91dd37ce8478be8c6c6d989e9f7b361169b6"
related: []
---

## What happens

This airdrop sends BITOX from a holder to a caller who shows an amount signed with ECDSA by the owner. It is locked at this block, and the owner can unlock it. If the owner's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working.

## Evidence

- [airdrop](https://etherscan.io/address/0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f#code) reverts unless the signature recovers to the owner, then pays the caller from the token holder.
- [transferOwnership](https://etherscan.io/address/0xe2612b9bc5cc0abf3fd35400cc2e49b3d426c56f#code) lets the owner replace itself, and with it the signing key.

## Reviewer notes

### Mechanism

airdrop (lines 152-159) is guarded by whenNotLocked, refuses a caller already in users, and reverts unless ecrecover of the prefixed hash of ("Signed for Airdrop", this contract, token, caller, amount) equals owner. It then marks the caller and calls token.transferFrom(tokenHolder, caller, amount). The signing key is the owner itself; transferOwnership (lines 69-73, onlyOwner) replaces it, which also hands over lock, unlock, withdraw and withdrawTokens. At the block the contract is locked (locked() true); unlock (lines 119-122) is onlyOwner, and the owner is an account without code that has sent 96,204 transactions. The token holder has 1 BITOX left and has approved this contract for 31,522,000 BITOX. If the owner's account takes real code, ecrecover returns nothing for it, the comparison fails and every airdrop claim reverts; the owner can still call its own functions directly.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch for the owner: airdrop compares the ecrecover result with owner and has no other path (line 153).
- Ruled out: the path closed for good: the contract is locked, but unlock is onlyOwner and the owner is a live account without code (nonce 96,204), so it can reopen it.
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, with no gas amount written in the source (line 153).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
