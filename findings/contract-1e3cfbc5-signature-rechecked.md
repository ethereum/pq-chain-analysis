---
id: contract-1e3cfbc5-signature-rechecked
format: 2
title: EdgeSwap rollup commits fail if a user's account takes real code after signing
status: confirmed
severity: LOW
justification: A user who moves to real code voids a key change already put in a block; the team's multisig can
  upgrade the check.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  project: edgeswap
  code: bytecode
  code_url: https://etherscan.io/address/0x1e3cfbc5adfd98a5af70ff551b11140e87452172#code
  proxy_of: '0x266f889aa236a83c019f909e3a63b03e24017122'
  copies: 1
  upgradeable: 'yes'
  admin: '0xbd615d791496235628f2611069b5a944cdacc7f4'
value:
  usd: 796
  whose: users
  basis: held
activity: {}
impact: liveness
action: Upgrade the commit check so that a user whose account takes real code after signing cannot make a block
  commit revert.
evidence_level: source
checks:
- id: recover
  source: '0xcb4c185cc1bc048742d3b6ab760efd2d3592c58f'
  file: cache/solpp-generated-contracts/zkSyncCommitBlock.sol
  line: 458
  has: return recoveredAddress == _changePk.owner && recoveredAddress != address(0);
  says: the ECRECOVER witness counts only when the recovered address is the key change's owner
  for:
  - evidence-1
  - justification
  - what
- id: dreq
  source: '0xcb4c185cc1bc048742d3b6ab760efd2d3592c58f'
  file: cache/solpp-generated-contracts/zkSyncCommitBlock.sol
  lines:
  - 389
  - 394
  has: require(valid, "D");
  says: collectOnchainOps verifies every ChangePubKey op of a committed block and reverts when it fails
  for:
  - evidence-1
  - justification
  - what
- id: validator
  source: '0xcb4c185cc1bc048742d3b6ab760efd2d3592c58f'
  file: cache/solpp-generated-contracts/zkSyncCommitBlock.sol
  lines:
  - 107
  - 113
  has: governance.requireActiveValidator(msg.sender);
  says: only an active validator commits blocks
  for:
  - what
- id: msg
  source: '0xcb4c185cc1bc048742d3b6ab760efd2d3592c58f'
  file: cache/solpp-generated-contracts/zkSyncCommitBlock.sol
  line: 444
  has: '"Register EdgeSwap pubkey:\n\n",'
  says: the signed message names EdgeSwap
  for:
  - project
- id: cbaddr
  call: '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  fn: zkSyncCommitBlockAddress()(address)
  is: '0xcb4c185cc1bc048742d3b6ab760efd2d3592c58f'
  says: the proxy's stored commit module is the verified ZkSyncCommitBlock
  for:
  - what
- id: route
  call: '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  data: '0x4526929800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x08c379a0000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000000016900000000000000000000000000000000000000000000000000000000000000'
  says: commitBlocks through the proxy runs the module's code (its revert reason 'i')
  for:
  - evidence-1
  - what
- id: idle1
  call: '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  fn: totalBlocksCommitted()(uint32)
  is: '1066'
  at: 16843750
  says: 1,066 blocks committed at block 16,843,750
  for:
  - what
- id: idle2
  call: '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  fn: totalBlocksCommitted()(uint32)
  is: '1067'
  at: 16859375
  says: 1,067 blocks committed at block 16,859,375
  for:
  - what
- id: idle3
  call: '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  fn: totalBlocksCommitted()(uint32)
  is: '1067'
  says: still 1,067 blocks committed at the pinned block
  for:
  - what
- id: exodus
  call: '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  fn: exodusMode()(bool)
  is: 'false'
  says: the rollup is not in exodus mode
  for:
  - what
- id: gkmaster
  call: '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  fn: getMaster()(address)
  is: '0xbd615d791496235628f2611069b5a944cdacc7f4'
  says: the proxy's master is the upgrade gatekeeper
  for:
  - action
  - evidence-2
  - justification
- id: managed
  call: '0xbd615d791496235628f2611069b5a944cdacc7f4'
  fn: managedContracts(uint256)(address)
  args:
  - '3'
  is: '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  says: the gatekeeper manages this proxy
  for:
  - action
  - evidence-2
  - justification
- id: safe
  call: '0xbd615d791496235628f2611069b5a944cdacc7f4'
  fn: getMaster()(address)
  is: '0x451c9af4dd0aab323a3d3e3c97bffde443d0b92c'
  says: the gatekeeper's master is a Safe
  for:
  - action
  - evidence-2
  - justification
- id: safethr
  call: '0x451c9af4dd0aab323a3d3e3c97bffde443d0b92c'
  fn: getThreshold()(uint256)
  is: '3'
  says: the Safe needs 3 signatures
  for:
  - action
  - evidence-2
  - justification
- id: notice
  call: '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  fn: getNoticePeriod()(uint256)
  is: '0'
  says: the upgrade notice period is zero
  for:
  - action
  - evidence-2
  - justification
- id: gkup
  source: '0xbd615d791496235628f2611069b5a944cdacc7f4'
  file: cache/solpp-generated-contracts/UpgradeGatekeeper.sol
  line: 115
  has: managedContracts[i].upgradeTarget(newTarget, targetsUpgradeParameters[i]);
  says: finishUpgrade sets new code on each managed proxy
  for:
  - action
  - evidence-2
  - justification
- id: withdraw
  source: '0xcb4c185cc1bc048742d3b6ab760efd2d3592c58f'
  file: cache/solpp-generated-contracts/zkSyncCommitBlock.sol
  lines:
  - 235
  - 260
  has: balance = pendingBalances[packedBalanceKey].balanceToWithdraw;
  says: held tokens are paid out to users from their pending balances
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x1e3cfbc5adfd98a5af70ff551b11140e87452172'
  is: '797256425'
  says: the proxy holds about 797 USDT
  for:
  - whose
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1e3cfbc5, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-172, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: EdgeSwap rollup proxy: commitBlocks re-checks each user''s signed key change by bare ecrecover (verified
    commit module 0xcb4c...), and the whole commit reverts if that user''s account has taken real code, so a user
    who migrates after signing voids the validator''s commit. PQ-15 LOW liveness: the team''s 3-of-4 Safe can upgrade
    at once (notice period 0). Idle since March 2023, holds about 797 USDT. Refuter agreed on 13 attempts; no correction
    by the reader. A user with real code can also no longer register a rollup key by ECRECOVER witness: a possible
    separate notice.'
- who: "reader-172"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: zkSyncCommitBlock.sol:389-394,433-458 recheck the ChangePubKey ecrecover witness in commitBlocks and revert 'D'; the proxy routes there; upgrade path and idle state read on node."
  claims: "8838c06ab57ad2eaabd5e677fdaaa52e408f214d88146858ce9e2f25dbfac3e9"
related: []
---

## What happens

EdgeSwap's rollup checks each user's signed key change again when a validator commits the block holding it, and the whole commit reverts if the signer does not match. A user whose account takes real code after signing makes that commit fail. The rollup has committed no block since block 16,859,375.

## Evidence

- [verifyChangePubkeyECRECOVER](https://repo.sourcify.dev/1/0xcb4c185cC1bC048742D3b6AB760Efd2D3592c58f) compares the recovered signer with the key change's owner; commitBlocks reverts with "D" when they differ.
- The [upgrade gatekeeper](https://repo.sourcify.dev/1/0xbD615D791496235628F2611069b5a944CdACC7f4) can replace this proxy's code; its master is a 3-of-4 Safe and the notice period is zero.

## Reviewer notes

### Mechanism

The proxy delegates to an unverified implementation whose fallback delegates to the stored commit module (zkSyncCommitBlockAddress, verified; a commitBlocks call through the proxy reverts with the module's own reason 'i'). commitBlocks (validator only, line 113) runs commitOneBlock, whose collectOnchainOps reads every ChangePubKey op from the block's public data, requires an eth witness (D0) and requires verifyChangePubkey to pass (D, lines 389-394). The ECRECOVER witness rebuilds the 'Register EdgeSwap pubkey' message and requires ecrecover to return the op's owner (lines 433-458). The operator builds the L2 block, with the user's new key and later transactions signed with it, before it commits; if the owner's account has real code at commit time, the recovery returns nothing, the whole commitBlocks reverts, and the operator must rebuild its pending blocks without that op. Nothing is committed, so no funds move; it is a liveness cost for the operator and the users in those blocks. Fix path: the proxy's master is the UpgradeGatekeeper, whose master is a Safe 1.3.0 with threshold 3 of 4 owners; the notice period is 0, so startUpgrade/finishUpgrade can replace the implementation, which can repoint the commit module. State: totalBlocksCommitted is 1066 at block 16,843,750 and 1067 at 16,859,375 (March 2023) and at the pinned block; all 1067 executed; exodus mode off; no open priority requests.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or on-chain path for owners with code: verifyChangePubkey accepts only ECRECOVER and CREATE2 witnesses and reverts otherwise (lines 418-431), and an eth witness is required (line 392).
- Ruled out: taken back without migrating: once the operator put the signed change in a block, the user has no function that removes it; only migrating makes the check fail.
- Ruled out: the amended EIP-8151 vouch: the commit transaction is sent by a validator, and the signer's code does not run in it, so the signer gains nothing by vouching and the operator cannot vouch for it.
- Ruled out: a separate notice beside this one: a user whose account has real code cannot register a rollup key by ECRECOVER at all (only CREATE2-deployed owners have the other witness); the reader may file it as its own card.
- Ruled out: the implementation 0x266f889aa236a83c019f909e3a63b03e24017122 alone: its fallback reverts with 'zkSyncCommitBlockAddress should be set', so the code is in use only through this proxy.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
