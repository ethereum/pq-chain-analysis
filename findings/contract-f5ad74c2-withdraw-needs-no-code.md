---
id: contract-f5ad74c2-withdraw-needs-no-code
format: 2
title: "Users who move their account to code can never call withdraw here"
status: confirmed
severity: INFORMATIONAL
justification: "Nothing breaks unless a user moves its account to code; then withdraw, a payout to the caller, refuses it."
category: migration-notice
pattern: PQ-26
study:
as_of: 2026-12-18
block: 26653800
contract:
  address: "0xf5ad74c2a4deeeffd1e5e27d1221a4ca33214277"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xf5ad74c2a4deeeffd1e5e27d1221a4ca33214277#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 9938
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: "Tell users to call withdraw before they move their accounts to code; the code cannot change."
evidence_level: onchain
checks:
- id: gate
  bytecode: "0xf5ad74c2a4deeeffd1e5e27d1221a4ca33214277"
  has: "33803b"
  says: "the runtime code reads the code size of the caller (CALLER, then EXTCODESIZE)"
  for:
  - what
  - evidence-1
- id: gate-reason
  bytecode: "0xf5ad74c2a4deeeffd1e5e27d1221a4ca33214277"
  has: "48756d616e73206f6e6c79"
  says: "the runtime code carries the revert reason Humans only"
  for:
  - evidence-1
- id: payout-selector
  selector: "0xf5ad74c2a4deeeffd1e5e27d1221a4ca33214277"
  fn: "withdraw()"
  says: "the contract has withdraw"
  for:
  - what
  - evidence-1
- id: caller-without-code
  call: "0xf5ad74c2a4deeeffd1e5e27d1221a4ca33214277"
  data: "0x3ccfd60b"
  from: "0x3060ed6a9f077b8ba85d0a28c61d6df23f662542"
  is: "0x"
  says: "withdraw called by the user, which has no code, succeeds"
  for:
  - what
  - evidence-2
  - justification
- id: caller-given-code
  call: "0xf5ad74c2a4deeeffd1e5e27d1221a4ca33214277"
  data: "0x3ccfd60b"
  from: "0x3060ed6a9f077b8ba85d0a28c61d6df23f662542"
  override:
    "0x3060ed6a9f077b8ba85d0a28c61d6df23f662542":
      code: "0x00"
  reverts_with: "Humans only"
  says: "the same call reverts at the code-size check once the same account has code (state override)"
  for:
  - what
  - evidence-2
  - justification
  - action
- id: user-code
  code: "0x3060ed6a9f077b8ba85d0a28c61d6df23f662542"
  is: "empty"
  says: "the user's account has no code today"
  for:
  - evidence-2
- id: user-nonce
  nonce: "0x3060ed6a9f077b8ba85d0a28c61d6df23f662542"
  is: 291
  says: "the user's key has sent transactions"
  for:
  - notes
- id: user-balance-1
  call: "0xf5ad74c2a4deeeffd1e5e27d1221a4ca33214277"
  fn: "pIDxAddr_(address)(uint256)"
  args:
  - "0x3060ed6a9f077b8ba85d0a28c61d6df23f662542"
  is: 380
  says: "the user is player 380"
  for:
  - evidence-2
  - notes
- id: user-balance-2
  call: "0xf5ad74c2a4deeeffd1e5e27d1221a4ca33214277"
  fn: "getPlayerVaults(uint256)(uint256,uint256,uint256)"
  args:
  - 380
  is:
  - 1200584813564150060
  - 69114128188290831
  - 0
  says: "player 380 has 1.2697 ETH in its vaults"
  for:
  - evidence-2
  - notes
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: reported
reviews:
- who: "CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude (Anthropic)"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: the gate, revert reason and withdraw selector are in the code; the only other ether path forwards a linked ERC20, never a vault"
  claims: "632a27e184d7413307a4f43e3f074d9016f6f9679ec1b77f38356af938d5284e"
related: []
---

## What happens

This unverified FoMo3D-style game keeps players' winnings, dividends and referral rewards and pays them in withdraw. withdraw refuses any caller that has code: a user whose account moves to code can no longer take out what it is owed here, and the code cannot change.

## Evidence

- The [bytecode](https://etherscan.io/address/0xf5ad74c2a4deeeffd1e5e27d1221a4ca33214277#code) reads the caller's code size and carries the revert reason "Humans only".
- [This user](https://etherscan.io/address/0x3060ed6a9f077b8ba85d0a28c61d6df23f662542) calls withdraw successfully today; with code on the same account the call reverts with "Humans only". It holds 1.2697 ETH in its vaults.

## Reviewer notes

### Mechanism

The code is unverified; it was read from its decompilation. withdraw (0x3ccfd60b) checks EXTCODESIZE of CALLER (33803b) and reverts with "Humans only" unless it is zero, then pays the caller. An account that adopts code under EIP-8298 keeps it for good; an EIP-7702 delegation reads as 23 bytes of code and is refused too.

### Checks

- At block 26,653,800: withdraw from 0x3060ed6a9f077b8ba85d0a28c61d6df23f662542 (no code, 291 transactions) succeeds; the same call with a state override that gives the account one byte of code reverts with "Humans only". The player scan finds 4 players with a balance that already hold an EIP-7702 delegation.

### History

- 2026-12-18: found by the bytecode scan for CALLER EXTCODESIZE in code holding ETH (#3514), read from its decompilation.
- 2026-12-20: confirmed by a second reader (CPerezz:lead-01a252b1.PQ26ConfirmS5, Claude, Anthropic). Read from its decompilation: an admin role (storage_map_a[caller] == 9) can call a function at selector 0xa9059cbb that forwards a separate ERC20 ("NTToken", store_b, set by the admin-only setNTToken) to any address; it touches only that token's own balance, never this contract's ether or a player's vault, so it is not a second payout path for the vaults withdraw pays out. No other function sends ether out of the contract.
