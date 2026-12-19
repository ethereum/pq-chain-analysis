---
id: xanv2-cedbea37-signed-shortcut-lost
format: 2
title: Anoma XAN holders whose accounts take real code lose permit and delegateBySig
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks by itself; a holder that moves to real code loses only the signed paths and keeps
  direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcedbea37c8872c4171259cdfd5255cb8923cf8e7'
  name: XanV2
  project: anoma
  code: verified
  code_url: https://etherscan.io/address/0x7dbe85cb696bd0c1499ef8124ca8b65728803a07#code
  proxy_of: '0x7dbe85cb696bd0c1499ef8124ca8b65728803a07'
  copies: 1
  upgradeable: 'yes'
  admin: '0xce935c8a47d4414ef2613d0786d65e1c91ae3149'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Use approve and delegate by direct call instead of permit and delegateBySig once your account runs real
  code.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7dbe85cb696bd0c1499ef8124ca8b65728803a07'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  line: 64
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the approval with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-compare
  source: '0x7dbe85cb696bd0c1499ef8124ca8b65728803a07'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 65
  - 69
  has: _approve(owner, spender, value);
  says: permit reverts unless the signer is the holder, then approves the spender for the holder
  for:
  - evidence-1
  - what
  - whose
- id: ecrecover
  source: '0x7dbe85cb696bd0c1499ef8124ca8b65728803a07'
  file: lib/openzeppelin-contracts-upgradeable/lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 190
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover calls the ecrecover precompile
  for:
  - what
- id: dbs-recover
  source: '0x7dbe85cb696bd0c1499ef8124ca8b65728803a07'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 170
  - 177
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x7dbe85cb696bd0c1499ef8124ca8b65728803a07'
  file: lib/openzeppelin-contracts-upgradeable/contracts/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance with no signature
  for:
  - action
  - justification
  - what
  - whose
- id: delegate
  source: '0x7dbe85cb696bd0c1499ef8124ca8b65728803a07'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 151
  - 153
  has: _delegate(account, delegatee);
  says: delegate moves the caller's votes with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x7dbe85cb696bd0c1499ef8124ca8b65728803a07'
  has: 1626ba7e
  absent: true
  says: the implementation never asks an account through ERC-1271
  for:
  - evidence-1
  - justification
  - what
- id: supply
  call: '0xcedbea37c8872c4171259cdfd5255cb8923cf8e7'
  fn: totalSupply()(uint256)
  is: '10000000000000000000000000000'
  says: the token is live, with a supply of 1e28 units held by its holders
  for:
  - what
  - whose
- id: team
  source: '0x7dbe85cb696bd0c1499ef8124ca8b65728803a07'
  file: src/XanV2.sol
  lines:
  - 24
  - 25
  has: Anoma Foundation
  says: the verified source names the Anoma Foundation as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-cedbea37, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-54, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Read the card and the refuter''s attempts. This proxy is the Anoma XAN token, running XanV2 0x7dbe85cb
    with a live owner: permit and delegateBySig accept only the signer ECDSA.recover returns, with no ERC-1271 selector,
    while approve and delegate act for the caller with no signature. It breaks only if a holder moves its own account
    to code, so the old LOW becomes an INFORMATIONAL migration notice. project anoma rests on the verified source''s
    author line for the token''s own contract. The CoW replay is not cited, since its order is signed by the same
    account. The row was added when the unused XanV2 implementation 0xc2030d64 was removed. The refuter agreed.'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: permit and delegateBySig recover via ECDSA with no ERC-1271 path; direct approve and delegate do the same acts; live token, no duplicates \u2014 PQ-19 fits"
  claims: "f422a3a6fd9b797e5635244bb3ad8447960d2be0b786270adb1c17a5dde6606b"
related: []
---

## What happens

The XAN token accepts ECDSA-signed approvals (permit) and vote delegations (delegateBySig) from its holders. A holder whose account takes real code loses both; direct approve and delegate still work, as does an EIP-7702 delegation.

## Evidence

- [permit](https://etherscan.io/address/0x7dbe85cb696bd0c1499ef8124ca8b65728803a07#code) recovers the signer with ECDSA and requires it to be the owner; no ERC-1271 path.
- [delegateBySig](https://etherscan.io/address/0x7dbe85cb696bd0c1499ef8124ca8b65728803a07#code) delegates the recovered signer's votes; delegate does the same for the caller.

## Reviewer notes

### Mechanism

The proxy runs XanV2 (ERC20Permit, ERC20Votes, Ownable, UUPS). permit (ERC20PermitUpgradeable.sol lines 64-69) recovers the signer with ECDSA.recover, which calls the ecrecover precompile (ECDSA.sol line 190), reverts unless it equals owner, then approves. delegateBySig (VotesUpgradeable.sol lines 170-177) recovers the signer, consumes its nonce and delegates its votes. Under EIP-8151 a holder whose account has real code recovers to nothing, so both revert for it. approve (ERC20Upgradeable.sol lines 143-145) and delegate (VotesUpgradeable.sol lines 151-153) do the same acts for msg.sender with no signature. The token is live: totalSupply is 1e28 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor 0x20c13b0b is in the implementation's runtime code, and the source has no isValidSignature call.
- Ruled out: unused address: this is the proxy users call; its EIP-1967 slot points to 0x7dbe85cb and totalSupply is 1e28 at the block.
- Ruled out: the replay 0x9c96a1f7 from the earlier row: a CoW settlement whose order the same account also signs, so its revert does not show this token's check failed; not cited, evidence stays source.
- Ruled out: a rated issue: ECDSA.recover forwards all gas to the precompile (no fixed gas), and no other party holds a signature that is checked later; a permit not yet used can be replaced by a direct approve.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
