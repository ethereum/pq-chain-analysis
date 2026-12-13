---
id: pool-f80c614b-signed-shortcut-lost
format: 2
title: Grace USDC Pool users whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A user loses only the signed way, and only by moving its account to real code; direct calls still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  name: Pool
  code: verified
  code_url: https://etherscan.io/address/0xf80c614b5f92450d932e4047c6476dfe7a25c850#code
  copies: 4
  family: 465e35ceebf2f32239cd9a96eb3b479b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 8
impact: liveness
action: Tell users who plan to move their accounts to real code to use approve and approveBorrow instead of signed
  permits.
evidence_level: source
checks:
- id: permit
  source: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  file: src/Pool.sol
  lines:
  - 381
  - 382
  has: 'recoveredAddress == owner, ''Pool: INVALID_SIGNATURE'''
  says: permit recovers the signer with ECDSA and requires it to equal the owner
  for:
  - evidence-1
  - justification
  - what
- id: permitborrow
  source: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  file: src/Pool.sol
  lines:
  - 396
  - 398
  has: borrowAllowance[owner][spender] = value;
  says: permitBorrow sets a borrow allowance once the recovered signer equals the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  file: src/Pool.sol
  lines:
  - 259
  - 260
  has: allowance[msg.sender][spender] = shares;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approveborrow
  source: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  file: src/Pool.sol
  lines:
  - 265
  - 266
  has: borrowAllowance[msg.sender][spender] = amount;
  says: approveBorrow sets the caller's own borrow allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no1271
  selector: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks an account through ERC-1271
  for:
  - evidence-1
  - what
- id: no1271legacy
  selector: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks an account through the legacy ERC-1271
  for:
  - evidence-1
  - what
- id: name
  call: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  fn: name()(string)
  is: Grace USDC Pool
  says: the pool's name on chain
  for:
  - what
- id: shares
  source: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  file: src/Pool.sol
  line: 238
  has: balanceOf[recipient] += shares;
  says: deposits are credited as shares to depositors
  for:
  - whose
- id: supply
  call: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  fn: totalSupply()(uint256)
  is: '314916407'
  says: depositors hold shares at the block
  for:
  - whose
- id: held
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  is: '1002'
  says: the pool holds 1,002 base units of USDC
  for:
  - notes
- id: debt
  call: '0xf80c614b5f92450d932e4047c6476dfe7a25c850'
  fn: totalDebt()(uint256)
  is: '314915405'
  says: the pool records 314,915,405 base units of debt
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-f80c614b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Grace USDC Pool: permit and permitBorrow use OpenZeppelin ECDSA.recover against the owner, no
    ERC-1271 path; approve and approveBorrow give the same allowances directly, and the owner can void a pending
    permit with invalidateNonce. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-runs ok; ECDSA-only signed path beside a direct call, a PQ-19 INFORMATIONAL notice"
  claims: "54f3505404fb246bc8466b1bb2c2fa7de01930f6aeda5e84b43001a6ed35f8cc"
related: []
---

## What happens

The Grace USDC Pool lets a user grant a share allowance or a borrow allowance with an ECDSA-signed permit, or with direct approve and approveBorrow calls. A user whose account takes real code can no longer use the permits; an EIP-7702 delegation keeps working.

## Evidence

- [permit and permitBorrow](https://etherscan.io/address/0xf80c614b5f92450d932e4047c6476dfe7a25c850#code) recover the signer with ECDSA and require it to equal the owner; the code never asks the owner's account.
- [approve and approveBorrow](https://etherscan.io/address/0xf80c614b5f92450d932e4047c6476dfe7a25c850#code) set the caller's own allowances without a signature.

## Reviewer notes

### Mechanism

permit (src/Pool.sol, lines 372-385) and permitBorrow (lines 387-400) build an EIP-712 digest, recover the signer with OpenZeppelin ECDSA (lines 381, 396) and require it to equal the named owner (lines 382, 397) before setting allowance or borrowAllowance. approve (lines 259-263) and approveBorrow (lines 265-269) set the caller's own allowances directly; withdraw, redeem and borrow also accept the owner as caller with no allowance (lines 320, 353, 411). Under EIP-8151 the recovery returns no address for an owner with real code, so its permits are refused; a delegated account still recovers. Nothing is locked. At the block the pool holds 1,002 base units of USDC; its depositors' 314,916,407 shares are backed mostly by recorded debt (totalDebt 314,915,405).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the runtime code, and permit and permitBorrow have no such branch.
- Ruled out: another signed function: only permit and permitBorrow recover a signature in the source.
- Ruled out: a rated issue: the recovery goes through the ECDSA library with all gas forwarded, no fixed gas amount, and no signature is checked later on behalf of another party.
- Ruled out: an unused address: totalSupply() is 314,916,407 at the block and the dossier lists 8 transactions in the 90 days before it; 3 other addresses run the same code and are their own rows.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
