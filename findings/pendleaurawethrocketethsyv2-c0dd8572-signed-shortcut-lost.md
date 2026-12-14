---
id: pendleaurawethrocketethsyv2-c0dd8572-signed-shortcut-lost
format: 2
title: Holders moving to real code lose this yield token's permit, not approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code; approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  name: PendleAuraWethRocketEthSYV2
  code: verified
  code_url: https://etherscan.io/address/0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4#code
  copies: 2
  family: fbfc7bbba763c1c6262efdf472a7068a
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders moving to real code to call approve instead of permit; an EIP-7702 delegation keeps permit
  working.
evidence_level: source
checks:
- id: recover
  source: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit hash with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 54
  - 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call, and then the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 45
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit's only time guard is the signer's own deadline
  for:
  - what
- id: nonce
  source: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 48
  has: abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)
  says: the only other guard is the holder's own nonce
  for:
  - what
- id: approve
  source: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 135
  - 137
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance through the same _approve, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: hook
  source: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseWithRewards.sol
  lines:
  - 119
  - 123
  has: internal virtual override whenNotPaused {
  says: the pause sits in the transfer hook, which _approve does not call, so it stops transfers and not permit
  for:
  - evidence-3
  - what
- id: pause-fns
  source: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 188
  - 194
  has: function unpause() external onlyOwner {
  says: only the owner pauses and unpauses
  for:
  - evidence-3
- id: mint
  source: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 58
  has: _mint(receiver, amountSharesOut);
  says: deposits mint shares to the depositor's receiver, which redeem burns to pay them back
  for:
  - notes
- id: no1271
  bytecode: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  has: 1626ba7e
  absent: true
  says: the runtime code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: permit-sel
  selector: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - evidence-1
- id: paused
  call: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  fn: paused()(bool)
  args: []
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: owner
  call: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  fn: owner()(address)
  args: []
  is: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
  says: the owner who can pause or unpause the token at the block
  for:
  - evidence-3
- id: supply
  call: '0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4'
  fn: totalSupply()(uint256)
  args: []
  is: 93985421633843961
  says: shares are outstanding at the block, so the token is in use
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c0dd8572, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): Holders moving to real code lose this yield
    token''s permit, not approve. The refuter agreed and the card check accepted.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit uses ECDSA.recover only (PendleERC20Permit.sol:53-56, no 1626ba7e), approve sets the same _approve (PendleERC20.sol:135-137), pause only in the transfer hook; paused() false at the block"
  claims: "de549c57120bcddc6f9c079ac41d3438f330e786ecdb868b5cdcb259b06049e3"
related: []
---

## What happens

Holders of this yield token can grant an allowance by an ECDSA-signed permit or by calling approve. Under EIP-8151 a holder whose account takes real code loses permit; approve still works, as does an EIP-7702 delegation. Permit is live at the block: the token is not paused.

## Evidence

- [permit](https://etherscan.io/address/0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4#code) recovers the signer with ECDSA and requires the holder; it never asks the holder's account (no ERC-1271).
- [approve](https://etherscan.io/address/0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4#code) sets the same allowance from the holder's own call.
- [Pause](https://etherscan.io/address/0xc0dd85720e3bc7959890127b5d3af2d29f6c74f4#code) stops transfers, not permit; at the block the token is unpaused, its owner can pause it, and shares exist.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) checks the deadline, builds the EIP-712 hash with the holder's next nonce, recovers the signer with OpenZeppelin 4.7.3 ECDSA.recover and requires it to equal owner, then calls _approve. approve (PendleERC20.sol, lines 135-139) calls the same _approve for msg.sender. _approve does not run the transfer hook, so the pause (SYBaseWithRewards.sol, lines 119-125, whenNotPaused) blocks transfers and transferFrom but neither permit nor approve. pause and unpause are onlyOwner (SYBase.sol, lines 188-194). The contract is not a proxy: name, owner and immutables are set in its constructor, which also consumes the initializer.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit uses ECDSA.recover only (line 53), and the runtime code holds no 0x1626ba7e.
- Ruled out: a second recovery: the scan counts one ecrecover site in this code, and only permit calls ECDSA.
- Ruled out: an unused implementation: the address is not a proxy target; its constructor sets owner and consumes the initializer, and shares are outstanding at the block.
- Ruled out: a rated issue: the recovery gets all remaining gas through OpenZeppelin ECDSA (no fixed gas), and no signature is checked again after another party relied on it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
