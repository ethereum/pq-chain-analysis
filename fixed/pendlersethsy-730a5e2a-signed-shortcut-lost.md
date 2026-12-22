---
id: pendlersethsy-730a5e2a-signed-shortcut-lost
format: 2
title: SY-rsETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  name: PendleRsETHSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0x730a5e2acebccaa5e9095723b3cb862739da793c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 81
  whose: users
  basis: held
activity:
  txs_90d: 425
impact: liveness
action: Tell SY-rsETH holders whose accounts will take real code to set allowances with approve; permit stops working
  for them.
evidence_level: source
checks:
- id: recover
  source: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - what
- id: permit
  source: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 43
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit checks only the deadline and that the recovered address is the holder named in the call, then sets
    that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - what
- id: no-1271-legacy
  selector: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: paused
  call: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  fn: totalSupply()(uint256)
  is: '213580018193032168905'
  says: 213.58 SY-rsETH (18 decimals) exist at the block
  for:
  - evidence-3
  - what
  - whose
- id: backing
  call: '0xa1290d69c65a6fe4df752f95823fae25cb99e5a7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  is: '213580018193032168905'
  says: the contract holds 213.58 rsETH, as much as the SY supply
  for:
  - evidence-3
  - whose
- id: redeem
  source: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/KelpDAO/PendleRsETHSY.sol
  lines:
  - 86
  - 93
  has: _transferOut(rsETH, receiver, amountSharesToRedeem);
  says: redeem pays rsETH one for one to the holder who burns shares
  for:
  - whose
- id: team
  source: '0x730a5e2acebccaa5e9095723b3cb862739da793c'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/KelpDAO/PendleRsETHSY.sol
  line: 10
  has: contract PendleRsETHSY is SYBase {
  says: the verified source names the contract as Pendle's
  for:
  - project
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-730a5e2a, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY-rsETH 0x730a5e2a: permit checks an ECDSA signature only (no ERC-1271 selector; an empty
    recovery reverts), and approve sets the same allowance directly. INFORMATIONAL PQ-19. Permit is live: paused()
    is false and the owner''s pause reaches only transfers, mints and burns; deadline and nonce are signer-set.
    213.58 SY-rsETH supply backed by 213.58 rsETH held, which redeem pays out; it also holds 81 USDT. Project pendle
    from the verified source. Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only the named owner via ECDSA with no ERC-1271 (PendleERC20Permit.sol:43-52), approve stays direct (PendleERC20.sol:129-133); pause gates transfers only, false"
  claims: "2cec5d9364ac8caece81d02890f354b240a6236f7476b6ac24a57cfb67efa613"
related: []
---

## What happens

Pendle's SY-rsETH token sets an allowance by approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Permit is live: no pause applies to it, and 213.58 tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0x730a5e2acebccaa5e9095723b3cb862739da793c#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x730a5e2acebccaa5e9095723b3cb862739da793c#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x730a5e2acebccaa5e9095723b3cb862739da793c#readContract) has 213.58 tokens in supply, backed by as much rsETH held by the contract.

## Reviewer notes

### Mechanism

PendleRsETHSY inherits SYBase and PendleERC20Permit, a fork of OpenZeppelin's ERC20Permit. permit (PendleERC20Permit.sol, lines 34-53) checks the deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 139), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (PendleERC20.sol, lines 129-133) sets the caller's own allowance with no signature. The owner's pause (SYBase.sol lines 162-170) gates only token movements through _beforeTokenTransfer, not approve or permit; paused() is false at the block. totalSupply is 213.58 SY-rsETH and the contract holds exactly as much rsETH, which redeem pays out to holders who burn shares (PendleRsETHSY.sol lines 86-93).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (PendleERC20Permit.sol lines 34-53) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount; no replay is listed for this code.
- Ruled out: implementation code unused on its own: not a proxy, 213.58 tokens are in supply at this address and it was called in the 90 days to the block.
- Ruled out: a second signed path: the source has no other recovery than permit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
