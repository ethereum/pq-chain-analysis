---
id: nexis-7339003c-signed-shortcut-lost
format: 2
title: Nexis token holders whose accounts take real code lose signed permits
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses signed approvals and delegation; direct calls
  stay.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7339003c79495f346e9b897de13d6c4db955cc14'
  name: Nexis
  code: verified
  code_url: https://etherscan.io/address/0x7339003c79495f346e9b897de13d6c4db955cc14#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve and delegate directly instead of signing.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7339003c79495f346e9b897de13d6c4db955cc14'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 message with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x7339003c79495f346e9b897de13d6c4db955cc14'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 62
  - 66
  has: if (signer != owner) {
  says: permit reverts unless the recovered signer is the owner, then sets the owner's allowance
  for:
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0x7339003c79495f346e9b897de13d6c4db955cc14'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 153
  - 160
  has: _delegate(signer, delegatee);
  says: delegateBySig recovers the signer with ECDSA and delegates that signer's votes
  for:
  - justification
  - what
- id: delegate-direct
  source: '0x7339003c79495f346e9b897de13d6c4db955cc14'
  file: lib/openzeppelin-contracts/contracts/governance/utils/Votes.sol
  lines:
  - 134
  - 137
  has: _delegate(account, delegatee);
  says: delegate lets the caller delegate its own votes with no signature
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0x7339003c79495f346e9b897de13d6c4db955cc14'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 127
  - 130
  has: _approve(owner, spender, value);
  says: approve lets the caller set its own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x7339003c79495f346e9b897de13d6c4db955cc14'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer contract through ERC-1271
  for:
  - what
- id: supply
  call: '0x7339003c79495f346e9b897de13d6c4db955cc14'
  fn: totalSupply()(uint256)
  args: []
  is: '0'
  says: no NZT exists at the block
  for:
  - evidence-2
  - what
- id: minter
  call: '0x7339003c79495f346e9b897de13d6c4db955cc14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x130da62905146858fe6e42c60f41fedcd206939b'
  is: 'true'
  says: the deployer account holds MINTER_ROLE
  for:
  - evidence-2
- id: admin-role
  call: '0x7339003c79495f346e9b897de13d6c4db955cc14'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x130da62905146858fe6e42c60f41fedcd206939b'
  is: 'true'
  says: the deployer account holds DEFAULT_ADMIN_ROLE
  for:
  - evidence-2
- id: deployer-eoa
  code: '0x130da62905146858fe6e42c60f41fedcd206939b'
  is: empty
  says: the role holder is an account without code
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7339003c, the row's refuter
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Nexis, an ERC-20 votes token with ECDSA-only permit and delegateBySig; no token is minted yet and
    a live account can mint. PQ-19, INFORMATIONAL. The refuter agreed without objection.'
- who: "reader-60"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig are ECDSA-only, approve and delegate stay direct; no supply, but a live account holds the minter role: PQ-19."
  claims: "b90312890808d75786ca728821f9c95fada8e3f23d75c9d1c9c680136049ad7e"
related: []
---

## What happens

Nexis (NZT) lets a holder approve a spender or delegate votes by an ECDSA signature, or by calling approve or delegate directly. A holder whose account takes real code loses the signed way and keeps the direct calls; an EIP-7702 delegation keeps working. No NZT has been minted yet.

## Evidence

- [permit](https://etherscan.io/address/0x7339003c79495f346e9b897de13d6c4db955cc14#code) recovers the signer with ECDSA and requires it to be the owner; approve needs no signature.
- [totalSupply](https://etherscan.io/address/0x7339003c79495f346e9b897de13d6c4db955cc14#readContract) is zero; the deployer account holds the minter and admin roles.

## Reviewer notes

### Mechanism

permit (OpenZeppelin ERC20Permit, lines 61-66) recovers the EIP-712 signer with ECDSA.recover, which calls the ecrecover precompile, reverts unless it equals the named owner, then sets the owner's allowance. delegateBySig (Votes, lines 153-160) recovers the signer the same way and delegates the signer's votes. Under EIP-8151 the recovery returns nothing for an account with real code, so both revert for that holder; approve (ERC20, lines 127-130) and delegate (Votes, lines 134-137) act for msg.sender with no signature and stay open. At the block totalSupply is 0 and the deployer EOA 0x130da629... holds DEFAULT_ADMIN_ROLE and MINTER_ROLE, so it can still mint up to the cap of one billion NZT.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with code: the runtime code has no 0x1626ba7e selector, and permit and delegateBySig call ECDSA.recover only.
- Ruled out: a proxy or upgrade: the scaffold read no proxy slots and no upgrade selector; the contract is not upgradeable.
- Ruled out: a signature another party already acted on: a permit or delegation acts once, when it is submitted, and is not rechecked later.
- Ruled out: the lead of one RoleGranted log: the deployment transaction 0xf5af5bbf... emitted two, one for DEFAULT_ADMIN_ROLE and one for MINTER_ROLE, both to 0x130da629...; hasRole confirms both at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-28: reviewed again and rewritten from checks that were re-run.
