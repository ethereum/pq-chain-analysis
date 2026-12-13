---
id: termrepotoken-b599f474-signed-shortcut-lost
format: 2
title: 'Dormant Term repo token: holders whose accounts take real code lose permit'
status: candidate
severity: INFORMATIONAL
justification: No tokens are outstanding at the block; a holder who moves to real code loses only permit, and approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb599f474b36964de0edeae3f791229443f624207'
  name: TermRepoToken
  project: term-finance
  code: verified
  code_url: https://etherscan.io/address/0x68d05b886642aa5401fa152fbe90a1504a0479d6#code
  proxy_of: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  copies: 495
  family: a4a8e60307583f4150e452c6fe802e77
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: team
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: contracts/TermRepoToken.sol
  line: 19
  has: /// @author TermLabs
  says: the verified source of the code that runs here names TermLabs as its author
  for:
  - project
  - what
- id: team-repo
  ref: https://github.com/term-finance/term-finance-contracts/blob/83584dbefcdf9f2b2fa683806f90f7df5c502b52/contracts/TermRepoToken.sol#L21
  says: Term Finance's own repository holds TermRepoToken with the same author line
  for:
  - project
  - what
- id: kind
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: contracts/TermRepoToken.sol
  lines:
  - 20
  - 21
  has: track claims to the aggregate repurchase obligations
  says: the token tracks claims on the repurchase obligations of one Term repo
  for:
  - what
- id: inherit
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: contracts/TermRepoToken.sol
  line: 26
  has: ERC20PermitUpgradeable,
  says: the token inherits OpenZeppelin's permit extension
  for:
  - what
- id: permit-body
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 56
  - 65
  has: 'require(block.timestamp <= deadline, "ERC20Permit: expired deadline");'
  says: permit is defined here; its first condition is the deadline the caller supplies
  for:
  - evidence-1
  - what
- id: recover
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 71
  has: address signer = ECDSAUpgradeable.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 72
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: set
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  line: 74
  has: _approve(owner, spender, value);
  says: permit sets the owner's allowance for the spender once the signer matches
  for:
  - what
- id: ecrecover
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 141
  - 145
  has: function approve(address spender, uint256 amount) public virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: due-field
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: contracts/lib/TermRepoTokenConfig.sol
  lines:
  - 6
  - 7
  has: comes due uint256 redemptionTimestamp;
  says: the first field of config is the time at which the repo comes due
  for:
  - what
- id: servicer-field
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: contracts/lib/TermRepoTokenConfig.sol
  lines:
  - 11
  - 12
  has: paired with this repo token address termRepoServicer;
  says: the third field of config is the servicer paired with this token
  for:
  - what
- id: mint-gate
  source: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  file: contracts/TermRepoToken.sol
  lines:
  - 235
  - 243
  has: whileMintingNotPaused onlyRole(MINTER_ROLE)
  says: minting needs MINTER_ROLE and minting not paused
  for:
  - what
- id: no-1271
  bytecode: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x68d05b886642aa5401fa152fbe90a1504a0479d6'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: supply
  call: '0xb599f474b36964de0edeae3f791229443f624207'
  fn: totalSupply()(uint256)
  is: 0
  says: the token has no supply at this address at the block
  for:
  - justification
  - what
- id: term
  call: '0xb599f474b36964de0edeae3f791229443f624207'
  fn: config()(uint256,address,address,address)
  is:
  - 1732899600
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x41e06930c782b48e0839de00499eb8f274a7e9c3'
  - '0xc18deac80181d310508fb5e8944a381eec2f360e'
  says: the repo came due at 1732899600 (2024-11-29) and its servicer is 0x41e06930c782b48e0839de00499eb8f274a7e9c3
  for:
  - what
- id: time
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block's time is 1794969479 (2026-11-18), after the due time
  for:
  - what
- id: f-paused
  call: '0xb599f474b36964de0edeae3f791229443f624207'
  fn: mintingPaused()(bool)
  is: false
  says: minting is not paused at the block
  for:
  - what
- id: f-minter
  call: '0xb599f474b36964de0edeae3f791229443f624207'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0x41e06930c782b48e0839de00499eb8f274a7e9c3'
  is: true
  says: the paired servicer holds MINTER_ROLE on this token at the block
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-b599f474, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A Term repo token whose permit accepts only an ECDSA signature from the holder; approve by a
    direct call still works. Re-rated from LOW to INFORMATIONAL (PQ-19): only holders who move their own account
    to real code lose permit, a migration notice. The token is dormant at the block (no supply, matured 2024-11-29)
    but minting is unpaused and the paired servicer still holds the minter role, so it can reopen. Fix: holders
    use approve. The refuter agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and matches the owner (recover, match), approve stays direct (approve-body); no supply, minting unpaused, servicer minter"
  claims: "6278f488a7061e886182b282b68c2a02de51a3bba9f722a933d3ef157a0660e3"
related: []
---

## What happens

This Term Finance repo token lets a holder approve a spender by ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; an EIP-7702 delegation still works. Dormant: came due 2024-11-29, no supply; minting is unpaused and the servicer keeps the minter role.

## Evidence

- [permit](https://etherscan.io/address/0x68d05b886642aa5401fa152fbe90a1504a0479d6#code) recovers the signer with ECDSA and requires it to equal the named owner; the code never asks the owner's account.
- [approve](https://etherscan.io/address/0x68d05b886642aa5401fa152fbe90a1504a0479d6#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

This proxy runs 0x68d05b886642aa5401fa152fbe90a1504a0479d6 (TermRepoToken), which inherits OpenZeppelin 4's ERC20PermitUpgradeable (line 26) and overrides neither permit nor approve. permit (ERC20PermitUpgradeable.sol, lines 56-75) checks the deadline (65), uses and increments the owner's nonce (67), recovers the signer with ECDSA (71), requires it to equal the named owner (72) and sets the allowance (74). The recovery is ecrecover with all remaining gas (ECDSAUpgradeable.sol, 139); nothing asks the owner's account. approve (ERC20Upgradeable.sol, 141-145) sets the caller's allowance unsigned. Under EIP-8151 permit reverts for an owner with real code; approve keeps working; an EIP-7702 delegation still recovers. At the block: no supply, repo due 2024-11-29, mintingPaused false, and the config servicer holds MINTER_ROLE, which minting needs (TermRepoToken.sol, 211-253); upgrades need DEVOPS_ROLE (313).

### Checks

- Header facts: this address alone, at block 26,438,999; 495 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the implementation's code; permit has no branch on the owner's code.
- Ruled out: a guard that closes permit: only the caller's deadline, the uncapped nonce and the signer match; TermRepoToken adds no pause or hook to permit, approve or transfers.
- Ruled out: closed for good: totalSupply() is 0 and config() is due at 1732899600, before the block's 1794969479, but mintingPaused() is false and servicer 0x41e06930c782b48e0839de00499eb8f274a7e9c3 holds MINTER_ROLE: dormant, not closed.
- Ruled out: a lock: approve keeps the direct path open.
- Ruled out: another signed function: permit is the only recovery in this source.
- Ruled out: a failure with nobody migrating: the recovery gets all gas; the dossier has no replay or recovery here.
- Ruled out: a signature checked later: permit checks and uses it in the same call.
- Ruled out: 494 other addresses run this code; they are their own rows.

### Questions

- Can anything still mint this token after its due date? Servicer 0x41e06930c782b48e0839de00499eb8f274a7e9c3 holds MINTER_ROLE; who holds its AUCTIONEER and INITIALIZER_ROLE roles and this token's DEVOPS_ROLE at block 26,438,999 needs the RoleGranted and RoleRevoked logs.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
