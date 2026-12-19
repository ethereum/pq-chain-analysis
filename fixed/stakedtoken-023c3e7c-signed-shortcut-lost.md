---
id: stakedtoken-023c3e7c-signed-shortcut-lost
format: 2
title: sPsyDAO stakers whose accounts take real code lose signed vote delegation
status: confirmed
severity: INFORMATIONAL
justification: A staker loses only the signed way to delegate, and only by moving its account to real code; delegate
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x023c3e7cc97b5d00bc88b47e068d324faffb98be'
  name: StakedToken
  code: verified
  code_url: https://etherscan.io/address/0x450ee6af4d54054c069c2471f08478fe3d0ef313#code
  proxy_of: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  copies: 15
  family: 3d2ccf1b0aef094850feeecae8457e83
  upgradeable: config-only
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 13
impact: liveness
action: Tell stakers that delegateBySig stops once their account takes real code; calling delegate directly keeps
  working.
evidence_level: source
checks:
- id: clone
  bytecode: '0x023c3e7cc97b5d00bc88b47e068d324faffb98be'
  has: 363d3d373d3d3d363d73450ee6af4d54054c069c2471f08478fe3d0ef3135af4
  says: the address is a minimal clone that delegates every call to 0x450ee6af, a target fixed in its code
  for:
  - upgradeable
- id: symbol
  call: '0x023c3e7cc97b5d00bc88b47e068d324faffb98be'
  fn: symbol()(string)
  is: sPsyDAO
  says: the staked token here is sPsyDAO
  for:
  - what
- id: base
  call: '0x023c3e7cc97b5d00bc88b47e068d324faffb98be'
  fn: baseToken()(address)
  is: '0x2196B84EaCe74867b73fb003AfF93C11FcE1D47A'
  says: the staked token is PSY
  for:
  - what
- id: psy-held
  call: '0x2196b84eace74867b73fb003aff93c11fce1d47a'
  fn: balanceOf(address)(uint256)
  args:
  - '0x023c3e7cc97b5d00bc88b47e068d324faffb98be'
  is: '2419484361054479779245783'
  says: the address holds 2,419,484 PSY
  for:
  - what
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x023c3e7cc97b5d00bc88b47e068d324faffb98be'
  is: '0'
  says: the address holds no ETH
  for:
  - notes
- id: admin-role
  call: '0x023c3e7cc97b5d00bc88b47e068d324faffb98be'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xa49807205ce4d355092ef5a8a18f56e8913cf4a201fbe287825b095693c21775'
  - '0xE57a09C3fdFb6bD2B8Ebc46E0FF884876fae60Fd'
  is: 'true'
  says: the Safe 0xe57a09c3 holds ADMIN_ROLE
  for:
  - upgradeable
- id: bysig-src
  source: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 165
  - 184
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes, guarded only by expiry and nonce
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover-src
  source: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  line: 176
  has: address signer = ECDSA.recover(
  says: the signer is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: delegate-src
  source: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  file: lib/openzeppelin-contracts-upgradeable/contracts/governance/utils/VotesUpgradeable.sol
  lines:
  - 157
  - 160
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stake-src
  source: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  file: src/StakedToken.sol
  line: 133
  has: IERC20(baseToken).safeTransferFrom(_msgSender(), address(this), amount);
  says: stake pulls the staker's own PSY
  for:
  - what
  - whose
- id: withdraw-src
  source: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  file: src/StakedToken.sol
  line: 182
  has: IERC20(baseToken).safeTransfer(account, amount);
  says: withdraw pays the lock's owner, the caller
  for:
  - whose
- id: maxweeks-src
  source: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  file: src/StakedToken.sol
  line: 216
  has: function setMaxWeeks(uint8 maxWeeks_) external onlyRole(ADMIN_ROLE)
  says: the admin can raise maxWeeks
  for:
  - upgradeable
- id: unlock-src
  source: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  file: src/StakedToken.sol
  line: 244
  has: function setAdminUnlocked(bool adminUnlocked_) external onlyRole(ADMIN_ROLE)
  says: the admin can unlock early withdrawals
  for:
  - upgradeable
- id: bysig-sel
  selector: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has delegateBySig
  for:
  - action
- id: delegate-sel
  selector: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  fn: delegate(address)
  says: the code has a direct delegate
  for:
  - action
  - evidence-2
- id: no-upgrade
  selector: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgrade function
  for:
  - upgradeable
- id: no-1271
  bytecode: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0x450ee6af4d54054c069c2471f08478fe3d0ef313'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-023c3e7c, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-68, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: sPsyDAO staked token (minimal clone with a fixed target): delegateBySig checks ECDSA only, guarded
    by expiry and nonce, with no ERC-1271 path and no pause; delegate does the same directly. Confirmed INFORMATIONAL
    PQ-19, live. whose users: it holds 2,419,484 PSY that stakers deposit and withdraw. Upgradeable config-only:
    the 3-of-6 Safe can only set maxWeeks and adminUnlocked. The refuter agreed.'
- who: "reader-68"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: delegateBySig (VotesUpgradeable.sol:165-184) recovers with ECDSA, no 1271; delegate (157-160) remains; StakedToken has no pause or guard, so the path is live"
  claims: "1918b1f1b1f03727af576c6090ba9467cbca1392b0a3b735cd35fb7e2f815d62"
related: []
---

## What happens

This sPsyDAO staking contract holds 2,419,484 PSY staked by users and lets a staker delegate its votes by ECDSA signature or by a direct delegate call. The signed path has no pause and is live; a staker whose account takes real code loses it, while an EIP-7702 delegation keeps working.

## Evidence

- [delegateBySig](https://etherscan.io/address/0x450ee6af4d54054c069c2471f08478fe3d0ef313#code) recovers the signer with ECDSA and delegates that signer's votes; it never asks the signer's account.
- [delegate](https://etherscan.io/address/0x450ee6af4d54054c069c2471f08478fe3d0ef313#code) does the same act for the caller, with no signature.

## Reviewer notes

### Mechanism

The address is a minimal clone of StakedToken at 0x450ee6af. delegateBySig (VotesUpgradeable.sol lines 165-184) checks only the expiry, recovers the signer with ECDSA.recover, consumes the signer's nonce and delegates the signer's voting units. delegate (lines 157-160) delegates the caller's units with no signature. StakedToken declares no pause and no other guard on this path, so it is live at the block. Voting units are a staker's staked PSY (stakedAmountOf). stake pulls PSY from the caller (line 133); withdraw pays only the lock's owner (line 182). The admin Safe 0xe57a09c3 holds ADMIN_ROLE and can only raise maxWeeks (line 216) or set adminUnlocked (line 244), which lets stakers withdraw early; no function moves PSY out for the admin. StakedToken imports UUPSUpgradeable but does not inherit it, and the clone's target is fixed in its code, so the code cannot be upgraded.

### Checks

- Header facts: this address alone, at block 26,438,999; 15 addresses run this code.
- Ruled out: an ERC-1271 path: neither isValidSignature selector is in the implementation's runtime code.
- Ruled out: an upgrade path: upgradeToAndCall is absent from the implementation and the clone's target is a constant.
- Ruled out: other assets: Etherscan lists only PSY token transfers to this address and no NFT or ERC-1155 transfers (leads); the address holds no ETH.
- Ruled out: a permit: the code has no permit selector; the staked token has no transfer of its own.
- Ruled out: the 14 other clones of this code: each is its own address with its own state; this card covers this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
