---
id: pendleamphorwstethvaultsy-33a26906-signed-shortcut-lost
format: 2
title: SY Amphor LRT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost, for holders who move to real code; approve still works by a direct
  call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  name: PendleAmphorWstETHVaultSY
  code: verified
  code_url: https://etherscan.io/address/0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that an account moving to real code must call approve itself; permit stops working for that
  account.
evidence_level: source
checks:
- id: token-name
  source: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Mellow/PendleAmphorWstETHVaultSY.sol
  line: 11
  has: SYBase("SY Amphor LRT", "SY-amphrLRT", VAULT)
  says: the token is named SY Amphor LRT
  for:
  - what
- id: permit
  source: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and sets the allowance only when it equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-zero
  source: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: if (signer == address(0)) {
  says: a recovery that returns nothing makes ECDSA.recover revert
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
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
- id: mint
  source: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 52
  has: _mint(receiver, amountSharesOut);
  says: SY tokens are minted to depositors for what they deposit
  for:
  - whose
- id: redeem
  source: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  file: contracts/pendle/contracts/core/StandardizedYield/implementations/Mellow/PendleAmphorWstETHVaultSY.sol
  line: 33
  has: _transferOut(VAULT, receiver, amountSharesToRedeem);
  says: redeem pays the held vault shares out to the holder's receiver
  for:
  - whose
- id: ecrecover-gas
  bytecode: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  has: 60015afa
  says: the code calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - what
- id: no-1271
  selector: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: permit-sel
  selector: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the runtime code
  for:
  - evidence-1
- id: supply
  call: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  fn: totalSupply()(uint256)
  is: '202055564518469753'
  says: how many SY tokens are in issue at the block
  for:
  - what
- id: paused
  call: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  fn: paused()(bool)
  is: false
  says: whether transfers are paused at the block
  for:
  - what
- id: vault-held
  call: '0x06824c27c8a0dbde5f72f770ec82e3c0fd4dcec3'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  is: '202055564518469753'
  says: the Amphor vault shares the SY holds for its holders
  for:
  - what
- id: code-here-notes
  code: '0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d'
  is: contract
  says: the address holds the code the notes describe
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-33a26906, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-105, the reader who settled the row (also its author)
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. Pendle Amphor wstETH SY (verified); project dropped since the Pendle lines name only the code''s author;
    supply matched by vault shares. Refuter agreed. Reader added a code check so the reviewer notes are backed;
    card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PendleERC20Permit lines 49-52 require ECDSA signer equal owner, approve direct and not paused; supply and vault shares read at the block"
  claims: "7727a920cc482f0c3800788f24a3fdc78a7a224508edbe4efe0cf3423371f547"
related: []
---

## What happens

SY Amphor LRT's permit sets an allowance only when an ECDSA signature recovers to the holder. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve stays open directly. It is not paused; 0.202 SY is in issue, backed by as many Amphor vault shares.

## Evidence

- [permit](https://etherscan.io/address/0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d#code) recovers the signature with ECDSA and requires the signer to be the owner before it sets the allowance.
- [approve](https://etherscan.io/address/0x33a269066457e5e3dc9b6dd1c7d854a7df714b6d#code) sets the caller's own allowance and takes no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) builds the EIP-712 Permit hash with the owner's nonce, calls ECDSA.recover (ECDSA.sol, lines 124-155: ecrecover, then a zero result reverts) and requires the signer to equal owner before _approve. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so recover reverts and permit fails for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol, lines 129-133) sets msg.sender's allowance directly, so the same act stays open. The ecrecover call forwards all gas (PUSH1 0x01 GAS STATICCALL in the runtime code), so no fixed gas amount breaks under the higher price. Pausing (SYBase.sol, lines 162-170) gates only _beforeTokenTransfer, i.e. transfers, mints and burns; approve and permit do not pass through it. The SY token is minted to the depositor's receiver for deposited wstETH, ETH or Amphor vault shares (SYBase.sol line 52) and burned on redeem, which pays out the vault shares (PendleAmphorWstETHVaultSY.sol line 33). At the block owner() is 0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e, paused() is false, and totalSupply equals the vault shares held (202055564518469753).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: the runtime code holds no isValidSignature selector 0x1626ba7e (check no-1271).
- Ruled out: a fixed gas amount to the precompile: the ecrecover staticcall is preceded by GAS, so it forwards all remaining gas (check ecrecover-gas).
- Ruled out: a fault without migration: the dossier lists no replays and no recoveries in the trace window; nothing fails under EIP-8151 unless a holder moves to real code.
- Ruled out: pause blocking the direct path: whenNotPaused is applied only in _beforeTokenTransfer (SYBase.sol line 170), which _approve does not call (PendleERC20.sol lines 257-263).
- Ruled out: an owner sweep of the held vault shares: SYBase and PendleAmphorWstETHVaultSY have no owner function that moves tokens; the owner can only pause, unpause and transfer ownership.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
