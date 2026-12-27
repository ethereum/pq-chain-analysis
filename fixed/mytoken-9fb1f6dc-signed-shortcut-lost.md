---
id: mytoken-9fb1f6dc-signed-shortcut-lost
format: 2
title: USDF holders whose accounts take real code lose permit; approve still works
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d'
  name: MyToken
  code: verified
  code_url: https://etherscan.io/address/0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to use approve instead of permit once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  lines:
  - 61
  - 63
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 132
  - 135
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-internal
  source: '0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 284
  - 290
  has: function _approve(address owner, address spender, uint256 value, bool emitEvent) internal virtual {
  says: _approve, used by approve and permit, does not go through _update
  for:
  - what
- id: pause-update
  source: '0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Pausable.sol'
  line: 30
  has: function _update(address from, address to, uint256 value) internal virtual override whenNotPaused {
  says: 'the pause gates only _update: transfers, mints and burns'
  for:
  - what
- id: paused
  call: '0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d'
  fn: paused()(bool)
  is: true
  says: the token is paused at the block
  for:
  - what
- id: sel-permit
  selector: '0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has permit
  for:
  - what
- id: sel-approve
  selector: '0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d'
  fn: approve(address,uint256)
  says: the deployed code has approve
  for:
  - action
  - what
- id: name
  call: '0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d'
  fn: name()(string)
  is: USDF
  says: the token calls itself USDF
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
- who: r-9fb1f6dc, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDF (MyToken): permit is ECDSA-only, approve stays open, also while the token is paused. PQ-19,
    INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit is ECDSA-only; approve stays open and the pause gates only transfers, mints and burns: PQ-19, INFORMATIONAL."
  claims: "1edaa3fd13d2de7fa41ffbca60fd83405f8b8ece6bfd7126c92a66a390c95a07"
related: []
---

## What happens

USDF lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses permit; approve still works, and an EIP-7702 delegation keeps permit working. Transfers are paused; permit and approve are not.

## Evidence

- [permit](https://etherscan.io/address/0x9fb1f6dc4df97878b7f99c7d396ef4e6dd973a1d#code) recovers the signer with ECDSA and requires it to be the owner; approve takes no signature.

## Reviewer notes

### Mechanism

MyToken is OpenZeppelin v5 ERC20 with Burnable, Pausable, Permit, Capped and AccessControl. ERC20Permit.permit (lines 44-67) builds the EIP-712 hash, calls ECDSA.recover (line 61) and reverts unless the recovered address equals owner (line 62), then calls _approve. ERC20.approve (lines 132-136) sets the caller's allowance with no signature. ERC20Pausable gates only _update (line 30), so while paused transfers, mints and burns revert, but approve and permit still run. Under EIP-8151 ecrecover returns nothing for a holder whose account has real code, so its permit reverts; it keeps approve. Under the amended text the holder's wallet can vouch in the transaction that uses the permit.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit calls ECDSA.recover only (ERC20Permit.sol line 61); the sources hold no isValidSignature.
- Ruled out: a rated issue: no fixed gas to the precompile (ECDSA.recover uses ecrecover with all gas, ECDSA.sol line 142), and nothing is locked: approve replaces permit.
- Ruled out: path closed: permit does not depend on the pause, which gates only _update.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
