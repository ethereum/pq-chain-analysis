---
id: pendlecornlbtcsy-9d6ec7a7-signed-shortcut-lost
format: 2
title: SY Corn LBTC holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by a direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e'
  name: PendleCornLBTCSY
  code: verified
  code_url: https://etherscan.io/address/0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e#code
  copies: 1
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Tell holders to approve by a direct call, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - what
- id: approve
  source: '0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 52
  has: _mint(receiver, amountSharesOut);
  says: deposit mints shares to the depositor's receiver, so the tokens are users'
  for:
  - whose
- id: not-paused
  call: '0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e'
  fn: totalSupply()(uint256)
  is: 17151063
  says: shares are outstanding at the block
  for:
  - notes
- id: no-proxy
  storage: '0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the address is not an EIP-1967 proxy
  for:
  - notes
- id: recover-builtin
  source: '0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses the ecrecover builtin, which forwards all gas
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-9d6ec7a7, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-cornLBTC: permit accepts only a signature ecrecover returns as the owner (no ERC-1271
    path, all gas); approve sets the same allowance directly and the pause blocks only transfers. Not paused; about
    17.15M share units outstanding. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only permit beside direct approve, a PQ-19 INFORMATIONAL notice"
  claims: "ac7115c693c0171e5c267a48d0b3c169f812fbab89f09095a80c56d5f9813777"
related: []
---

## What happens

This token's permit sets an allowance when the holder's ECDSA signature recovers to the holder's address. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x9d6ec7a7b051b32205f74b140a0fa6f09d7f223e#code) recovers the signer with ECDSA and requires it to equal the owner; approve sets the same allowance for the caller.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) builds the EIP-712 hash, calls ECDSA.recover (OpenZeppelin, which calls ecrecover with all gas, line 139), requires the recovered address to equal owner (line 50) and calls _approve(owner, spender, value). approve (PendleERC20.sol, lines 129-133) calls the same _approve for msg.sender. Under EIP-8151 the recovery returns nothing for an owner with real code, so permit reverts for that owner only; approve is unaffected. The pause (owner-only) guards transfers, not approvals; paused() is false at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 34-53), and the verified source has no isValidSignature.
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 139).
- Ruled out: an unused implementation: the address is not a proxy (EIP-1967 slot empty), is not paused, has an owner and a supply of 17,151,063 base units at the block.
- Ruled out: a signature held by another party: permit only sets the holder's own allowance, and the holder can do the same with approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
