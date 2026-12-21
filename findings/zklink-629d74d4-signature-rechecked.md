---
id: zklink-629d74d4-signature-rechecked
format: 2
title: zkLink commits revert if a ChangePubKey owner takes real code
status: candidate
severity: LOW
justification: An applied key change stops commits if its owner takes real code; a live 4-of-7 Safe can upgrade,
  but exodus bars it.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  name: ZkLink
  project: zklink
  code: verified
  code_url: https://etherscan.io/address/0xa8486096c719024d4eb2262a45aac5ca8a256cd6#code
  proxy_of: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  copies: 1
  upgradeable: 'yes'
  admin: '0x5497a04d013f331486c3995ea4ac65a1e285f368'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade the commit so a ChangePubKey owner with real code cannot stop commits, before any priority request
  expires into exodus.
evidence_level: source
checks:
- id: commit-validator
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/Storage.sol
  lines:
  - 173
  - 176
  has: require(validators[msg.sender], "4");
  says: only an address in the validator set passes the commit modifier
  for:
  - what
- id: commit-active
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 307
  - 307
  has: internal active onlyValidator nonReentrant
  says: commits require the validator set and that exodus mode is off
  for:
  - what
- id: active-mod
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/Storage.sol
  lines:
  - 150
  - 153
  has: require(!exodusMode, "0");
  says: functions marked active revert while exodus mode is on
  for:
  - what
- id: commit-order
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  line: 311
  has: require(storedBlockHashes[totalBlocksCommitted] == hashStoredBlockInfo(_lastCommittedBlockData), "f1");
  says: each commit must extend the last committed block
  for:
  - what
- id: statehash
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 517
  - 529
  has: _newBlockData.newStateHash,
  says: the committed block binds its new L2 state hash and pubdata hash
  for:
  - notes
- id: witness-type
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 532
  - 536
  has: if (changePkType == ChangePubkeyType.ECRECOVER)
  says: a witness whose first byte is 0 takes the ECRECOVER path
  for:
  - what
- id: recover
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 544
  - 555
  has: return recoveredAddress == _changePk.owner;
  says: the ECDSA witness must recover to the ChangePubKey owner
  for:
  - evidence-1
  - justification
  - what
- id: ecr
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/zksync/Utils.sol
  line: 45
  has: return ecrecover(_messageHash, signV, signR, signS);
  says: the witness is recovered with the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: k0
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 469
  - 478
  has: require(valid, "k0");
  says: a ChangePubKey with a witness that fails verification reverts the commit
  for:
  - justification
  - what
- id: k1
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 476
  - 478
  has: authFacts[op.owner][op.nonce] == keccak256(abi.encodePacked(op.pubKeyHash))
  says: without a witness the op passes when the owner's stored auth fact matches
  for:
  - action
  - what
- id: setauth
  source: '0x4ac2cc88e7fd255ff603f5dca261724938bee425'
  file: cache/solpp-generated-contracts/ZkLinkPeriphery.sol
  lines:
  - 98
  - 115
  has: authFacts[msg.sender][_nonce] = keccak256(_pubkeyHash);
  says: an owner can authorise a ChangePubKey by its own L1 call
  for:
  - action
  - what
- id: witness-hash
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  line: 429
  has: onchainOperationPubdataHashs[chainId] = Utils.concatHash(onchainOperationPubdataHashs[chainId], opPubData);
  says: only the op pubdata, not the witness, enters the committed hash
  for:
  - action
  - what
- id: create2
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 558
  - 574
  has: return recoveredAddress == _changePk.owner && _changePk.nonce == 0;
  says: the CREATE2 witness computes the owner without a signature
  for:
  - notes
- id: exec
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 580
  - 586
  has: storedBlockHashes[_blockExecuteData.storedBlock.blockNumber],
  says: a block is executed only after it was committed
  for:
  - notes
- id: tx
  tx: '0x3e8a5fa95c3330db5f70d7a1bc0da76d13c573f68c4b215b63bc9a11135bdce3'
  to: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  ok: true
  says: a commit to this proxy succeeded at block 18,124,745
  for:
  - evidence-2
- id: blockcommit
  logs: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  topic: '0x81a92942d0f9c33b897a438384c9c3d88be397776138efa3ba1a4fc8b6268424'
  from: 18124745
  to: 18124745
  count: 1
  has: 000000000000000000000000000000000000000000000000000000000000177c
  says: a BlockCommit event for block 6,012 was emitted at block 18,124,745
  for:
  - evidence-2
- id: committed-before
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: totalBlocksCommitted()(uint32)
  at: 18124744
  is: 6010
  says: 6,010 blocks were committed before block 18,124,745
  for:
  - evidence-2
- id: committed-after
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: totalBlocksCommitted()(uint32)
  at: 18124745
  is: 6012
  says: the commit at block 18,124,745 raised the committed count to 6,012
  for:
  - evidence-2
  - what
- id: committed-now
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: totalBlocksCommitted()(uint32)
  is: 6012
  says: 6,012 blocks are committed at the study block
  for:
  - evidence-2
  - what
- id: executed-now
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: totalBlocksExecuted()(uint32)
  is: 6012
  says: all 6,012 committed blocks are executed at the study block
  for:
  - what
- id: open-requests
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: totalOpenPriorityRequests()(uint64)
  is: 0
  says: no priority request is open at the study block
  for:
  - what
- id: validator-now
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: validators(address)(bool)
  args:
  - '0x9464b23de0f5a8cc3f5c82ccd2aabcfbedaa1467'
  is: true
  says: the validator that sent the last commit is still enabled
  for:
  - evidence-2
- id: exodus-now
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: exodusMode()(bool)
  is: false
  says: exodus mode is off at the study block
  for:
  - evidence-3
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  is: 593454829
  says: the contract holds 593,454,829 wei of ETH
  for:
  - evidence-3
  - what
- id: usdc-balance
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  is: 113
  says: the contract holds 113 raw USDC (0.000113 USDC)
  for:
  - evidence-3
  - what
- id: usdt-balance
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  is: 3
  says: the contract holds 3 raw USDT
  for:
  - what
- id: dai-balance
  call: '0x6b175474e89094c44da98b954eedeac495271d0f'
  fn: balanceOf(address)(uint256)
  args:
  - '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  is: 671934063180
  says: the contract holds 671,934,063,180 raw DAI
  for:
  - what
- id: token-usdc
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: tokens(uint16)(bool,bool,address,uint8,bool)
  args:
  - 18
  is:
  - true
  - true
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  - 6
  - true
  says: USDC is registered and its deposits are paused
  for:
  - what
- id: token-eth
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: tokens(uint16)(bool,bool,address,uint8,bool)
  args:
  - 36
  is:
  - true
  - true
  - '0xeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee'
  - 18
  - true
  says: ETH is registered and its deposits are paused
  for:
  - what
- id: deposit-paused
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: depositETH(bytes32,uint8)()
  args:
  - '0x00000000000000000000000000000000000000000000000000000000000000aa'
  - 0
  reverts_with: '0x08c379a0'
  says: an ETH deposit reverts with Error e4 because the token is paused
  for:
  - what
- id: periphery
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: periphery()(address)
  is: '0x4ac2cc88e7fd255ff603f5dca261724938bee425'
  says: unknown selectors are delegated to this periphery
  for:
  - notes
- id: governor
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: networkGovernor()(address)
  is: '0x374632e7d48b7872d904524fdc5dd4516f42cdff'
  says: the network governor is the 0x3746 Safe
  for:
  - notes
- id: gk-managed
  call: '0x5497a04d013f331486c3995ea4ac65a1e285f368'
  fn: managedContracts(uint256)(address)
  args:
  - 1
  is: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  says: the gatekeeper manages this proxy
  for:
  - action
  - evidence-3
  - what
- id: gk-main
  call: '0x5497a04d013f331486c3995ea4ac65a1e285f368'
  fn: mainContract()(address)
  is: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  says: this proxy's readiness gates every upgrade
  for:
  - what
- id: gk-master
  call: '0x5497a04d013f331486c3995ea4ac65a1e285f368'
  fn: getMaster()(address)
  is: '0x374632e7d48b7872d904524fdc5dd4516f42cdff'
  says: the gatekeeper's master is the 0x3746 Safe
  for:
  - action
  - evidence-3
  - justification
  - what
- id: gk-version
  call: '0x5497a04d013f331486c3995ea4ac65a1e285f368'
  fn: versionId()(uint256)
  is: 2
  says: the gatekeeper has completed two upgrades
  for:
  - notes
- id: gk-status
  call: '0x5497a04d013f331486c3995ea4ac65a1e285f368'
  fn: upgradeStatus()(uint8)
  is: 0
  says: no upgrade is in progress at the study block
  for:
  - notes
- id: gk-start
  source: '0x5497a04d013f331486c3995ea4ac65a1e285f368'
  file: cache/solpp-generated-contracts/zksync/UpgradeGatekeeper.sol
  lines:
  - 57
  - 115
  has: managedContracts[i].upgradeTarget(newTarget, targetsUpgradeParameters[i]);
  says: the gatekeeper's master starts and finishes upgrades after the notice period
  for:
  - action
  - evidence-3
  - justification
  - what
- id: gk-fpu13
  source: '0x5497a04d013f331486c3995ea4ac65a1e285f368'
  file: cache/solpp-generated-contracts/zksync/UpgradeGatekeeper.sol
  line: 101
  has: require(mainContract.isReadyForUpgrade(), "fpu13");
  says: the gatekeeper refuses to finish an upgrade when the main contract is not ready
  for:
  - action
  - evidence-3
  - justification
  - what
- id: notice
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: getNoticePeriod()(uint256)
  is: 3600
  says: an upgrade needs a 3,600-second notice period
  for:
  - action
  - justification
  - what
- id: ready
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: isReadyForUpgrade()(bool)
  is: true
  says: the contract accepts an upgrade at the study block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: ready-src
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 65
  - 67
  has: return !exodusMode;
  says: the contract is ready for upgrade only outside exodus mode
  for:
  - action
  - evidence-3
  - justification
  - what
- id: safe-version
  call: '0x374632e7d48b7872d904524fdc5dd4516f42cdff'
  fn: VERSION()(string)
  is: 1.3.0
  says: the master is a Gnosis Safe 1.3.0
  for:
  - evidence-3
- id: safe-threshold
  call: '0x374632e7d48b7872d904524fdc5dd4516f42cdff'
  fn: getThreshold()(uint256)
  is: 4
  says: the Safe needs 4 of its owners
  for:
  - evidence-3
  - justification
  - what
- id: safe-owners
  call: '0x374632e7d48b7872d904524fdc5dd4516f42cdff'
  fn: getOwners()(address[])
  is:
  - '0xd9ccb94805b882b78e4c8565e67469dde90a110f'
  - '0x503659dca7aba3129b4c098fb23857436aedecd9'
  - '0x67ced4ae20d0702c6b773a70ae3826c1e0de09e9'
  - '0xaa2c80c9346bcef31570791ba0827b03d8a5e594'
  - '0xcc1a2bd1a459be0c7fad3b7f9fa9a6cbbfe9bfa5'
  - '0x522b8df4c9965934654cfebbf20882005c33ce18'
  - '0xd8f26118505417ef6468ac8a2ae1e5117245db92'
  says: the Safe has 7 owners
  for:
  - evidence-3
  - justification
  - what
- id: safe-nonce
  call: '0x374632e7d48b7872d904524fdc5dd4516f42cdff'
  fn: nonce()(uint256)
  is: 17
  says: the Safe has executed 17 transactions
  for:
  - evidence-3
  - justification
  - what
- id: exodus-src
  source: '0x4ac2cc88e7fd255ff603f5dca261724938bee425'
  file: cache/solpp-generated-contracts/ZkLinkPeriphery.sol
  lines:
  - 21
  - 29
  has: exodusMode = true;
  says: exodus mode can be set once the oldest open priority request expires
  for:
  - action
  - justification
  - what
- id: expiry
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/zksync/Config.sol
  lines:
  - 43
  - 44
  has: PRIORITY_EXPIRATION = 216000;
  says: a priority request expires 216,000 blocks after it is made
  for:
  - action
  - justification
  - what
- id: request-exit
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  lines:
  - 142
  - 149
  has: function requestFullExit(uint32 _accountId, uint8 _subAccountId, uint16 _tokenId, bool _mapping) external
    active nonReentrant {
  says: an outside party may add a priority request through a full-exit request
  for:
  - action
  - justification
  - what
- id: request-call
  call: '0x629d74d459f072914f0b2aab9f7232fa36c1baed'
  fn: requestFullExit(uint32,uint8,uint16,bool)()
  args:
  - 2
  - 0
  - 18
  - false
  from: '0x0000000000000000000000000000000000000001'
  is: 0x
  says: a plain account's full-exit request is accepted at the study block
  for:
  - action
  - justification
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 lets only the signer's own code vouch, and a warm signer only lowers the price
  for:
  - evidence-1
  - what
- id: no1271-impl
  selector: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 call
  for:
  - notes
- id: no1271-peri
  selector: '0x4ac2cc88e7fd255ff603f5dca261724938bee425'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the periphery has no ERC-1271 call
  for:
  - notes
- id: team
  source: '0xa8486096c719024d4eb2262a45aac5ca8a256cd6'
  file: cache/solpp-generated-contracts/ZkLink.sol
  line: 17
  has: /// @author zk.link
  says: the verified source names the team zk.link
  for:
  - project
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-629d74d4, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-170, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: zkLink 0x629d74d4: block commits recheck a ChangePubKey owner''s ECDSA witness; real code makes the
    commit revert unless the owner authorises the key by its own L1 call. The rollup is idle and holds dust; a live
    4-of-7 Safe can upgrade it before exodus; LOW liveness. Refuter agreed. Reworded non-public check and reviewer
    notes per lead.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show zkLink's commit rechecks ChangePubKey ECDSA witnesses; real code makes commits revert and the live Safe can upgrade, LOW liveness fits."
  claims: "79d8ecca5d746aaff2986de9d07f514d9c1857607092e2763bfe1f95a5526760"
related: []
---

## What happens

zkLink's validator commits blocks in order, checking a ChangePubKey's ECDSA witness against the L1 owner. If the owner takes real code without authorising the key by its own L1 call, the commit reverts. The rollup is idle, holds dust, and a live Safe can upgrade it before exodus.

## Evidence

- [verifyChangePubkeyECRECOVER](https://etherscan.io/address/0xa8486096c719024d4eb2262a45aac5ca8a256cd6#code) requires the recovered signer to equal the ChangePubKey owner; ecrecover returns nothing once that account has real code.
- A [commit](https://etherscan.io/tx/0x3e8a5fa95c3330db5f70d7a1bc0da76d13c573f68c4b215b63bc9a11135bdce3) to this proxy at block 18,124,745 raised the committed count to 6,012, still 6,012 at the study block; validator 0x9464…1467 is still enabled.
- The [gatekeeper](https://etherscan.io/address/0x5497a04d013f331486c3995ea4ac65a1e285f368#code) can upgrade this proxy on its master's call, a live 4-of-7 Safe, while exodus mode is off; the contract holds 5.93e-10 ETH and 0.000113 USDC.

## Reviewer notes

### Mechanism

commitBlocks/commitCompressedBlocks (ZkLink.sol 182-193) call _commitBlocks (307-334), active, onlyValidator (Storage.sol 173-176); blocks must extend the stored chain (311). checkOnchainOp (458-478): a ChangePubKey with a non-empty witness calls verifyChangePubkey (532-541); type 0 calls verifyChangePubkeyECRECOVER (544-555), where ecrecover (Utils.sol 45, all gas) must return op.owner, else 'k0' reverts (475). An empty witness needs authFacts[op.owner][op.nonce] (477), set only by the owner's setAuthPubkeyHash (periphery 98-115). The L2 applied the change on the witness before the check; if the owner has real code then, ecrecover returns nothing and the commit reverts. The witness is not hashed (429), so the validator can resend without it once the owner sets the auth fact. The last BlockCommit (tx 0x3e8a..., block 18,124,745) carried 15 ChangePubKey ops and raised the count to 6,012. Admin: gatekeeper 0x5497... (managedContracts(1), mainContract=proxy, master Safe 0x3746..., 4/7, nonce 17, v2); upgrade needs notice 3,600s and isReadyForUpgrade = !exodusMode (65-67); an outside party may set exodus after a priority request expires (periphery 21-29, Config 43-44).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271: neither contract has the 0x1626ba7e selector (no1271-impl, no1271-peri).
- Ruled out: CREATE2 witness: type 1 computes the owner without a signature and requires nonce 0 (ZkLink.sol 558-574) (create2).
- Ruled out: Path closed: exodusMode false, last validator enabled, governor and gatekeeper master the same live 4-of-7 Safe (exodus-now, validator-now, governor, safe-nonce).
- Ruled out: Not in use: this proxy committed 6,012 blocks, last BlockCommit at 18,124,745, all executed (tx, blockcommit, committed-now, executed-now).
- Ruled out: Fixed gas: ecrecover is inline with all gas forwarded (Utils.sol 45); nothing fails on activation day (ecr).
- Ruled out: Signed-shortcut notice only: setAuthPubkeyHash is the owner's direct path, but the L2 applied the change on the witness first; it helps only after the owner sets the fact (setauth, k1, witness-hash).
- Ruled out: Owner cannot take the signature back without migrating: no cancel for a ChangePubKey witness (setauth, k1, witness-hash).
- Ruled out: Funds locked or lost: holds 593,454,829 wei ETH, 113 raw USDC, 3 raw USDT, 671,934,063,180 raw DAI; liveness only (eth-balance, usdc-balance, usdt-balance, dai-balance).
- Ruled out: Use of the path: the last commit input decodes with 15 ChangePubKey ops on chain 4, each a 66-byte type-0 witness (tx, blockcommit).

### Questions

- Can a validator commit a block without listing the ChangePubKey in onchainOperations, and would other chains still confirm that sync hash? If so, the validator alone gets past the failure; the rating does not change.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
