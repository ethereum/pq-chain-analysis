---
id: stakepool-0e58a6ec-signed-shortcut-lost
format: 2
title: Holders whose accounts take real code lose signed approvals and delegation
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the signed way; approve and delegate
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  name: StakePool
  code: verified
  code_url: https://etherscan.io/address/0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a#code
  copies: 1
  admin: '0x54e7032579b327238057c3723a166fbb8705f5ea'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell any future holders that permit and delegateBySig stop once their accounts take real code; approve and
  delegate still work.
evidence_level: source
checks:
- id: inherit
  source: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  file: contracts/stake/StakePool.sol
  has: ERC20PermitUpgradeable,
  says: StakePool is an ERC-20 share token with permit and votes delegation
  lines:
  - 25
  - 32
  for:
  - what
- id: mint
  source: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  file: contracts/stake/StakePool.sol
  has: _mint(_msgSender(), amount);
  says: shares are minted by stake, against the staked tokens
  lines:
  - 268
  - 273
  for:
  - what
- id: permit-recover
  source: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  line: 71
  for:
  - evidence-1
- id: permit-owner
  source: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/draft-ERC20PermitUpgradeable.sol'
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit sets the allowance only when the recovered address is the holder
  lines:
  - 72
  - 74
  for:
  - action
  - evidence-1
  - justification
  - what
- id: dbs-recover
  source: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  has: address signer = ECDSAUpgradeable.recover(
  says: delegateBySig recovers the signer with ECDSA
  line: 148
  for:
  - action
  - evidence-2
  - justification
  - what
- id: dbs-delegate
  source: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  lines:
  - 154
  - 155
  for:
  - evidence-2
- id: approve
  source: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  has: _approve(owner, spender, amount);
  says: approve sets the caller's allowance by a direct call
  lines:
  - 141
  - 145
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate
  source: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20VotesUpgradeable.sol'
  has: _delegate(_msgSender(), delegatee);
  says: delegate moves the caller's votes by a direct call
  lines:
  - 132
  - 134
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecdsa-only
  source: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  has: address signer = ecrecover(hash, v, r, s);
  says: the ECDSA library recovers with the ecrecover precompile
  line: 157
  for:
  - what
- id: initialized
  storage: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: 'Initializable''s version byte is 0: initialize never ran at this address'
  for:
  - what
- id: owner
  call: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set
  for:
  - what
- id: supply
  call: '0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a'
  fn: totalSupply()(uint256)
  is: 0
  says: no pool shares exist
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-0e58a6ec, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: StakePool, a standalone pool never set up (initializer 0, owner 0, no shares): permit and delegateBySig
    ECDSA-only beside approve and delegate, dormant. PQ-19 migration notice, INFORMATIONAL (was LOW). Refuter agreed.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA and must equal the holder; approve and delegate direct; initializer slot, owner and supply all 0 show the dormant state"
  claims: "f124a493eb8719c437304807f8a1714e0618e42208e9644341cc56e454b68a39"
related: []
---

## What happens

This staking pool's shares can be approved and delegated by ECDSA signature (permit, delegateBySig) or by direct call. A holder whose account takes real code loses the signed way; an EIP-7702 delegation still works. The pool was never set up and has no shares, so both signed paths are dormant.

## Evidence

- [permit](https://etherscan.io/address/0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a#code) recovers the signer with ECDSA and requires it to be the holder; approve sets the allowance by a direct call.
- [delegateBySig](https://etherscan.io/address/0x0e58a6ec7e8141a75a9904d3cce69ad29b3db35a#code) delegates the votes of whoever the ECDSA signature recovers; delegate does the same for the caller.

## Reviewer notes

### Mechanism

StakePool inherits ERC20PermitUpgradeable and ERC20VotesUpgradeable and overrides none of permit, delegateBySig, approve or delegate. permit (draft-ERC20PermitUpgradeable.sol 56-75) checks the deadline, recovers the signer with ECDSAUpgradeable.recover, requires it to equal the holder, then approves. delegateBySig (ERC20VotesUpgradeable.sol 139-156) checks expiry, recovers the signer, consumes its nonce and delegates its votes. The direct twins are approve (ERC20Upgradeable.sol 141-145) and delegate (ERC20VotesUpgradeable.sol 132-134). Neither signed function reads a stored flag or pause; they are dormant because no shares exist: shares are minted only by stake, and the pool was never set up (Initializable's version byte, slot 0 offset 0 by the source's layout, is 0; owner() is 0; totalSupply() is 0). Setting the pool up and staking would reopen them.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: removal as unused implementation code: no proxy, clone or copy running this code is on record (dossier copies and dependents empty, scan run_by counts 0), so this standalone address keeps its card.
- Ruled out: an ERC-1271 path: permit and delegateBySig call only ECDSAUpgradeable.recover, which calls ecrecover (ECDSAUpgradeable.sol 157).
- Ruled out: ownership renounced after set-up: the Initializable version byte is 0, so initialize never ran.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
