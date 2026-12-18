---
id: usdx-7ba90308-signed-shortcut-lost
format: 2
title: USDx permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit checks only ECDSA; a holder with real code loses it but can still call approve directly.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ba9030858f7d2cb70ce403aa939967e0a6a03a8'
  name: USDx
  code: verified
  code_url: https://etherscan.io/address/0xc2735e626ca0bb8626d225e66f5c82ae5ebea030#code
  proxy_of: '0xc2735e626ca0bb8626d225e66f5c82ae5ebea030'
  copies: 1
  upgradeable: 'yes'
  admin: '0x89621dc0271413c8695141f24240bda1ca54aeaf'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts take real code to grant allowances with approve, since permit will reject them.
evidence_level: source
checks:
- id: recover
  source: '0xc2735e626ca0bb8626d225e66f5c82ae5ebea030'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 67
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA and reverts unless it is the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xc2735e626ca0bb8626d225e66f5c82ae5ebea030'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 69
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance over the owner's own tokens
  for:
  - what
  - whose
- id: approve
  source: '0xc2735e626ca0bb8626d225e66f5c82ae5ebea030'
  file: src/v2/token/USDx.sol
  lines:
  - 125
  - 128
  has: return super.approve(spender, value);
  says: approve sets an allowance from the caller with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0x7ba9030858f7d2cb70ce403aa939967e0a6a03a8'
  fn: paused()(bool)
  args: []
  is: 'false'
  says: the token is not paused at the block
  for:
  - what
- id: supply
  call: '0x7ba9030858f7d2cb70ce403aa939967e0a6a03a8'
  fn: totalSupply()(uint256)
  args: []
  is: '5400000000000000000'
  says: 5.4 USDx are in supply at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7ba90308, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-55, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: The USDx proxy (verified, not paused, 5.4 USDx supply): permit checks only an ECDSA signature
    against the owner, with no ERC-1271 path; approve stays open. A PQ-19 migration notice, INFORMATIONAL (added
    at LOW). The refuter agreed; no corrections.'
- who: "reader-55"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers only by ECDSA.recover and requires owner (ERC20PermitUpgradeable.sol:64-67); approve (USDx.sol:125-128) grants the same allowance directly; paused false, supply 5.4e18"
  claims: "a398a5a692b251e93a0659929ab0075c1947991dc8daabaa7f8867c8c4ed06ef"
related: []
---

## What happens

The USDx token lets a holder grant an allowance by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer sign a permit; approve keeps working, and an EIP-7702 delegation keeps permit working. The token is not paused and has 5.4 USDx in supply.

## Evidence

- [permit](https://etherscan.io/address/0xc2735e626ca0bb8626d225e66f5c82ae5ebea030#code) recovers the signer with ECDSA and requires it to equal the owner; it has no ERC-1271 path.
- [approve](https://etherscan.io/address/0xc2735e626ca0bb8626d225e66f5c82ae5ebea030#code) grants the same allowance from the caller with no signature.

## Reviewer notes

### Mechanism

USDx.permit (USDx.sol, lines 130-136) checks the pause flag and calls ERC20PermitUpgradeable.permit (lines 47-70), which recovers the signer of the EIP-712 permit with ECDSA.recover (line 64), reverts unless it equals owner (lines 65-67), and then calls _approve(owner, spender, value). USDx.approve (lines 125-128) sets the same allowance for msg.sender without a signature. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner while approve still works.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: ERC20PermitUpgradeable.permit (lines 47-70) only compares the ECDSA-recovered address with owner.
- Ruled out: an unused implementation: the proxy is initialized (name() returns USDx) and has 5.4 USDx in supply at the block.
- Ruled out: a closed path: paused() is false at the block; pause and unpause are gated by PAUSER_ROLE.
- Ruled out: a rated issue: nothing is locked, because a holder with real code can still call approve, transfer and transferFrom directly; no fixed gas amount, since ECDSA.recover uses the plain ecrecover call.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
