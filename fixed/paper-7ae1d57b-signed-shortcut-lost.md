---
id: paper-7ae1d57b-signed-shortcut-lost
format: 2
title: PAPER holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, by moving to real code; approve and delegate by direct call still
  work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  name: Paper
  project: dopedao
  code: verified
  code_url: https://etherscan.io/address/0x7ae1d57b58fa6411f32948314badd83583ee0e8c#code
  copies: 1
  upgradeable: 'no'
  admin: none
value:
  usd: 7493
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell PAPER holders to use approve and delegate, not permit or delegateBySig, once their account takes real
  code.
evidence_level: source
checks:
- id: supply
  call: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  fn: totalSupply()(uint256)
  is: '1421875000000000000000000000'
  says: the token has issued 1,421,875,000 PAPER at the block
  for:
  - evidence-2
  - what
- id: loot
  call: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  fn: loot()(address)
  is: '0x8707276DF042E89669d69A177d3DA7dC78bd8723'
  says: claims are made for tokens of this loot contract
  for:
  - evidence-2
  - what
- id: loot-name
  call: '0x8707276df042e89669d69a177d3da7dc78bd8723'
  fn: name()(string)
  is: DOPE
  says: the loot contract is the Dope Wars Loot NFT, named DOPE
  for:
  - evidence-2
  - what
- id: owner
  call: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the owner is the zero address, so owner-only functions cannot be called
  for:
  - admin
  - evidence-2
- id: timelock
  call: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  fn: timelock()(address)
  is: '0xB57Ab8767CAe33bE61fF15167134861865F7D22C'
  says: the token names the DopeDAO timelock
  for:
  - project
- id: timelock-admin
  call: '0xb57ab8767cae33be61ff15167134861865f7d22c'
  fn: admin()(address)
  is: '0xDBd38F7e739709fe5bFaE6cc8eF67C3820830E0C'
  says: the timelock's admin is the DopeDAO governor
  for:
  - project
- id: gov-name
  call: '0xdbd38f7e739709fe5bfae6cc8ef67c3820830e0c'
  fn: name()(string)
  is: DopeDAO
  says: the governor names itself DopeDAO
  for:
  - project
- id: team-src
  source: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  file: contracts/Paper.sol
  line: 14
  has: '// DopeDAO timelock:'
  says: the verified source names the DopeDAO timelock
  for:
  - project
- id: permit-recover
  source: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-require
  source: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 56
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit requires the recovered signer to be the holder
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 58
  has: _approve(owner, spender, value);
  says: permit approves spending of the holder's own tokens
  for:
  - whose
- id: dbs-recover
  source: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 152
  - 159
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve-fn
  source: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 131
  has: function approve(address spender, uint256 amount)
  says: a holder can approve by a direct call
  for:
  - action
  - justification
  - what
- id: delegate-fn
  source: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 136
  - 137
  has: return _delegate(_msgSender(), delegatee);
  says: a holder can delegate by a direct call
  for:
  - action
  - justification
  - what
- id: no-1271
  bytecode: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x7ae1d57b58fa6411f32948314badd83583ee0e8c'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-7ae1d57b, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The PAPER token in use (1,421,875,000 issued;
    loot is Dope Wars Loot) accepts permit and delegateBySig only with the holder''s ECDSA signature, with no ERC-1271
    path; approve and delegate stay open. Unlike 0xa4c6e3ff, its owner is the zero address, so admin is none and
    nobody can mint or change settings. Project dopedao rests on Paper.sol line 14, timelock() and the governor''s
    name(). The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20Permit.sol:55-58) and delegateBySig (ERC20Votes.sol:152) use ECDSA.recover with no ERC-1271; approve and delegate remain as direct calls"
  claims: "63c3acec7b41fb2ee541c9692211f7ff39af6f825356eacf9bff02fcfbfcc6df"
related: []
---

## What happens

PAPER, the Dope Wars token with 1.42 billion issued, lets a holder approve by permit and delegate votes by delegateBySig, both checked with an ECDSA signature. A holder whose account takes real code loses both; approve and delegate keep working, and so does an EIP-7702 delegation.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0x7ae1d57b58fa6411f32948314badd83583ee0e8c#code) recover the signer with ECDSA; permit requires it to be the holder, and nothing asks an account with code.
- [The token](https://etherscan.io/address/0x7ae1d57b58fa6411f32948314badd83583ee0e8c#readContract) has issued 1,421,875,000 PAPER, its loot is Dope Wars Loot, and its owner is the zero address.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol lines 40-59) recovers the signer with OpenZeppelin ECDSA.recover (line 55), requires it to equal the owner (line 56) and approves (line 58). delegateBySig (ERC20Votes.sol lines 143-160) recovers the signer (line 152) and delegates that signer's votes. Under EIP-8151 ecrecover returns nothing for an account with real code, so ECDSA.recover reverts and both signed paths fail for that holder; approve (ERC20.sol line 131) and delegate (ERC20Votes.sol lines 136-137) by direct call still work. The code holds neither ERC-1271 selector. The token is not a proxy; owner() is the zero address at the block, so mint and snapshot (onlyOwner) can no longer be called and nobody can change the code or its settings. totalSupply is 1,421,875,000 PAPER; loot() is the Dope Wars Loot contract (name DOPE). The source names the DopeDAO timelock, whose admin is the governor named DopeDAO.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the runtime code.
- Ruled out: a rated issue under the change alone: the recovery goes through the ecrecover builtin with all gas forwarded (ECDSA.sol line 170), no constant gas amount; the dossier lists no replays.
- Ruled out: a closed path: the supply is 1.42 billion PAPER held by users, so permit and delegateBySig are live for holders.
- Ruled out: an owner fix: owner() is the zero address, so no setting or upgrade exists; holders keep the direct calls.
- Ruled out: the unused deployment 0xa4c6e3ffad29c044259efc153c99df7e97bb9216 has its own card; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
