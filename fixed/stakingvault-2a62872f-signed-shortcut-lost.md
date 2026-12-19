---
id: stakingvault-2a62872f-signed-shortcut-lost
format: 2
title: Squill vault holders moving to real code lose permit and signed delegation
status: confirmed
severity: INFORMATIONAL
justification: 'Only signed shortcuts are lost: direct calls do the same acts, and the vault has no shares yet.'
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a62872f712845038921d5a0a44daabcd9c2ad89'
  name: StakingVault
  code: verified
  code_url: https://etherscan.io/address/0xe5c008a545206df87f5323f12dbb96282f3aecc1#code
  proxy_of: '0xe5c008a545206df87f5323f12dbb96282f3aecc1'
  copies: 6
  family: c084a58810cc1d5a79d2de57032bba19
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Before an account takes real code, use approve, delegate and delegateOptimistic by direct call instead of
  signatures.
evidence_level: source
checks:
- id: permit
  source: '0xe5c008a545206df87f5323f12dbb96282f3aecc1'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol
  lines:
  - 64
  - 65
  has: if (signer != owner) {
  says: permit recovers the signer with ECDSA and requires it to be the owner
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xe5c008a545206df87f5323f12dbb96282f3aecc1'
  file: node_modules/@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol
  lines:
  - 143
  - 145
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by direct call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: delegate-sig
  source: '0xe5c008a545206df87f5323f12dbb96282f3aecc1'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  lines:
  - 177
  - 184
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the votes of the ECDSA-recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: delegate
  source: '0xe5c008a545206df87f5323f12dbb96282f3aecc1'
  file: node_modules/@openzeppelin/contracts-upgradeable/governance/utils/VotesUpgradeable.sol
  lines:
  - 158
  - 160
  has: _delegate(account, delegatee);
  says: delegate delegates the caller's votes by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: opt-sig
  source: '0xe5c008a545206df87f5323f12dbb96282f3aecc1'
  file: contracts/staking/ERC20OptimisticVotesUpgradeable.sol
  lines:
  - 96
  - 100
  has: _delegateOptimistic(signer, delegatee);
  says: delegateOptimisticBySig delegates the optimistic votes of the ECDSA-recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: opt
  source: '0xe5c008a545206df87f5323f12dbb96282f3aecc1'
  file: contracts/staking/ERC20OptimisticVotesUpgradeable.sol
  lines:
  - 84
  - 85
  has: _delegateOptimistic(_msgSender(), delegatee);
  says: delegateOptimistic delegates the caller's optimistic votes by direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x2a62872f712845038921d5a0a44daabcd9c2ad89'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares exist
  for:
  - evidence-3
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a62872f, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-77, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL: Vote-Locked Squill vault permit/delegateBySig/delegateOptimisticBySig ECDSA
    only, direct approve/delegate/delegateOptimistic remain; supply 0; refuter agrees'
- who: "reader-77"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Squill vault holders moving to real code lose permit and signed delegation: all 7 checks hold on the node; the signer comparison and its remaining path are read from the cited code; no other card cove"
  claims: "2a2bb62e79d028a3d751c003caef41ed18f369e850eaf627718e26b8ac48ae0f"
related: []
---

## What happens

This staking vault lets holders approve spenders and delegate votes by an ECDSA signature or by a direct call. A holder whose account takes real code loses the signed paths only; an EIP-7702 delegation keeps working. No vault shares exist yet.

## Evidence

- [permit](https://etherscan.io/address/0xe5c008a545206df87f5323f12dbb96282f3aecc1#code) accepts only an ECDSA signature that recovers the owner; approve does the same by direct call.
- [delegateBySig and delegateOptimisticBySig](https://etherscan.io/address/0xe5c008a545206df87f5323f12dbb96282f3aecc1#code) recover the signer with ECDSA; delegate and delegateOptimistic act for the caller.
- [The vault](https://etherscan.io/address/0x2a62872f712845038921d5a0a44daabcd9c2ad89#readProxyContract) has no shares in circulation: totalSupply is 0.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of StakingVault (Reserve optimistic-governance staking vault, version 1.1.0, initialized as 'Vote-Locked Squill' over SQUILL). Three signed paths recover with OpenZeppelin ECDSA.recover and no ERC-1271 branch: permit (ERC20PermitUpgradeable lines 47-70, signer must equal owner, then _approve), delegateBySig (VotesUpgradeable lines 166-185) and delegateOptimisticBySig (ERC20OptimisticVotesUpgradeable lines 89-101), both delegating the recovered signer's votes. Their only guards are the deadline/expiry and the signer's nonce; the vault has no pause and no flag on these paths, so they are live. The same acts stay open by direct call: approve (ERC20Upgradeable 143-147), delegate (VotesUpgradeable 158-161), delegateOptimistic (ERC20OptimisticVotesUpgradeable 84-86). totalSupply and totalAssets are 0, so nobody holds shares and no allowance or vote rides on these paths today; deposit is open to anyone (maxDeposit is the uint256 maximum), which is how shares can appear. The single DEFAULT_ADMIN_ROLE member is a proxy contract answering getMinDelay() = 172800 (a timelock); it can upgrade the vault through UUPS to a version the version registry allows (_authorizeUpgrade, StakingVault lines 485-487).

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit, delegateBySig and delegateOptimisticBySig call ECDSA.recover only.
- Ruled out: a pause or flag that closes the signed paths: none in StakingVault or its parents; the only guards are expiry and nonce.
- Ruled out: unused implementation: this address is the initialized proxy (eip712Domain names 'Vote-Locked Squill'); the 5 other copies are not judged here.
- Ruled out: a rated issue that breaks by itself: the dossier lists no replays and no fixed-gas recovery for this code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
