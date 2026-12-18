---
id: arbitoken-4ee665d3-signed-shortcut-lost
format: 2
title: ArbiToken holders moving to real code lose permit but keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses permit, and approve still does the same
  by a direct call.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  name: ArbiToken
  code: verified
  code_url: https://etherscan.io/address/0x4ee665d3f2a70497a4d0f7d6b7dc864716353952#code
  copies: 1
  upgradeable: 'no'
  admin: '0xac4a4abf3388a6a4e2d2ef7b87cb3724c8fd4b7f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to call approve instead of signing a permit once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  file: ArbiToken.sol
  line: 146
  has: address signer = ecrecover(digest, v, r, s);
  says: permit recovers the signer of the EIP-712 digest with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  file: ArbiToken.sol
  lines:
  - 147
  - 148
  has: 'require(signer != address(0) && signer == _owner, "ARB: INVALID_SIGNATURE");'
  says: permit reverts unless the recovered address is the holder named in the call, then sets that holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  file: ArbiToken.sol
  lines:
  - 92
  - 93
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deadline
  source: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  file: ArbiToken.sol
  line: 127
  has: 'require(deadline >= block.timestamp, "ARB: PERMIT_CALL_EXPIRED");'
  says: the only time guard on permit is the deadline the caller gives
  for:
  - notes
- id: nonce-guard
  source: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  file: ArbiToken.sol
  line: 139
  has: nonce[_owner]++,
  says: the holder's own nonce is the only counter on permit
  for:
  - notes
- id: trade-guard
  source: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  file: ArbiToken.sol
  line: 174
  has: 'require(canTrade || msg.sender == owner, "ARB: NOT_TRADEABLE");'
  says: canTrade gates transfers, with the owner exempt; permit and approve do not read it
  for:
  - notes
- id: tradeable
  source: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  file: ArbiToken.sol
  lines:
  - 163
  - 164
  has: canTrade = active;
  says: the owner switches canTrade with tradeable
  for:
  - notes
- id: no-1271
  selector: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - evidence-1
  - what
- id: owner
  call: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  fn: owner()(address)
  is: '0xac4a4abf3388a6a4e2d2ef7b87cb3724c8fd4b7f'
  says: the owner at the block is the deployer
  for:
  - notes
- id: owner-code
  code: '0xac4a4abf3388a6a4e2d2ef7b87cb3724c8fd4b7f'
  is: empty
  says: the owner and sole holder is an account with no code
  for:
  - notes
- id: can-trade
  call: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  fn: canTrade()(bool)
  is: true
  says: transfers are open at the block
  for:
  - notes
- id: supply
  call: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000000'
  says: 100,000,000 tokens (18 decimals) exist
  for:
  - evidence-3
  - what
- id: holder
  call: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  fn: balanceOf(address)(uint256)
  args:
  - '0xAC4A4abF3388A6A4E2d2EF7b87CB3724c8Fd4b7F'
  is: '100000000000000000000000000'
  says: the deployer holds the whole supply
  for:
  - evidence-3
  - what
- id: holder-nonce
  call: '0x4ee665d3f2a70497a4d0f7d6b7dc864716353952'
  fn: nonce(address)(uint256)
  args:
  - '0xAC4A4abF3388A6A4E2d2EF7b87CB3724c8Fd4b7F'
  is: 0
  says: the sole holder has never used permit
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
- who: r-4ee665d3, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): ArbiToken''s permit takes only an ECDSA
    signature from the holder; approve sets the same allowance. Live (deadline and nonce only). The refuter agreed;
    the card check accepted.'
- who: "reader-119"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit needs ecrecover == _owner (ArbiToken.sol:146-147), no ERC-1271; approve sets msg.sender's allowance (92-93); node reads match supply, sole holder, owner"
  claims: "79abfc3ffeb8c8bbd65a977c7b41d49305ad4f12b9d4e671e0f6843eb03524b5"
related: []
---

## What happens

ArbiToken sets an allowance by permit when an ECDSA signature recovers the holder named in the call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve does the same by a direct call. At the block one account holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x4ee665d3f2a70497a4d0f7d6b7dc864716353952#code) recovers the signer with ecrecover and requires it to be the holder named in the call; no ERC-1271 call.
- [approve](https://etherscan.io/address/0x4ee665d3f2a70497a4d0f7d6b7dc864716353952#code) sets the caller's own allowance with no signature.
- One [account](https://etherscan.io/address/0x4ee665d3f2a70497a4d0f7d6b7dc864716353952#code) holds all 100,000,000 tokens at the block.

## Reviewer notes

### Mechanism

permit (ArbiToken.sol, lines 126-149) checks the deadline (line 127), builds an EIP-712 digest with the holder's nonce, incremented in place (line 139), recovers it with ecrecover (line 146) and requires a non-zero result equal to _owner (line 147), then sets the allowance (line 148). Nothing on this path reads canTrade, the owner or a pause; the only guards are the caller-given deadline and the holder's own nonce, so the path is live at the block. approve (lines 92-96) and increaseAllowance (lines 98-102) set the same allowance for msg.sender with no signature. canTrade gates transfers only (line 174, owner exempt); the owner switches it with tradeable (lines 163-165). At the block owner() is the deployer, an account with no code, which also holds the whole supply and has never used permit (nonce 0).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the source has no isValidSignature call and neither ERC-1271 selector is in the runtime code.
- Ruled out: a guard that closes permit: only the deadline argument and the holder's nonce sit on the path (lines 127, 139); canTrade (line 174) gates transfers, not approvals, and reads true at the block.
- Ruled out: a proxy or an implementation used elsewhere: the contract has no delegatecall and holds its own balances, set by its constructor (lines 85-87).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
