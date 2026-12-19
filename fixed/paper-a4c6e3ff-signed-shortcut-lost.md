---
id: paper-a4c6e3ff-signed-shortcut-lost
format: 2
title: PAPER holders whose accounts take real code would lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Dormant with no supply; a holder loses only the signed way, by moving to real code, and direct calls
  still work.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  name: Paper
  project: dopedao
  label: 'Dope Wars: PAPER Token'
  code: verified
  code_url: https://etherscan.io/address/0xa4c6e3ffad29c044259efc153c99df7e97bb9216#code
  copies: 2
  family: 08898d07a4945f3969e9a436b95487c1
  upgradeable: 'no'
  admin: '0xb57ab8767cae33be61ff15167134861865f7d22c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders, before minting PAPER here, that permit and delegateBySig stop once their account takes real
  code.
evidence_level: source
checks:
- id: supply
  call: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  fn: totalSupply()(uint256)
  is: 0
  says: this address has issued no tokens at the block
  for:
  - evidence-2
  - justification
  - what
- id: no-burn
  selector: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  fn: burn(uint256)
  absent: true
  says: the code has no burn function, so a zero supply means nothing was ever minted
  for:
  - what
- id: loot
  call: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  fn: loot()(address)
  is: '0xEf879818335a10Db667810a9B668A8F537389194'
  says: the claims ask this loot address who owns a token
  for:
  - evidence-2
  - what
- id: loot-empty
  code: '0xef879818335a10db667810a9b668a8f537389194'
  is: empty
  says: the loot address has no code, so the claims' calls to it revert
  for:
  - evidence-2
  - what
- id: claim-src
  source: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  file: contracts/Paper.sol
  line: 44
  has: require(_msgSender() == loot.ownerOf(tokenId), "MUST_OWN_TOKEN_ID");
  says: claimById calls the loot address before minting
  for:
  - evidence-2
  - what
- id: mint-src
  source: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  file: contracts/Paper.sol
  lines:
  - 113
  - 115
  has: function mint(address to, uint256 amount) external onlyOwner {
  says: the owner can mint any amount to anyone
  for:
  - action
  - evidence-3
  - what
- id: owner
  call: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  fn: owner()(address)
  is: '0xB57Ab8767CAe33bE61fF15167134861865F7D22C'
  says: the owner is the DopeDAO timelock named in the source
  for:
  - action
  - evidence-3
  - what
- id: timelock-admin
  call: '0xb57ab8767cae33be61ff15167134861865f7d22c'
  fn: admin()(address)
  is: '0xDBd38F7e739709fe5bFaE6cc8eF67C3820830E0C'
  says: the timelock's admin is the DopeDAO governor
  for:
  - evidence-3
  - what
- id: gov-timelock
  call: '0xdbd38f7e739709fe5bfae6cc8ef67c3820830e0c'
  fn: timelock()(address)
  is: '0xB57Ab8767CAe33bE61fF15167134861865F7D22C'
  says: the governor executes through this timelock
  for:
  - evidence-3
- id: gov-name
  call: '0xdbd38f7e739709fe5bfae6cc8ef67c3820830e0c'
  fn: name()(string)
  is: DopeDAO
  says: the governor names itself DopeDAO
  for:
  - evidence-3
  - project
  - what
- id: team-src
  source: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  file: contracts/Paper.sol
  line: 14
  has: '// DopeDAO timelock:'
  says: the verified source names the DopeDAO timelock as the token's owner
  for:
  - project
- id: permit-recover
  source: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 55
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-require
  source: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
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
  source: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  line: 58
  has: _approve(owner, spender, value);
  says: permit approves spending of the holder's own tokens
  for:
  - whose
- id: dbs-recover
  source: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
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
  source: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 131
  has: function approve(address spender, uint256 amount)
  says: a holder can approve by a direct call
  for:
  - justification
  - what
- id: delegate-fn
  source: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Votes.sol'
  lines:
  - 136
  - 137
  has: return _delegate(_msgSender(), delegatee);
  says: a holder can delegate by a direct call
  for:
  - justification
  - what
- id: no-1271
  bytecode: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xa4c6e3ffad29c044259efc153c99df7e97bb9216'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a4c6e3ff-2, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19) for a dormant token. The first author proposed
    removal; its refuter objected that the DopeDAO timelock owns the token and can still mint, so the path is not
    closed for good (rule 7), and the reader sent it back (redo). The second author wrote the card: supply is 0
    and claims revert (the loot address has no code), but once minted, permit and delegateBySig need the holder''s
    ECDSA signature with no ERC-1271 path, while approve and delegate stay open. Project dopedao rests on Paper.sol
    line 14 and the governor''s name(). The old row''s value belongs to the copy in use, 0x7ae1d57b, which has its
    own row. The second refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (draft-ERC20Permit.sol:55-56) and delegateBySig (ERC20Votes.sol:152) use ECDSA with no ERC-1271; approve and delegate remain; supply 0, loot has no code, owner is DopeDAO timelock."
  claims: "8574cbe4c4a08f7d19f11920241cce777db16d48ef89e2725dcc65762744dad6"
related: []
---

## What happens

This PAPER token has no supply and its claims revert, so nobody holds it; its owner, the DopeDAO timelock, can still mint. Once it mints, a holder whose account takes real code loses permit and delegateBySig; approve and delegate keep working, and so does an EIP-7702 delegation.

## Evidence

- [permit and delegateBySig](https://etherscan.io/address/0xa4c6e3ffad29c044259efc153c99df7e97bb9216#code) recover the signer with ECDSA; permit requires it to be the holder, and nothing asks an account with code.
- [The token](https://etherscan.io/address/0xa4c6e3ffad29c044259efc153c99df7e97bb9216#readContract) has a total supply of 0, and its claims call a loot address that has no code.
- [mint](https://etherscan.io/address/0xa4c6e3ffad29c044259efc153c99df7e97bb9216#code) is owner-only; the owner is the DopeDAO timelock, whose admin is the DopeDAO governor.

## Reviewer notes

### Mechanism

permit (draft-ERC20Permit.sol lines 40-59) recovers the signer with ECDSA.recover (line 55) and requires it to equal the owner (line 56) before _approve. delegateBySig (ERC20Votes.sol lines 143-160) recovers the signer (line 152) and delegates that signer's votes. Under EIP-8151 the recovery returns nothing for an account with real code, so OpenZeppelin's ECDSA.recover reverts and both signed paths fail for that holder; approve (ERC20.sol line 131) and delegate (ERC20Votes.sol line 136) by direct call still work. The code holds neither ERC-1271 selector. At the block the token is dormant: totalSupply is 0 and there is no burn, so nothing was ever minted; claimById, claimAllForOwner and claimRangeForOwner (Paper.sol lines 37-89) call loot, an address with no code, so they revert. mint (Paper.sol lines 113-115) is onlyOwner; the owner is the DopeDAO timelock (named in Paper.sol line 14), whose admin() is the governor named DopeDAO, whose timelock() is that timelock. A DAO proposal can mint and reopen both signed paths.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: removal as not in use: the owner is the DopeDAO timelock run by the DopeDAO governor, which can call mint (Paper.sol lines 113-115) at any time, so the path is dormant, not closed.
- Ruled out: a rated issue under the change alone: the study's scan finds no constant gas at the recovery (OpenZeppelin ECDSA.recover calls the ecrecover builtin), and the dossier lists no replays.
- Ruled out: an ERC-1271 path for holders with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: the copy at 0x7ae1d57b58fa6411f32948314badd83583ee0e8c runs the same code and is in use (its loot is the Dope Wars Loot contract, supply 1,421,875,000 PAPER); it is not this card's address and needs its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
