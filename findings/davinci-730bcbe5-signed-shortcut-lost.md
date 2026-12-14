---
id: davinci-730bcbe5-signed-shortcut-lost
format: 2
title: DaVinci token permits stop working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only signed approvals of holders who move to real code stop; approve still works and nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x730bcbe5cdc1a3061dfe700774b7b8dd1d4173db'
  name: DaVinci
  code: verified
  code_url: https://etherscan.io/address/0x730bcbe5cdc1a3061dfe700774b7b8dd1d4173db#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbe95caf714f90475e5abb0943cf3c2dfe245def1'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 15
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x730bcbe5cdc1a3061dfe700774b7b8dd1d4173db'
  file: contracts/404Stuff/ERC404.sol
  line: 417
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover and requires it to equal the owner
  for:
  - action
  - evidence-1
  - justification
  - what
  - whose
- id: approve
  source: '0x730bcbe5cdc1a3061dfe700774b7b8dd1d4173db'
  file: contracts/404Stuff/ERC404.sol
  line: 220
  has: allowance[msg.sender][spender_] = value_;
  says: approve sets the caller's allowance without any signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: name
  call: '0x730bcbe5cdc1a3061dfe700774b7b8dd1d4173db'
  fn: name()(string)
  is: DaVinci
  says: the token's name is DaVinci
  for:
  - what
- id: symbol
  call: '0x730bcbe5cdc1a3061dfe700774b7b8dd1d4173db'
  fn: symbol()(string)
  is: WTF
  says: the token's symbol is WTF
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-730bcbe5, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-79, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: DaVinci token permits stop working for holders whose accounts take real code. A signed shortcut
    (permit, signed relay or vote) that recovers the holder with ECDSA only, with a direct call beside it: PQ-19
    INFORMATIONAL (a migration notice), was LOW. Filed as confirmed. Refuter agreed, reviewer accepted; no corrections.'
- who: "reader-79"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC404.sol:417-440) requires ecrecover == owner_ with no ERC-1271 or pause; erc20Approve (line 220) sets allowance with no signature, as PQ-19 describes."
  claims: "1d2fccbebbe2e103f627e4e7a90fa39fff869bd5e3a55848600f5742387883e4"
related: []
---

## What happens

DaVinci (WTF) is an ERC-20 and ERC-721 hybrid token whose holders can approve a spender by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x730bcbe5cdc1a3061dfe700774b7b8dd1d4173db#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (ERC404.sol, lines 393-445) checks the deadline, builds the EIP-712 digest, recovers it with ecrecover and reverts unless the recovered address equals owner_, then sets the allowance. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that owner. erc20Approve (line 210-220) sets the same allowance for msg.sender with no signature, so the act stays open by a direct call. There is no ERC-1271 branch. permit has no switch or pause besides the deadline.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 393-445).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas and no signature is held by another party.
- Ruled out: holdings of the contract itself were not read; the owner has withdraw and recover functions, so the card makes no claim about what it holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
