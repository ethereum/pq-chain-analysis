---
id: picniqtoken-282a2d1f-signed-shortcut-lost
format: 2
title: SNACK holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves to real code, and approve stays open to that holder.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  name: PicniqToken
  code: verified
  code_url: https://etherscan.io/address/0x282a2d1f3604df62a25168fd1495d822fefc3fde#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: recover
  source: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  file: contracts/utils/ERC20Permit.sol
  line: 181
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  file: contracts/utils/ERC20Permit.sol
  line: 100
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 136
  - 138
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-call
  call: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: approve(address,uint256)(bool)
  args:
  - '0x0000000000000000000000000000000000000001'
  - '1'
  from: '0x4465c2c25abada0da14c7b8779497e242cf53f59'
  is: 'true'
  says: a holder calling approve directly succeeds at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: permit-live
  call: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x4465c2c25abada0da14c7b8779497e242cf53f59'
  - '0x0000000000000000000000000000000000000001'
  - '1'
  - '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  - '27'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: 'ERC20Permit: invalid signature'
  says: a permit with a wrong signature reaches the recovery and fails the owner match, so the path is open
  for:
  - notes
- id: symbol
  call: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: symbol()(string)
  is: SNACK
  says: the token's symbol is SNACK
  for:
  - what
- id: supply
  call: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000'
  says: ten million SNACK are in circulation at the block
  for:
  - notes
- id: no-owner-sel
  selector: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: owner()
  absent: true
  says: the runtime code has no owner() selector
  for:
  - notes
- id: no-pause-sel
  selector: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: pause()
  absent: true
  says: the runtime code has no pause() selector
  for:
  - notes
- id: no-paused-sel
  selector: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: paused()
  absent: true
  says: the runtime code has no paused() selector
  for:
  - notes
- id: no-upgrade-sel
  selector: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: upgradeTo(address)
  absent: true
  says: the runtime code has no upgradeTo(address) selector
  for:
  - notes
- id: no-upgradecall-sel
  selector: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the runtime code has no upgradeToAndCall(address,bytes) selector
  for:
  - notes
- id: owner-reverts
  call: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: owner()(address)
  reverts: true
  says: 'owner() reverts: the token has no owner function'
  for:
  - notes
- id: paused-reverts
  call: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: paused()(bool)
  reverts: true
  says: 'paused() reverts: the token has no pause state'
  for:
  - notes
- id: impl-slot
  storage: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: admin-slot
  storage: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: 0
  says: the EIP-1967 admin slot is empty
  for:
  - notes
- id: mints
  source: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  file: contracts/PicniqToken.sol
  lines:
  - 25
  - 27
  has: _mint(address(claim), airdropAmount);
  says: the constructor mints to the team, the treasury and the claim contract
  for:
  - notes
- id: claim-addr
  call: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: claim()(address)
  is: '0x4465c2c25abada0da14c7b8779497e242cf53f59'
  says: the token's claim contract
  for:
  - notes
- id: vesting-addr
  call: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: vesting()(address)
  is: '0x234ffd42bbd8cd9e879b0818cbb1dbd9bf638c6e'
  says: the token's vesting contract
  for:
  - notes
- id: claim-bal
  call: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4465c2c25abada0da14c7b8779497e242cf53f59'
  is: '2463472500000000000000000'
  says: the claim contract holds about 2,463,472 SNACK
  for:
  - notes
- id: vesting-bal
  call: '0x282a2d1f3604df62a25168fd1495d822fefc3fde'
  fn: balanceOf(address)(uint256)
  args:
  - '0x234ffd42bbd8cd9e879b0818cbb1dbd9bf638c6e'
  is: '763972959176417427747425'
  says: the vesting contract holds about 763,973 SNACK
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-282a2d1f1, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-151, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Settled again after the card check rejected it as unproven: the reader had the flagged sentences
    backed by new checks (attempted calls that revert, storage, selector and source reads at block 26438999) or
    dropped them; the finding, pattern and rating are unchanged. The earlier settle note still describes the contract.'
- who: "reader-151"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover == owner (ERC20Permit.sol:181,100) and is live (a bad permit reaches the owner match); a direct approve call succeeds at the block"
  claims: "f67f487c4af8aae2da0d96307881cf958af4b6ea61447ce9079e44c135ae5229"
related: []
---

## What happens

The SNACK token lets a holder approve a spender by an ECDSA-signed permit or by calling approve directly. A holder whose account takes real code can no longer sign a permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x282a2d1f3604df62a25168fd1495d822fefc3fde#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x282a2d1f3604df62a25168fd1495d822fefc3fde#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 37-104) builds the EIP-712 Permit hash, calls _recover (lines 154-185), which rejects high s and bad v and calls ecrecover, then requires the recovered address to equal the owner argument and approves. There is no ERC-1271 branch. approve (ERC20.sol, lines 136-139) sets the caller's allowance directly. The runtime code has no owner(), pause(), paused(), upgradeTo or upgradeToAndCall selector, owner() and paused() revert at the block, and the EIP-1967 implementation and admin slots are empty. The constructor mints the supply to a team address, a treasury and a claim contract (lines 25-27).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a closed path: a permit with a bad signature at the block reverts with ERC20Permit: invalid signature, after the recovery, so the path is live.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 98-100).
- Ruled out: unused code: the supply is 10,000,000 SNACK; at the block the claim contract holds about 2,463,472 SNACK and the vesting contract about 763,973 SNACK.
- Ruled out: a rated issue: ecrecover gets all gas through the Solidity builtin; no fixed gas amount.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
