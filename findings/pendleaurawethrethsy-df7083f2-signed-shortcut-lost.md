---
id: pendleaurawethrethsy-df7083f2-signed-shortcut-lost
format: 2
title: Holders of this yield token lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit; approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  name: PendleAuraWethRethSY
  code: verified
  code_url: https://etherscan.io/address/0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
action: Tell holders to approve spenders with a direct approve call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approves
  source: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 56
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: deadline
  source: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 45
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: the only time condition on permit is the signer's own deadline
  for:
  - what
- id: nonce
  source: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 48
  has: abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)
  says: each permit uses the owner's next nonce
  for:
  - what
- id: ecrecover
  source: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile and nothing else
  for:
  - what
- id: approve-twin
  source: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 145
  - 148
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance for the spender with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-body
  source: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 277
  - 287
  has: _allowances[owner][spender] = amount;
  says: _approve, shared by permit and approve, writes the allowance and calls no transfer hook
  for:
  - evidence-2
  - what
- id: mint
  source: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 58
  has: _mint(receiver, amountSharesOut);
  says: deposits mint shares to the depositor's chosen receiver
  for:
  - notes
- id: permit-sel
  selector: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has permit
  for:
  - what
- id: no-1271
  bytecode: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  has: 1626ba7e
  absent: true
  says: the ERC-1271 selector is not in the runtime code
  for:
  - what
- id: no-1271-shifted
  bytecode: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  has: 0b135d3f
  absent: true
  says: the ERC-1271 selector shifted right one bit is not in the runtime code either
  for:
  - what
- id: supply
  call: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  fn: totalSupply()(uint256)
  is: '51417582395297970791'
  says: about 51.4 shares (18 decimals) are outstanding at the block, so holders exist who can use permit
  for:
  - what
- id: paused
  call: '0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915'
  fn: paused()(bool)
  is: false
  says: the owner's pause flag is off at the block; it is not on the permit path in any case
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-df7083f2, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Holders of this yield token lose permit
    once their accounts take real code. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (PendleERC20Permit.sol:36-57) needs ecrecover == owner with no ERC-1271 path; approve (PendleERC20.sol:145-149) shares _approve, which hits no pause hook; no other card"
  claims: "3672dd0d270112978772beace6969ea631e53b94052aef62d1c4d069b6f5f621"
related: []
---

## What happens

This yield token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve itself. Permit has no ERC-1271 path, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Approve stays open, and permit is live: no pause or window gates it.

## Evidence

- [permit](https://etherscan.io/address/0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915#code) recovers the signer with ECDSA and requires it to equal the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0xdf7083f2a0f8a191ab5eeafebe92ed21cd3dd915#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) checks the deadline, hashes the EIP-712 permit with the owner's next nonce, recovers the signer with ECDSA.recover (ECDSA.sol tryRecover, line 157, a plain ecrecover) and requires it to equal the owner, then calls _approve. approve (PendleERC20.sol, lines 145-149) calls the same _approve for msg.sender. _approve (lines 277-287) writes the allowance and calls no transfer hook, so the owner's pause (SYBase.sol, lines 192-204, a whenNotPaused on the transfer hook, which SYBaseWithRewards line 119 overrides) never reaches permit or approve. The only conditions on permit are the signer's own deadline and nonce and non-zero owner and spender: no flag, window, cap or owner setting, so the path is live at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with real code: permit has none (lines 36-57), and neither form of the ERC-1271 selector is in the runtime code.
- Ruled out: a proxy or an unused implementation: the address is a standalone deployment whose constructor sets it up (SYBase.sol line 28 runs the initializer in the constructor) and that has shares outstanding.
- Ruled out: a pause or other guard on the signed path: the only whenNotPaused sits on the transfer hook (SYBase.sol line 204); _approve does not call that hook.
- Ruled out: OpenZeppelin's own ERC20Permit: it is imported, but the contract inherits Pendle's fork (PendleERC20Permit), whose permit is the one read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
