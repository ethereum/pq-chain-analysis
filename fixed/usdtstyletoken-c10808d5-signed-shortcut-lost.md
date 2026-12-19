---
id: usdtstyletoken-c10808d5-signed-shortcut-lost
format: 2
title: USDTStyleToken holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code; a direct approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc10808d59e597ea7336896691762efbced1ddd82'
  name: USDTStyleToken
  code: verified
  code_url: https://etherscan.io/address/0xc10808d59e597ea7336896691762efbced1ddd82#code
  copies: 2
  family: b8f7efc9a2d5887fa6f148b2f206a27c
  admin: '0x87d9cd0eef82d4c56b52dbf4b7dd5475789238f3'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Call approve directly instead of signing a permit once a holder's account takes real code.
evidence_level: source
checks:
- id: permit
  source: '0xc10808d59e597ea7336896691762efbced1ddd82'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 64
  has: _approve(owner, spender, value);
  says: permit sets the allowance only after the recovered signer equals the owner
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0xc10808d59e597ea7336896691762efbced1ddd82'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 59
  - 62
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: the signature counts only when ECDSA recovery returns the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xc10808d59e597ea7336896691762efbced1ddd82'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: _approve(owner, spender, value);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: sel-permit
  selector: '0xc10808d59e597ea7336896691762efbced1ddd82'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the runtime code has the permit function
  for:
  - what
- id: no1271
  bytecode: '0xc10808d59e597ea7336896691762efbced1ddd82'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no1271s
  bytecode: '0xc10808d59e597ea7336896691762efbced1ddd82'
  has: 0b135d3f
  absent: true
  says: the runtime code holds no shifted form of the ERC-1271 selector either
  for:
  - evidence-1
  - what
- id: supply
  call: '0xc10808d59e597ea7336896691762efbced1ddd82'
  fn: totalSupply()(uint256)
  is: 100000000000000
  says: 100,000,000 tokens (6 decimals) exist at the block
  for:
  - evidence-2
  - what
- id: owner
  call: '0xc10808d59e597ea7336896691762efbced1ddd82'
  fn: owner()(address)
  is: '0x87d9cd0eef82d4c56b52dbf4b7dd5475789238f3'
  says: the token's owner
  for:
  - evidence-2
  - what
- id: owner-bal
  call: '0xc10808d59e597ea7336896691762efbced1ddd82'
  fn: balanceOf(address)(uint256)
  args:
  - '0x87d9cd0eef82d4c56b52dbf4b7dd5475789238f3'
  is: 100000000000000
  says: the owner holds the whole supply
  for:
  - evidence-2
  - what
- id: owner-code
  code: '0x87d9cd0eef82d4c56b52dbf4b7dd5475789238f3'
  is: empty
  says: the owner is an account without code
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
- who: r-c10808d5, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-122, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: USDTStyleToken (on-chain ''USD Token''): OZ ERC20Permit ECDSA only, direct approve stays; 100M
    supply held by its owner (no code); card names no Tether project: INFORMATIONAL notice, refuter agrees'
- who: "reader-122"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, claude-sonnet-5-5: permit recovers via ECDSA.recover and requires signer == owner (ERC20Permit.sol:59-64), with no ERC-1271 path; approve (ERC20.sol:120-124) is the direct twin. Node: paused false, owner nonce 83, owner has no code."
  claims: "6001cfe5d966a12b58b4d8197a6565a748193d0283b958da6da29af8ea9f5916"
related: []
---

## What happens

This token lets a holder approve a spender by an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code loses the permit; approve and EIP-7702 delegations keep working. At this block its owner, an account without code, holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0xc10808d59e597ea7336896691762efbced1ddd82#code) accepts only a signature whose ecrecover result equals the owner; approve sets the caller's allowance.
- The [token](https://etherscan.io/address/0xc10808d59e597ea7336896691762efbced1ddd82#readContract) reports a total supply of 100,000,000 tokens, all held by its owner.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) builds the EIP-2612 struct hash with the owner's nonce, calls ECDSA.recover over the EIP-712 digest (line 59) and reverts unless the recovered address equals the owner, then sets the allowance with _approve. ECDSA.recover uses the ecrecover builtin (ECDSA.sol, line 190), which forwards all gas; there is no ERC-1271 branch. approve (ERC20.sol, lines 120-124) sets the caller's own allowance with no signature, so the same act stays open by a direct call. The token's own source (USDTStyleToken_deploy.sol) adds owner-only mint up to a 100,000,000 cap, pause, blacklist, flash mint and rescue functions, none signed. At block 26,438,999 totalSupply is 1e14 (100,000,000 at 6 decimals), all held by the owner 0x87d9cd0eef82d4c56b52dbf4b7dd5475789238f3, an account without code with nonce 83; the token is not paused, and permit is not gated by pause.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit calls ECDSA.recover only, and neither 1626ba7e nor 0b135d3f is in the runtime code.
- Ruled out: a fixed gas amount: ecrecover is the Solidity builtin, which forwards all gas.
- Ruled out: an unused implementation: not a proxy; its own constructor minted the supply to its owner, and totalSupply and the owner's balance are 1e14 at the block.
- Ruled out: another signed function: the token's own source has none besides the inherited permit; mint, pause, blacklist, flash fee and rescue are owner-only calls.
- Ruled out: a rechecked signature: permit is checked in the same call that sets the allowance.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
