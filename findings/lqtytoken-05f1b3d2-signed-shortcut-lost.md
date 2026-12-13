---
id: lqtytoken-05f1b3d2-signed-shortcut-lost
format: 2
title: LQTY holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Only holders who move their accounts to real code lose permit; a direct approve still works for them.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05f1b3d2c7c90a61da377942a35df94b80537790'
  name: LQTYToken
  code: verified
  code_url: https://etherscan.io/address/0x05f1b3d2c7c90a61da377942a35df94b80537790#code
  copies: 2
  family: a1d78a8b212d9f4c3f14faa661fcab76
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders to approve spenders directly, not by permit, once their accounts take real code.
evidence_level: source
checks:
- id: recover
  source: '0x05f1b3d2c7c90a61da377942a35df94b80537790'
  file: contracts/LQTY/LQTYToken.sol
  line: 257
  has: address recoveredAddress = ecrecover(digest, v, r, s);
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: match
  source: '0x05f1b3d2c7c90a61da377942a35df94b80537790'
  file: contracts/LQTY/LQTYToken.sol
  line: 258
  has: 'require(recoveredAddress == owner, ''LQTY: invalid signature'');'
  says: the recovered address must equal the owner named in the call; there is no other branch
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x05f1b3d2c7c90a61da377942a35df94b80537790'
  file: contracts/LQTY/LQTYToken.sol
  line: 259
  has: _approve(owner, spender, amount);
  says: a valid permit approves a spender over the holder's own tokens
  for:
  - whose
- id: approve
  source: '0x05f1b3d2c7c90a61da377942a35df94b80537790'
  file: contracts/LQTY/LQTYToken.sol
  lines:
  - 192
  - 197
  has: _approve(msg.sender, spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
  - whose
- id: supply
  call: '0x05f1b3d2c7c90a61da377942a35df94b80537790'
  fn: totalSupply()(uint256)
  is: 100000000000000000000000000
  says: the token has a supply of 100 million LQTY at the block
  for:
  - what
- id: start
  call: '0x05f1b3d2c7c90a61da377942a35df94b80537790'
  fn: getDeploymentStartTime()(uint256)
  is: 1617270317
  says: deployed 2021-04-01, so approve's first-year multisig restriction has ended
  for:
  - notes
- id: issued
  call: '0x89c5ead36eca8d7c0840ddd461d406ad637cd35d'
  fn: totalLQTYIssued()(uint256)
  is: 234364490152675424000000
  says: this token's community issuance contract has issued about 234,364 LQTY
  for:
  - notes
- id: issuance-token
  call: '0x89c5ead36eca8d7c0840ddd461d406ad637cd35d'
  fn: lqtyToken()(address)
  is: '0x05f1b3d2c7c90a61da377942a35df94b80537790'
  says: that issuance contract pays out this token
  for:
  - notes
- id: troves
  call: '0x111bf64da957c55601c6d0f9db2eb1aef4ddee23'
  fn: getTroveOwnersCount()(uint256)
  is: 1
  says: the trove manager of this token's system has one open trove
  for:
  - notes
- id: pool
  call: '0xc6b46448d4bf1a2ce0ed841dacfc196532e09d6e'
  fn: getTotalLUSDDeposits()(uint256)
  is: 34160000000000000000
  says: the stability pool of this token's system holds 34.16 LUSD
  for:
  - notes
- id: other-start
  call: '0x6dea81c8171d0ba574754ef6f8b412f2ed88c54d'
  fn: getDeploymentStartTime()(uint256)
  is: 1617611590
  says: the other LQTY deployment started 2021-04-05
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-05f1b3d2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This is Liquity''s earlier LQTY deployment: permit
    has a single ecrecover == owner check with no ERC-1271 path, while approve is the direct path, and nothing can
    upgrade it; the replay on the other LQTY copy passes under EIP-8151 alone and fails only with code at the signer,
    so the old LOW becomes an INFORMATIONAL migration notice. It has no calls in 90 days, but its own system still
    holds a trove, LUSD in its stability pool and 234,364 LQTY issued, so I kept it as an address in use rather
    than a retired copy. The refuter agreed. The other LQTY, 0x6dea81c8..., has no row and is listed on the task
    as a possible row.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit recovers via ecrecover and requires it equal the named owner with no ERC-1271 branch (LQTYToken.sol:257-259), while approve sets msg.sender's allowance directly (192-197): PQ-19 fits"
  claims: "225babebd00493e2de43838fa9ec083aa2f63702a0e4e322307ba6fbb14d6e17"
related: []
---

## What happens

This LQTY token, with a supply of 100 million, lets a holder approve a spender by an ECDSA permit signature or by calling approve. Once a holder's account takes real code, its permit fails; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0x05f1b3d2c7c90a61da377942a35df94b80537790#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x05f1b3d2c7c90a61da377942a35df94b80537790#code) sets the caller's allowance directly, with no signature.

## Reviewer notes

### Mechanism

permit (LQTYToken.sol, lines 239-260) builds the EIP-712 digest, recovers the address with ecrecover (line 257), requires it to equal owner (line 258) and then calls _approve(owner, spender, amount). There is no ERC-1271 branch. approve (lines 192-197) calls _approve(msg.sender, spender, amount); its only extra guard is a first-year restriction on the multisig, which ended: getDeploymentStartTime is 1617270317 (2021-04-01) and the year is 31536000 seconds. The contract has no owner, proxy or upgrade path, so the permit code cannot change.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit has none (lines 239-260).
- Ruled out: a fault without migration: the replay in the dossier is on another LQTY deployment (0x6dea81c8...), not this address, and it succeeds under EIP-8151 alone; it is not cited.
- Ruled out: a retired copy: this deployment (2021-04-01) predates another LQTY deployment at 0x6dea81c8171d0ba574754ef6f8b412f2ed88c54d (deployed 2021-04-05), but its own system still runs at the block: its community issuance has issued 234,364 LQTY, its trove manager has 1 trove and its stability pool holds 34.16 LUSD, so it is treated as in use. The dossier records no calls to it in 90 days.
- Ruled out: the explorer label and project: not set, since nothing read at this address names the team that deployed it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
