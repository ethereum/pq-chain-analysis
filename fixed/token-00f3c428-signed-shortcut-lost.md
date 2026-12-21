---
id: token-00f3c428-signed-shortcut-lost
format: 2
title: Wrapped ICP holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; that holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  name: Token
  code: verified
  code_url: https://etherscan.io/address/0x00f3c42833c3170159af4e92dbb451fb3f708917#code
  copies: 1
  upgradeable: 'no'
  admin: '0x70ae25592209b57f62b3a3e832ab356228a2192c'
value:
  usd: 1070
  basis: held
activity: {}
impact: liveness
action: Tell ICP token holders whose accounts will take real code to call approve directly instead of signing a
  permit.
evidence_level: source
checks:
- id: symbol
  call: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  fn: symbol()(string)
  is: ICP
  says: the token's symbol is ICP
  for:
  - what
- id: decimals
  call: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  fn: decimals()(uint8)
  is: 8
  says: the token has 8 decimals
  for:
  - what
- id: supply
  call: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  fn: totalSupply()(uint256)
  is: '75650900590674'
  says: 756,509.01 ICP are in supply
  for:
  - what
- id: wrap
  source: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  file: src/Token.sol
  lines:
  - 9
  - 10
  has: lock-mint/burn-unlock approach.
  says: 'the token wraps ICP tokens: locked on ICP, minted here'
  for:
  - what
- id: hold-1
  call: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf047b952225bf90cf65b1c0915a8b42c3556bacd'
  is: '40640247490'
  says: 0xf047b952 holds 406.40 ICP
  for:
  - notes
- id: code-1
  code: '0xf047b952225bf90cf65b1c0915a8b42c3556bacd'
  is: empty
  says: 'that holder has no code: a key holder'
  for:
  - notes
- id: hold-2
  call: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  fn: balanceOf(address)(uint256)
  args:
  - '0x29a7b87a6429adbcc765a8dc951ffd445bb00a28'
  is: '39656518890'
  says: 0x29a7b87a holds 396.57 ICP
  for:
  - notes
- id: code-2
  code: '0x29a7b87a6429adbcc765a8dc951ffd445bb00a28'
  is: empty
  says: 'that holder has no code: a key holder'
  for:
  - notes
- id: permit
  source: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 61
  - 66
  has: if (signer != owner) {
  says: permit recovers the signer, reverts unless it equals owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the precompile with no fixed gas amount
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 130
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: burn
  source: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  file: src/Token.sol
  lines:
  - 45
  - 48
  has: _burn(msg.sender, amount);
  says: burning to unlock on ICP spends the caller's own balance with no signature
  for:
  - evidence-2
- id: sel-permit
  selector: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - what
- id: no-1271
  bytecode: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x00f3c42833c3170159af4e92dbb451fb3f708917'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00f3c428, the row's refuter
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-2, the reader who settled the row (also its author)
  date: 2026-12-04
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Row added in this review (wrapped ICP, the GLDT family''s copy in use): OZ permit ECDSA only (no
    ERC-1271) beside approve and burns; 756,509 ICP outstanding, 271 transfers in 2,000 blocks; not upgradeable.
    INFORMATIONAL PQ-19, liveness. Refuter agreed; the reader unset whose because the $1,070 is USDT stuck at the
    token address, and resubmitted ACCEPTED.'
related: []
---

## What happens

This wrapped ICP token lets holders grant an allowance by an ECDSA-signed permit or by calling approve (756,509 ICP in supply). A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x00f3c42833c3170159af4e92dbb451fb3f708917#code) recovers the signer with ECDSA and reverts unless it equals the owner named in the call.
- [approve](https://etherscan.io/address/0x00f3c42833c3170159af4e92dbb451fb3f708917#code) sets the caller's own allowance with no signature; burning to go back to ICP is a direct call too.

## Reviewer notes

### Mechanism

Token (src/Token.sol) inherits OpenZeppelin ERC20Permit. permit (ERC20Permit.sol lines 44-67) checks the deadline, builds the EIP-712 Permit hash with the owner's nonce, recovers the signer with ECDSA.recover (plain ecrecover, ECDSA.sol line 148, no fixed gas amount) and reverts unless it equals owner (lines 61-64), then sets the allowance (line 66). approve (ERC20.sol lines 127-131) sets the caller's own allowance with no signature. The burn functions that send tokens back to ICP (burn1 to burn4, Token.sol lines 45-97) burn the caller's own balance with no signature. Under EIP-8151 the recovery returns nothing for an account with real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. Neither isValidSignature selector is in the code. Holders shown at the block: 0xf047b952 (406.40 ICP) and 0x29a7b87a (396.57 ICP), both without code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a break with nobody migrating: ECDSA.recover calls ecrecover with no fixed gas amount.
- Ruled out: another signed path: permit is the only function that recovers a signature; mint and batchMint check the caller against the owner 0x70ae2559, with no signature.
- Ruled out: a locked balance: a holder with real code keeps transfer, approve and the burn functions that go back to ICP.
- Ruled out: the held value as the exposure: the $1,070 the tool counts is held by the token address itself; holders' money is the ICP token supply.
- Ruled out: the old LOW rating: a holder must move its own account to real code first, so this is a migration notice.
- Ruled out: the copy GLDT Token 0xb5a497b709703ec987b6879f064b02017998de1d was removed in this review as unused; this card is this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-04: reviewed again and rewritten from checks that were re-run.
