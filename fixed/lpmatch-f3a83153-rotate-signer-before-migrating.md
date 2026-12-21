---
id: lpmatch-f3a83153-rotate-signer-before-migrating
format: 2
title: 'LPMatch: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a signer moves its account to real code, and the signer can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf3a83153533634a0648907a87f165f4a355db1d2'
  name: LPMatch
  code: verified
  code_url: https://etherscan.io/address/0xf3a83153533634a0648907a87f165f4a355db1d2#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setPriceServer before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0xf3a83153533634a0648907a87f165f4a355db1d2'
  file: contracts/LPMatch.sol
  line: 176
  has: require(priceHash.recover(sig) == priceServer, "Invalid price");
  says: _addLiquidity recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf3a83153533634a0648907a87f165f4a355db1d2'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf3a83153533634a0648907a87f165f4a355db1d2'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0xf3a83153533634a0648907a87f165f4a355db1d2'
  file: contracts/LPMatch.sol
  line: 144
  has: function setPriceServer
  says: setPriceServer changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xf3a83153533634a0648907a87f165f4a355db1d2'
  fn: priceServer()(address)
  is: '0x83557abedb8dae954e61c26153d9b3c323e61032'
  says: The signer it keeps in storage is 0x83557abedb8dae954e61c26153d9b3c323e61032 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x83557abedb8dae954e61c26153d9b3c323e61032'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: reward-settlement
  source: '0xf3a83153533634a0648907a87f165f4a355db1d2'
  file: contracts/LPMatch.sol
  lines: [178, 225]
  has: 'rewards.claim();'
  says: Both signed liquidity additions settle rewards before completing.
  for: [what, evidence-1, notes]
- id: rewards-address
  call: '0xf3a83153533634a0648907a87f165f4a355db1d2'
  fn: rewards()(address)
  is: '0xefe7904b244d0a72dd56ee459fb0f96209aff438'
  says: This is the immutable reward dependency.
  for: [what, evidence-1, notes]
- id: settlement-fails
  call: '0xefe7904b244d0a72dd56ee459fb0f96209aff438'
  fn: claim()()
  from: '0xf3a83153533634a0648907a87f165f4a355db1d2'
  reverts_with: 'SafeMath: subtraction overflow'
  says: Reward settlement currently reverts for LPMatch.
  for: [what, evidence-1, notes]
- id: pending-rewards
  call: '0xefe7904b244d0a72dd56ee459fb0f96209aff438'
  fn: pending(address)(uint256)
  args: ['0xf3a83153533634a0648907a87f165f4a355db1d2']
  is: 1676741850585360287927310
  says: The pending reward exceeds the reward minter's reserve.
  for: [what, evidence-1, notes]
- id: reward-minter
  call: '0xefe7904b244d0a72dd56ee459fb0f96209aff438'
  fn: reward()(address)
  is: '0x9091b36ff5436fe3ba72f1670b727c5d6fe73bc1'
  says: Rewards delegates payment to this minter.
  for: [notes]
- id: reward-token
  call: '0x9091b36ff5436fe3ba72f1670b727c5d6fe73bc1'
  fn: token()(address)
  is: '0x34769d3e122c93547836addd3eb298035d68f1c3'
  says: The minter pays this ERC20.
  for: [notes]
- id: reward-reserve
  call: '0x34769d3e122c93547836addd3eb298035d68f1c3'
  fn: balanceOf(address)(uint256)
  args: ['0x9091b36ff5436fe3ba72f1670b727c5d6fe73bc1']
  is: 526989854106368927557
  says: This reserve cannot cover LPMatch's pending reward.
  for: [what, evidence-1, notes]
- id: minter-payment
  source: '0x9091b36ff5436fe3ba72f1670b727c5d6fe73bc1'
  file: contracts/RewardsMinter.sol
  lines: [33, 42]
  has: 'token.transfer(_account, _amount);'
  says: The minter pays from a replenishable token balance rather than a fixed allocation.
  for: [what, notes]
- id: reward-claim-path
  source: '0xefe7904b244d0a72dd56ee459fb0f96209aff438'
  file: Rewards.sol
  lines: [63, 75]
  has: 'reward.mint(user, amount);'
  says: Claiming pays the accrued reward through the minter.
  for: [what, notes]
- id: protocol-lp
  call: '0xf3a83153533634a0648907a87f165f4a355db1d2'
  fn: protocolLP()(uint256)
  is: 2758235730461122175796
  says: The positive protocol LP balance selects reward settlement rather than the zero-balance bypass.
  for: [what, evidence-1, notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: "reader-13"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claude, one call per card with the contract's state at the block: LPMatch.sol:176 checks the ECDSA recovery against the stored priceServer, and no 1271 selector exists. setPriceServer (line 144, onlyAdmin) can replace it, and the one admin is a live EOA."
  claims: "673f549ce6a37555add2441c2ac72eaa0a85c513bdf33d07f2db4ecf3e0b90fe"
- who: "skylenet:T-01a25b83-6cf6-70e8-921f-77953ab8ad80, OpenAI GPT"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: LPMatch.sol:176 requires the stored signer's ECDSA recovery; setPriceServer replaces it, and the checked reward deficit is replenishable rather than a permanent closure."
  claims: "8eac24038091cc84336f132f29d4cbf79ccd66d601bb03ed09e11716dcdd25d3"
related: []
---

## What happens

LPMatch's signed liquidity additions fail at reward settlement: its reward reserve is insufficient. Funding the reserve removes that blocker. If reopened after the signer moves to real code, EIP-8151 refuses its signatures; EIP-7702 delegation still works. The admin can replace the signer first.

## Evidence

- [_addLiquidity](https://etherscan.io/address/0xf3a83153533634a0648907a87f165f4a355db1d2#code) settles rewards while protocolLP is positive. It is positive, and settlement reverts with an insufficient reserve.
- [setPriceServer](https://etherscan.io/address/0xf3a83153533634a0648907a87f165f4a355db1d2#code) changes the signer; only a role holder can call it.
- The signer at the block is [0x8355…1032](https://etherscan.io/address/0x83557abedb8dae954e61c26153d9b3c323e61032), an account without code.

## Reviewer notes

### Mechanism

_addLiquidity (contracts/LPMatch.sol, line 161) recovers a signer on line 176 and tests it on line 176 against the signer it keeps in storage (priceServer() returns 0x83557abedb8dae954e61c26153d9b3c323e61032). Neither isValidSignature selector is in the code, so that account is never asked. setPriceServer (contracts/LPMatch.sol, line 144) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- Both addLiquidity and addLiquidityETH enter _addLiquidity, which calls _claim before rewards.deposit. protocolLP2758235730461122175796 selects rewards.claim rather than the zero-balance return. The reward contract's claim from LPMatch reverts. Its pending payment1676741850585360287927310 exceeds minter reserve526989854106368927557. RewardsMinter transfers existing tokens; it can be funded again. Funding removes this blocker, not the whitelist, token-transfer or router requirements of a later liquidity addition.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-09: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: guard review finds reward settlement blocked by an insufficient replenishable reserve.
