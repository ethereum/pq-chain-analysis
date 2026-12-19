---
id: pendlesenasy-a36ecca8-signed-shortcut-lost
format: 2
title: SY-sENA permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit; approve by direct call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa36ecca8b7624d224f01cd6649c8afad3da12c3d'
  name: PendleSENASY
  code: verified
  code_url: https://etherscan.io/address/0xa36ecca8b7624d224f01cd6649c8afad3da12c3d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1571
impact: liveness
action: Tell holders to use approve instead of permit before moving an account to real code; an EIP-7702 delegation
  keeps permit.
evidence_level: source
checks:
- id: permit
  source: '0xa36ecca8b7624d224f01cd6649c8afad3da12c3d'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 34
  - 53
  has: function permit(
  says: the token has an EIP-2612 permit function
  for:
  - what
- id: recover
  source: '0xa36ecca8b7624d224f01cd6649c8afad3da12c3d'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 49
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa36ecca8b7624d224f01cd6649c8afad3da12c3d'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner; no other way to accept the signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xa36ecca8b7624d224f01cd6649c8afad3da12c3d'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: deposit
  source: '0xa36ecca8b7624d224f01cd6649c8afad3da12c3d'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 52
  has: _mint(receiver, amountSharesOut);
  says: deposits mint SY shares to the depositor's receiver
  for:
  - whose
- id: held
  call: '0x8be3460a480c80728a8c4d7a5d5303c85ba7b3b9'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa36ecca8b7624d224f01cd6649c8afad3da12c3d'
  is: '9827008828491562798349865'
  says: the token holds 9.83 million sENA
  for:
  - what
  - whose
- id: supply
  call: '0xa36ecca8b7624d224f01cd6649c8afad3da12c3d'
  fn: totalSupply()(uint256)
  is: '9827008828491562798349865'
  says: the SY supply held by users equals the sENA it holds
  for:
  - what
  - whose
- id: unpaused
  call: '0xa36ecca8b7624d224f01cd6649c8afad3da12c3d'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r57-a36ecca8, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-57, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY-sENA (verified): permit requires the ECDSA-recovered signer to be the owner, no ERC-1271
    selector; approve sets the caller''s allowance with no signature and pause does not touch it. Re-rated LOW to
    INFORMATIONAL, PQ-19. whose: users (9.83M sENA held equals its SY supply); value 0 because sENA has no price
    in tools/tokens.json. Refuter agrees.'
- who: "reader-57"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Pendle permit recovers and requires owner, no 1271 selector; approve direct; not paused (paused() false); 9.83M sENA held equals SY supply"
  claims: "b02d8c3fe19ac1f220604ab09ec06e9fef5fd9d5e34a228a9b588aa7a8c61aba"
related: []
---

## What happens

Pendle's SY-sENA token wraps staked ENA and lets a holder approve a spender with an ECDSA-signed permit. Permit accepts only the holder's ECDSA key, so a holder whose account takes real code loses it; an EIP-7702 delegation keeps working. Approve by a direct call still works, so nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0xa36ecca8b7624d224f01cd6649c8afad3da12c3d#code) recovers the signer with ECDSA and requires it to equal the owner; no ERC-1271 path.
- [approve](https://etherscan.io/address/0xa36ecca8b7624d224f01cd6649c8afad3da12c3d#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol, lines 34-53) builds the EIP-712 Permit hash with the owner's nonce, calls OpenZeppelin ECDSA.recover (ECDSA.sol line 139 calls ecrecover), requires signer == owner and then calls _approve(owner, spender, value). Under EIP-8151 ecrecover returns nothing for an owner whose account holds real code, so the check fails for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the allowance of msg.sender directly, so the same act stays open to a holder that sends a call. The token is not paused at the block, and its sENA balance equals its SY supply, so the tokens are users' wrapped sENA.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none, it compares the ECDSA result with owner only (lines 49-50).
- Ruled out: a proxy or unused implementation: the tool reads no proxy and the address is called directly (1,571 transactions in 90 days per the dossier) and holds the wrapped sENA.
- Ruled out: the token being paused: paused() is false at the block.
- Ruled out: a breakage with nobody migrating: the dossier lists no replay for this code, and permit forwards all gas to the recovery through Solidity's ecrecover.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
