---
id: daitoken-44d4125c-signed-shortcut-lost
format: 2
title: DAI-named token permits stop for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x44d4125c2e724fceb4fb913b83a58d1334fd92c7'
  name: DaiToken
  code: verified
  code_url: https://etherscan.io/address/0x44d4125c2e724fceb4fb913b83a58d1334fd92c7#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe2058cdf7bae2c6ab0a52707252e74bc7ffe09b2'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x44d4125c2e724fceb4fb913b83a58d1334fd92c7'
  file: DaiToken.sol
  lines:
  - 234
  - 236
  has: require(recovered == owner_, "Invalid signature");
  says: permit recovers the signer with ecrecover and requires it to be the owner named in the call before it sets
    the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x44d4125c2e724fceb4fb913b83a58d1334fd92c7'
  file: DaiToken.sol
  lines:
  - 78
  - 81
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x44d4125c2e724fceb4fb913b83a58d1334fd92c7'
  fn: name()(string)
  is: Dai Stablecoin
  says: the token's name is Dai Stablecoin
  for:
  - what
- id: symbol
  call: '0x44d4125c2e724fceb4fb913b83a58d1334fd92c7'
  fn: symbol()(string)
  is: DAI
  says: the token's symbol is DAI
  for:
  - what
- id: owner
  call: '0x44d4125c2e724fceb4fb913b83a58d1334fd92c7'
  fn: owner()(address)
  is: '0xe2058cdf7Bae2C6Ab0A52707252e74bC7FFe09b2'
  says: the owner is 0xe205...09b2
  for:
  - what
  - whose
- id: owner-code
  code: '0xe2058cdf7bae2c6ab0a52707252e74bc7ffe09b2'
  is: empty
  says: the owner's account has no code
  for:
  - notes
- id: supply
  call: '0x44d4125c2e724fceb4fb913b83a58d1334fd92c7'
  fn: totalSupply()(uint256)
  is: '6969696969000000000000000000'
  says: 6,969,696,969 tokens exist
  for:
  - what
  - whose
- id: owner-balance
  call: '0x44d4125c2e724fceb4fb913b83a58d1334fd92c7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xe2058cdf7bae2c6ab0a52707252e74bc7ffe09b2'
  is: '6969696969000000000000000000'
  says: the owner holds the whole supply
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-44d4125c, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DaiToken at 0x44d4125c (verified, not upgradeable, named Dai Stablecoin / DAI). permit (lines
    208-237) recovers the EIP-712 digest with ecrecover and requires recovered == owner_ before _approve; no ERC-1271
    branch. Under EIP-8151 a zero recovery fails the require; a zero owner_ is rejected by _approve. approve (lines
    78-81) does the same act by a direct call. Owner 0xe205...09b2 (an account without code, owner() at block 26438999)
    holds the whole supply of 6,969,696,969 tokens and can mint or airdrop to new holders, so permit is live with
    nothing pausing it. Rated INFORMATIONAL PQ-19 signed-shortcut-lost, impact liveness, whose operator. The refuter
    agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: DaiToken.sol confirms live ECDSA-only permit and surviving direct approve; pinned reads confirm the owner's code and entire supply balance, and no duplicate is filed."
  claims: "228f4133d55abee8d39a9c9e53ff768c283db5da81771838e1afd448f0d7504e"
related: []
---

## What happens

This token, named Dai Stablecoin (DAI), lets a holder approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working. Today the owner's account holds the whole supply.

## Evidence

- [permit](https://etherscan.io/address/0x44d4125c2e724fceb4fb913b83a58d1334fd92c7#code) sets an allowance only when ecrecover returns the owner named in the call; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (DaiToken, lines 208-237) checks the deadline, builds the EIP-712 digest with the owner's nonce, recovers it with ecrecover and requires the recovered address to equal owner_ before it calls _approve. Under EIP-8151 ecrecover returns zero for an owner_ whose account has real code, so the require fails with 'Invalid signature'; a zero owner_ passes the require but _approve rejects the zero address (line 125). approve (lines 78-81) sets the same allowance for msg.sender without a signature, so the act stays open by a direct call. There is no ERC-1271 branch and no pause on permit or approve. At the block totalSupply is 6,969,696,969 DAI (18 decimals) and the owner 0xe205...09b2, an account without code, holds all of it. The owner can mint (lines 177-180) and airdrop (lines 193-206) to other accounts, which would then hold tokens that permit can approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 208-237).
- Ruled out: a rated issue: ecrecover is called with all gas, and no party holds a signature that the token checks later; nothing breaks with nobody migrating.
- Ruled out: a closed path: permit has no flag or pause, and the owner can mint or airdrop tokens to new holders.
- Ruled out: an upgrade path: the scaffold read no proxy slots and no DELEGATECALL opcode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
