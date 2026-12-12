---
id: wrappedvault-04235614-signed-shortcut-lost
format: 2
title: WrappedVault holders whose accounts take real code lose permit approvals
status: confirmed
severity: INFORMATIONAL
justification: Only the signed permit stops for a holder with real code; approve, redeem and withdraw still work
  by direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0423561443894edb98a89b0a3d61997b7bd2bf22'
  name: WrappedVault
  code: verified
  code_url: https://etherscan.io/address/0xd13868133a5a51f78ea3a1a903986daed38fe5b6#code
  proxy_of: '0xd13868133a5a51f78ea3a1a903986daed38fe5b6'
  copies: 9
  family: 24aa207ef54472c6d07aed814815fd93
  upgradeable: 'no'
  admin: '0x35518d5e1fd8105fc325c5c171c329c3b10b254c'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders to grant allowances with a direct approve call once their accounts move to real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0xd13868133a5a51f78ea3a1a903986daed38fe5b6'
  file: src/periphery/InitializableERC20.sol
  lines:
  - 140
  - 142
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: permit sets the allowance only when ECDSA recovers the named holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-deadline
  source: '0xd13868133a5a51f78ea3a1a903986daed38fe5b6'
  file: src/periphery/InitializableERC20.sol
  lines:
  - 112
  - 113
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: the only guard before the recovery is the signature's own deadline
  for:
  - what
- id: permit-selector
  selector: '0xd13868133a5a51f78ea3a1a903986daed38fe5b6'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code the clone runs exposes permit
  for:
  - what
- id: approve
  source: '0xd13868133a5a51f78ea3a1a903986daed38fe5b6'
  file: src/periphery/InitializableERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the same allowance by a direct call from the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: redeem-own
  source: '0xd13868133a5a51f78ea3a1a903986daed38fe5b6'
  file: src/WrappedVault.sol
  lines:
  - 573
  - 583
  has: if (msg.sender != owner) {
  says: redeem burns the holder's shares and pays out the underlying, with an allowance needed only when a spender
    calls
  for:
  - justification
  - what
  - whose
- id: no-1271
  selector: '0xd13868133a5a51f78ea3a1a903986daed38fe5b6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path
  for:
  - evidence-1
  - what
- id: holder-balance
  call: '0x0423561443894edb98a89b0a3d61997b7bd2bf22'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0e27ee92e591d4fb7a6237cba4c7b4b81bbbdca8'
  is: '2342788519905466'
  says: one holder owns every vault share except the 10,000 burned at initialization
  for:
  - evidence-2
  - whose
- id: holder-code
  code: '0x0e27ee92e591d4fb7a6237cba4c7b4b81bbbdca8'
  is: empty
  says: the holder's account has no code at the block
  for:
  - evidence-2
- id: vault-shares
  call: '0x322aa5f5be95644d6c36544b6c5061f072d16df5'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0423561443894edb98a89b0a3d61997b7bd2bf22'
  is: '2342788519905466'
  says: the clone holds the Aave wstETH wrapper shares backing the holder's vault tokens
  for:
  - evidence-2
  - whose
- id: wsteth-zero
  call: '0x7f39c581f595b53c5cb19bd0b3f8da6c935e2ca0'
  fn: balanceOf(address)(uint256)
  args:
  - '0x0423561443894edb98a89b0a3d61997b7bd2bf22'
  is: '0'
  says: the clone holds no wstETH directly
  for:
  - notes
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x0423561443894edb98a89b0a3d61997b7bd2bf22'
  is: '0'
  says: the clone holds no ETH
  for:
  - notes
- id: rewards-empty
  call: '0x0423561443894edb98a89b0a3d61997b7bd2bf22'
  fn: rewards(uint256)(address)
  args:
  - '0'
  reverts: true
  says: no reward token is set, so the owner's reward functions move nothing
  for:
  - notes
- id: owner
  call: '0x0423561443894edb98a89b0a3d61997b7bd2bf22'
  fn: owner()(address)
  is: '0x35518D5E1fD8105FC325c5c171c329c3B10b254c'
  says: the clone's owner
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
- who: r-04235614, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-41, the reader who settled the row (also its author)
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Refiled after #2071: the card is unchanged since its refuter agreed and its card check accepted it
    (pulled from #2090 only for a Blockscout outage).'
- who: "reader-41"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (InitializableERC20.sol:112-142) only checks deadline then ecrecover; approve (68-69) and owner-called redeem/withdraw (WrappedVault.sol:554-586) remain; path live"
  claims: "62e2a729c82327c0c5c81010e6d2db91af2becad594f2803cc129aab7fd45802"
related: []
---

## What happens

This vault token grants allowances by an ECDSA-signed permit, open with only a deadline check, or by a direct approve call. A holder whose account takes real code loses permit and keeps approve, redeem and withdraw; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0xd13868133a5a51f78ea3a1a903986daed38fe5b6#code) sets the allowance only when ECDSA recovers the holder; approve sets it by a direct call.
- [This clone](https://etherscan.io/address/0x0423561443894edb98a89b0a3d61997b7bd2bf22#code) holds wrapped Aave wstETH vault shares for its one holder, whose account has no code.

## Reviewer notes

### Mechanism

The address is an EIP-1167 clone of WrappedVault, initialized with name "Supply wstETH into AAVE" and symbol ROY-1. permit (InitializableERC20.sol, lines 112-146) checks only the deadline, recovers the signer with ecrecover, requires it to equal owner and sets allowance[owner][spender]; WrappedVault does not override it and has no pause. The allowance feeds transferFrom and the spender branch of withdraw and redeem (WrappedVault.sol, lines 554-586). approve (lines 68-74) sets the same allowance from msg.sender, and a holder calling redeem or withdraw itself needs no allowance. No setter can switch permit off. Under EIP-8151 ecrecover returns nothing for a holder with real code, so its permit reverts with INVALID_SIGNER; an EIP-7702 delegation still recovers. ecrecover is called through Solidity's precompile call, which forwards all remaining gas.

### Checks

- Header facts: this address alone, at block 26,438,999; 9 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: the implementation has no isValidSignature selector and permit has no code-size branch.
- Ruled out: an unused implementation: this address is a clone with its own state (totalSupply 2342788519915466, of which 2342788519905466 belongs to holder 0x0e27ee92e591d4fb7a6237cba4c7b4b81bbbdca8 and 10000 to the zero address).
- Ruled out: a holder already broken: the one holder has no code at the block (nonce 75).
- Ruled out: an owner sweep of the deposits: the owner (0x35518d5e1fd8105fc325c5c171c329c3b10b254c) functions that move tokens (refundRewardsInterval, ownerClaim, claimFees) act on reward tokens only, and the rewards list is empty at the block (rewards(0) reverts).
- Ruled out: a rated issue that breaks by itself: no fixed gas amount; the recovery forwards all gas.
- Ruled out: assets held: ETH 0 and wstETH 0; the clone holds 2342788519905466 shares of the Aave wrapper 0x322aa5f5be95644d6c36544b6c5061f072d16df5, which the tool does not price.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
