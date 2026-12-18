---
id: stablephantompool-4fd63966-signed-shortcut-lost
format: 2
title: Pool token holders whose accounts take real code lose permit, not approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4fd63966879300cafafbb35d157dc5229278ed23'
  name: StablePhantomPool
  code: verified
  code_url: https://etherscan.io/address/0x4fd63966879300cafafbb35d157dc5229278ed23#code
  copies: 3
  family: 17423b05d0aa48230af6e3558bff6ec7
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell pool token holders to call approve directly, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0x4fd63966879300cafafbb35d157dc5229278ed23'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 53
  has: address signer = ecrecover(hash, v, r, s);
  says: permit recovers the signer with a bare ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4fd63966879300cafafbb35d157dc5229278ed23'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 54
  has: _require((signer != address(0)) && (signer == owner), Errors.INVALID_SIGNATURE);
  says: the recovered address must equal the owner named in the call; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setallow
  source: '0x4fd63966879300cafafbb35d157dc5229278ed23'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20Permit.sol'
  line: 57
  has: _approve(owner, spender, value);
  says: a valid permit sets an allowance over the holder's own pool tokens
  for:
  - what
  - whose
- id: approve
  source: '0x4fd63966879300cafafbb35d157dc5229278ed23'
  file: '@balancer-labs/v2-solidity-utils/contracts/openzeppelin/ERC20.sol'
  lines:
  - 135
  - 138
  has: _approve(msg.sender, spender, amount);
  says: approve sets the same allowance for the caller without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vault
  source: '0x4fd63966879300cafafbb35d157dc5229278ed23'
  file: '@balancer-labs/v2-pool-utils/contracts/BalancerPoolToken.sol'
  lines:
  - 57
  - 59
  has: return uint256(-1);
  says: the Vault always has the maximum allowance, so joins and exits need no permit
  for:
  - what
- id: supply
  call: '0x4fd63966879300cafafbb35d157dc5229278ed23'
  fn: getVirtualSupply()(uint256)
  is: '300000000000000000000'
  says: 300 pool tokens are in circulation outside the Vault at the block
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4fd63966, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-75, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Balancer StablePhantomPool (verified): its pool token''s permit recovers the signer with bare
    ecrecover and requires the owner, with no ERC-1271 path and no pause modifier; approve sets the same allowance
    directly, and the Vault never needs an allowance. A holder whose account takes real code loses only permit:
    PQ-19, INFORMATIONAL (was LOW). Live at the block: 300 pool tokens in circulation. Two other addresses run the
    same code and are not covered here. Refuter agreed, no objection; it noted joins and exits go through Vault
    swaps, which leaves the card''s sentence true. No correction.'
- who: "reader-75"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires bare ecrecover == owner with no 1271 branch (ERC20Permit.sol:53-57) and approve does the same act directly (ERC20.sol:135-138); no pause or window guards either, so permit is live"
  claims: "295a7aed1e94355349b8241e08911097a4da0896d32ad9dc57d8cf8cbd444dc5"
related: []
---

## What happens

This Balancer stable pool's token lets a holder grant an allowance by an ECDSA signature (permit) or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Joins and exits through the Vault need no allowance.

## Evidence

- [permit](https://etherscan.io/address/0x4fd63966879300cafafbb35d157dc5229278ed23#code) recovers the signer with ecrecover and requires it to equal the named owner, with no ERC-1271 branch.
- [approve](https://etherscan.io/address/0x4fd63966879300cafafbb35d157dc5229278ed23#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 36-58) checks the deadline (line 46), builds the EIP-712 hash with the owner's nonce, recovers the signer with a bare ecrecover (line 53), requires it to be non-zero and equal to the owner argument (line 54), bumps the nonce and calls _approve(owner, spender, value) (line 57). approve (ERC20.sol lines 135-138) calls _approve(msg.sender, spender, amount), the same act without a signature. BalancerPoolToken.allowance (lines 57-63) returns the maximum for the Vault, so Vault joins and exits never need an allowance. No pause, window or cap guards permit or approve: whenNotPaused sits only on pool operations. The code is not upgradeable. getVirtualSupply returns 300e18 at the block: pool tokens are in circulation outside the Vault.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch in permit: none (ERC20Permit.sol lines 36-58), so a holder with real code cannot use permit.
- Ruled out: a guard that closes the signed path (pause, window, cap): none on permit; the deadline and nonce are per signature.
- Ruled out: a rated issue: no fixed gas amount is given to the recovery (a Solidity ecrecover forwards all gas), and no other party holds a signature the contract re-checks later.
- Ruled out: an implementation used only by proxies: the address is a plain pool, not upgradeable, and its virtual supply is 300 pool tokens at the block.
- Ruled out: two other addresses run this code; they are not covered here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
