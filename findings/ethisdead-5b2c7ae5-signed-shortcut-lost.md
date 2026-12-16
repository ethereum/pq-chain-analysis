---
id: ethisdead-5b2c7ae5-signed-shortcut-lost
format: 2
title: Eth is dead? token holders lose permit once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit is lost for holders with real code; they can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b2c7ae5aff057a9547a9b6d4421c6c23098e3e6'
  name: EthIsDead
  code: verified
  code_url: https://etherscan.io/address/0x5b2c7ae5aff057a9547a9b6d4421c6c23098e3e6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts will take real code to call approve directly instead of signing permits.
evidence_level: source
checks:
- id: permit-recover
  source: '0x5b2c7ae5aff057a9547a9b6d4421c6c23098e3e6'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x5b2c7ae5aff057a9547a9b6d4421c6c23098e3e6'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 66
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve-direct
  source: '0x5b2c7ae5aff057a9547a9b6d4421c6c23098e3e6'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 135
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token-name
  call: '0x5b2c7ae5aff057a9547a9b6d4421c6c23098e3e6'
  fn: name()(string)
  is: Eth is dead?
  says: the token's name is Eth is dead?
  for:
  - what
- id: supply
  call: '0x5b2c7ae5aff057a9547a9b6d4421c6c23098e3e6'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-5b2c7ae5, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: EthIsDead permit ECDSA-only, approve open; supply 0, public mintTo open. LOW ->
    INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: ethisdead-5b2c7ae5-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "96f0fae271a7e16a68b19e8cdc94d2b5093833ac769f2368ac844a6c7e3bfc22"
related: []
---

## What happens

This token's permit sets an allowance when an ECDSA signature recovers to the holder. A holder whose account takes real code can no longer use permit; approve by a direct call still works, and an EIP-7702 delegation keeps permit working. Its total supply is zero.

## Evidence

- [permit](https://etherscan.io/address/0x5b2c7ae5aff057a9547a9b6d4421c6c23098e3e6#code) recovers the signer with ECDSA and reverts unless it equals the owner.
- [approve](https://etherscan.io/address/0x5b2c7ae5aff057a9547a9b6d4421c6c23098e3e6#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

EthIsDead is an OpenZeppelin ERC20 with ERC20Permit, not upgradeable, with no owner. permit (ERC20Permit.sol, lines 44-67) checks the deadline, builds the EIP-712 hash with the owner's nonce, recovers the signer with ECDSA.recover (ecrecover, ECDSA.sol line 142) and reverts unless it equals owner, then calls _approve(owner, spender, value). There is no ERC-1271 branch. Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner. approve (ERC20.sol, lines 132-135) sets the caller's allowance directly, so the same act stays open. totalSupply is 0 at the block; mintTo is public and mints block.basefee / 1 gwei while the supply is at most 1e12.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (ERC20Permit.sol lines 44-67).
- Ruled out: a rated issue: nothing is locked and no other party relies on a permit signature later; the recovery forwards all gas (ECDSA.recover uses the ecrecover builtin).
- Ruled out: an upgrade or admin: the scaffold found no proxy slots, no upgrade selector and no owner().

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
