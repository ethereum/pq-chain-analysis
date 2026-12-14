---
id: pendlesusdssy-2868354c-signed-shortcut-lost
format: 2
title: SY-sUSDS holders whose accounts take real code lose signed permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the holder's own signed shortcut is lost; the holder can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  name: PendleSUSDSSY
  code: verified
  code_url: https://etherscan.io/address/0x2868354cff2c538c189afb90e3ace6f08e95ff49#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders to approve spenders with a direct approve call once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the owner whose tokens are approved
  for:
  - evidence-1
  - justification
  - what
- id: permit-lines
  source: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 34
  - 53
  has: ) public virtual override {
  says: permit carries no pause modifier
  for:
  - what
- id: approve
  source: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  file: lib/pendle-sy/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit-mint
  source: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  file: lib/pendle-sy/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 53
  - 58
  has: _mint(receiver, amountSharesOut);
  says: deposit pulls the caller's tokens and mints shares to the receiver
  for:
  - what
  - whose
- id: redeem-burn
  source: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  file: lib/pendle-sy/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 75
  - 81
  has: _burn(msg.sender, amountSharesToRedeem);
  says: redeem burns the holder's shares and pays out the underlying
  for:
  - whose
- id: paused
  call: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
  for:
  - what
- id: cap
  call: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  fn: supplyCap()(uint256)
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the supply cap is the maximum value
  for:
  - what
- id: supply
  call: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  fn: totalSupply()(uint256)
  is: '0'
  says: the total supply of shares is 0
  for:
  - what
- id: susds
  call: '0xa3931d71877c0e7a3148cb7eb4463524fec27fbd'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  is: '0'
  says: the contract holds 0 sUSDS
  for:
  - notes
- id: owner
  call: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  fn: owner()(address)
  is: '0x2aD631F72fB16d91c4953A7f4260A97C2fE2f31e'
  says: the owner at the block
  for:
  - notes
- id: owner-tx
  tx: '0xb3bb8b4780dadfe9ca3c54f8f31a2c4b1d6a9c6e61796e46368a04452caa6996'
  to: '0x2868354cff2c538c189afb90e3ace6f08e95ff49'
  ok: true
  says: a successful call to the contract in block 26,383,969
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2868354c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-98, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: ECDSA-only permit with no ERC-1271 path, direct approve open; the
    refuter agrees with no objections.'
- who: "reader-98"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "c67b5675aa3b8cbdf283da302f028a6fddffecfe82076469813fde97bbac9bad"
related: []
---

## What happens

SY-sUSDS wraps users' sUSDS and lets a holder approve a spender by ECDSA-signed permit. Permit is live: no pause gates it and deposits are open, though no shares exist at the block. A holder whose account takes real code loses permit; an EIP-7702 delegation still works, and approve stays open.

## Evidence

- [permit](https://etherscan.io/address/0x2868354cff2c538c189afb90e3ace6f08e95ff49#code) recovers the signer with ECDSA and reverts unless it equals the owner; it never asks the owner's code.
- [approve](https://etherscan.io/address/0x2868354cff2c538c189afb90e3ace6f08e95ff49#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

PendleSUSDSSY inherits SYBase, PendleERC20Permit and PendleERC20. permit (PendleERC20Permit.sol lines 34-53) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 49) and requires it to equal owner (line 50) before _approve. There is no ERC-1271 branch, so under EIP-8151 an owner whose account has real code recovers nothing and its permits revert. approve (PendleERC20.sol lines 129-133) sets the caller's allowance directly. Pausing only gates token transfers (_beforeTokenTransfer), not permit, and paused() is false at the block. deposit mints shares to the receiver for tokens pulled from the caller; redeem burns the caller's shares and pays out sUSDS, USDS or DAI. At the block totalSupply is 0 and the contract holds no sUSDS, USDS or DAI; the supply cap is the maximum. The code is not upgradeable; the owner (a contract, set by an ownership transfer in block 26,383,969, the address's only call in the 90 days) can pause and set the supply cap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path in permit: none (lines 49-50 compare the recovered address with owner only).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA.recover uses the ecrecover builtin with all remaining gas, so the higher recovery price breaks nothing.
- Ruled out: a rechecked signature: permit consumes the signature at once and bumps the nonce; nothing is checked later.
- Ruled out: a closed path: permit has no pause or switch, and paused() is false.
- Ruled out: copies: the dossier lists none.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
