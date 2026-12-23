---
id: pendlesilowithincentivesy-e05082b1-signed-shortcut-lost
format: 2
title: SY Silo crvUSD holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  name: PendleSiloWithIncentiveSY
  code: verified
  code_url: https://etherscan.io/address/0xe05082b184a34668cd8a904d85fa815802bbb04c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 138
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: no-1271
  bytecode: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: permit-fn
  selector: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  fn: approve(address,uint256)
  says: the code has a direct approve
  for:
  - evidence-2
  - what
- id: recover
  source: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 53
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-body
  source: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  line: 135
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) {
  says: approve is a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve-caller
  source: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 136
  - 137
  has: _approve(owner, spender, amount);
  says: approve sets the allowance of the caller itself
  for:
  - action
  - evidence-2
  - justification
  - what
- id: not-paused
  call: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0xe05082b184a34668cd8a904d85fa815802bbb04c'
  fn: totalSupply()(uint256)
  is: '7089365760904504152851'
  says: the token has holders at this address
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e05082b1, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-39, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY Silo crvUSD (verified): permit (PendleERC20Permit.sol 53-54) accepts only the holder''s
    ECDSA signature, no ERC-1271; approve (PendleERC20.sol 135) is the final override with no pause guard; the owner''s
    pause stops only transfers. In use, not paused. Holds 672.5 CRV; whose not established. PQ-19, INFORMATIONAL.
    Refuter agreed; no correction by the reader.'
- who: "reader-39"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pendle SY Silo crvUSD (verified): permit (PendleERC20Permit.sol 53-54) accepts only the holder's ECDSA signature, no ERC-1271; approve (PendleERC20.sol 135) is the final override with no pause guar..."
  claims: "0aec88f0cfe9b1b9ee98482c9a70fed0304e1776fc22a566a34eef1e13be881b"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA permit signature, which must recover to the holder, or by calling approve directly. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0xe05082b184a34668cd8a904d85fa815802bbb04c#code) recovers the signer with ECDSA and requires it to equal the holder; the code has no ERC-1271 check.
- [approve](https://etherscan.io/address/0xe05082b184a34668cd8a904d85fa815802bbb04c#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 36-57) checks the deadline, hashes the EIP-712 Permit with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (line 53) and requires it to equal owner (line 54), then calls _approve. Under EIP-8151 the recovery returns nothing for a holder whose account has real code, so its permit reverts. approve (PendleERC20.sol, lines 135-139) sets the allowance of msg.sender directly. Neither SYBase, SYBaseWithRewards nor PendleSiloWithIncentiveSY overrides approve or permit, so these are the most derived versions. The only pause guard is _beforeTokenTransfer (whenNotPaused), which covers transfers, not approve or permit; paused() is false at the block, so the signed path is open.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a closed path: paused() is false at the block, and the pause guard (_beforeTokenTransfer) does not cover approve or permit; permit has only its deadline and the holder's nonce as guards.
- Ruled out: a proxy or unused implementation: the address is not a proxy, its name and symbol are set, its supply is non-zero and it had 8 calls in the 90 days to the block.
- Ruled out: a project slug: no @author or copyright line in the verified source names the team, so project is left empty.
- Ruled out: whose: the address holds about $138 (mostly CRV, the reward token); whether it is owed to holders is not shown by a check, so whose is left empty.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
