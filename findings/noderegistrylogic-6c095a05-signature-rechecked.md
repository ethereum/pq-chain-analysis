---
id: noderegistrylogic-6c095a05-signature-rechecked
format: 2
title: Incubed node registry's fraud proof fails once a signer takes real code
status: confirmed
severity: LOW
justification: A signer with real code voids the conviction proof; the admin key can replace the logic after 47
  days, so a fix exists.
category: voided-by-migration
pattern: PQ-15
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  name: NodeRegistryLogic
  project: slockit
  code: verified
  code_url: https://etherscan.io/address/0x6c095a05764a23156efd9d603eada144a9b1af33#code
  copies: 1
  upgradeable: 'yes'
  admin: '0x85ed0e04a1878439cf2159767476beda4aceecf8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Ask the admin key's owners to propose a new logic contract that handles a signer with real code, then activate
  it after 47 days.
evidence_level: source
checks:
- id: team
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: Copyright (C) 2016 - 2018 Slock.it GmbH
  says: the verified source names Slock.it GmbH as the code's author
  line: 7
  for:
  - project
- id: node-signs
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: the signature of the wrong blockhash that the node provided
  says: the node provides the signature of a wrong blockhash
  line: 166
  for:
  - evidence-1
  - what
- id: convict
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: nodeRegistryData.setConvict(_hash, msg.sender);
  says: convict records the hash of the wrong blockhash, caller and signature
  lines:
  - 167
  - 169
  for:
  - what
- id: commit
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryData.sol
  has: convictMapping[_caller][_hash] = block.number;
  says: the data contract stores the commit block for the caller
  lines:
  - 205
  - 206
  for:
  - what
- id: delay
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: require(block.number > convictBlockNumber + 2, "revealConvict still locked");
  says: the reveal must come at least three blocks after the commit
  line: 331
  for:
  - what
- id: recover
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: ecrecover(
  says: revealConvict recovers the signer with ecrecover over the blockhash, block number and registry id
  lines:
  - 332
  - 342
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: _s) == _signer,
  says: the recovered address must equal the named signer or the call reverts
  lines:
  - 341
  - 342
  for:
  - evidence-1
  - justification
  - what
- id: payout
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: nodeRegistryData.adminTransferDeposit(msg.sender, deposit/2);
  says: a matching signature pays the caller half the node's deposit
  line: 363
  for:
  - evidence-2
  - what
- id: stage
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: require(si.stage == uint(Stages.Active) || si.stage == uint(Stages.DepositNotWithdrawn), "wrong stage");
  says: the node must be Active or its deposit locked to be convicted
  line: 344
  for:
  - notes
- id: register
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: require(_signer == signer, "not the correct signature of the signer provided");
  says: registerNodeFor checks the signer's signature in the same call that registers the node
  lines:
  - 236
  - 243
  for:
  - notes
- id: owner-unreg
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: require(si.owner == msg.sender, "not the owner");
  says: only the node owner can unregister its node
  lines:
  - 399
  - 401
  for:
  - notes
- id: return-deposit
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: require(si.owner == msg.sender, "not the owner of the node");
  says: only the owner can withdraw the deposit, after the lock
  lines:
  - 258
  - 263
  for:
  - notes
- id: timeout
  call: '0xac1b824795e1eb1f6e609fe0da9b9af8beaab60f'
  fn: timeout()(uint256)
  is: 3456000
  says: the deposit stays locked for 40 days after unregistering
  for:
  - notes
- id: admin-key
  call: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  fn: adminKey()(address)
  is: '0x85ed0e04a1878439cf2159767476beda4aceecf8'
  says: the admin key that can replace the logic
  for:
  - action
  - admin
  - justification
- id: admin-update
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: updateTimeout = block.timestamp + 47 days;
  says: the admin key alone can set a new pending logic with a 47-day delay
  lines:
  - 153
  - 158
  for:
  - action
  - justification
  - upgradeable
- id: activate
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryLogic.sol
  has: nodeRegistryData.adminSetLogic(pendingNewLogic);
  says: after the timeout activateNewLogic switches the data contract to the new logic
  lines:
  - 118
  - 123
  for:
  - action
  - justification
  - upgradeable
- id: set-logic
  source: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  file: contracts/NodeRegistryData.sol
  has: ownerContract = _newLogic;
  says: the data contract's ownerContract becomes the new logic
  lines:
  - 141
  - 143
  for:
  - action
  - justification
  - upgradeable
- id: owner-contract
  call: '0xac1b824795e1eb1f6e609fe0da9b9af8beaab60f'
  fn: ownerContract()(address)
  is: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  says: this logic contract currently owns the data contract
  for:
  - notes
- id: admin-call
  call: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  fn: adminUpdateLogic(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x85ed0e04a1878439cf2159767476beda4aceecf8'
  is: []
  says: the admin key can call adminUpdateLogic at the block
  for:
  - action
- id: not-admin
  call: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  fn: adminUpdateLogic(address)()
  args:
  - '0x000000000000000000000000000000000000dead'
  from: '0x0000000000000000000000000000000000001234'
  reverts_with: not the admin
  says: a non-admin address cannot propose a new logic
  for:
  - notes
- id: admin-remove
  call: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  fn: adminRemoveNodeFromRegistry(address)()
  args:
  - '0x2e333ec090f1028df0a3c39a918063443be82b2b'
  from: '0x85ed0e04a1878439cf2159767476beda4aceecf8'
  reverts_with: only in 1st year
  says: adminRemoveNodeFromRegistry is expired at the block
  for:
  - notes
- id: safe-owners
  call: '0x85ed0e04a1878439cf2159767476beda4aceecf8'
  fn: getOwners()(address[])
  is:
  - '0xe5e4d79735f0cb8f65cfa2d3d65beda95481aa9b'
  - '0xf68a4703314e9a9cf65be688bd6d9b3b34594ab4'
  - '0x9ddb5b60f7997886ae7832389892f6544749e105'
  says: the admin key is a Safe with three owner accounts
  for:
  - action
- id: safe-threshold
  call: '0x85ed0e04a1878439cf2159767476beda4aceecf8'
  fn: getThreshold()(uint256)
  is: 2
  says: two of the Safe's three owners must sign
  for:
  - action
- id: safe-nonce
  call: '0x85ed0e04a1878439cf2159767476beda4aceecf8'
  fn: nonce()(uint256)
  is: 28
  says: the Safe has executed 28 transactions
  for:
  - notes
- id: data-addr
  call: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  fn: nodeRegistryData()(address)
  is: '0xac1b824795e1eb1f6e609fe0da9b9af8beaab60f'
  says: the data contract this logic writes to
  for:
  - evidence-2
- id: token
  call: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  fn: supportedToken()(address)
  is: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  says: the registry's deposit token is WETH
  for:
  - evidence-2
- id: data-weth
  call: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xac1b824795e1eb1f6e609fe0da9b9af8beaab60f'
  is: '540000000000000000'
  says: the data contract holds 0.54 WETH at the block
  for:
  - evidence-2
- id: total-nodes
  call: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  fn: totalNodes()(uint256)
  is: 20
  says: 20 nodes are registered at the block
  for:
  - evidence-2
- id: node0
  call: '0xac1b824795e1eb1f6e609fe0da9b9af8beaab60f'
  fn: getSignerInformation(address)((uint64,address,uint256,uint256,uint256))
  args:
  - '0x2e333ec090f1028df0a3c39a918063443be82b2b'
  is:
  - 0
  - '0x2e333ec090f1028df0a3c39a918063443be82b2b'
  - 1
  - 0
  - 0
  says: node 0 is Active at the block
  for:
  - notes
- id: signer0-code
  code: '0x2e333ec090f1028df0a3c39a918063443be82b2b'
  is: empty
  says: node 0's signer has empty code at the block
  for:
  - notes
- id: signer-deleg
  code: '0x00a329c0648769a73afac7f9381e08fb43dbea72'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: one registered signer holds an EIP-7702 delegation, which still recovers
  for:
  - notes
- id: no-1271
  bytecode: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - what
- id: eip-amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended EIP-8151 returns no address for an account with real code
  for:
  - evidence-3
  - justification
  - what
- id: no-proxy
  storage: '0x6c095a05764a23156efd9d603eada144a9b1af33'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so this address is not a proxy
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-6c095a05, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-171, the reader who settled the row
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: LOW
  note: 'kept: kept: NodeRegistryLogic (verified source, upgradeable through the 2-of-3 admin Safe 0x85ed...ecf8
    with adminUpdateLogic and activateNewLogic after 47 days): revealConvict recovers the node signer from a signed
    wrong blockhash and compares it with the stored signer; a caller that committed the hash in convict then reveals
    the proof, taking half the node''s deposit. A node signer whose account takes real code makes recovery return
    nothing and the reveal revert, voiding the evidence against it; the caller loses the reward. MEDIUM PQ-15, liveness:
    a live admin can upgrade the logic (after 47 days) so the fix exists. Fix: upgrade to logic that handles a signer
    with real code. Refuter agreed; confirmed (source).'
- who: "reader-171"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: revealConvict re-checks an off-chain node signature after convict committed it, and with real code at the signer ecrecover returns nothing so the conviction reverts; the 47-day adminUpdateLogic/activateNewLogic path and the live 2-of-3 Safe admin are confirmed on the node."
  claims: "4d22132b4f881728c1daace3f10012834ea235ce4f5dbd0712841099f6862067"
related: []
---

## What happens

Node signers sign wrong blockhashes; a caller commits a hash of one in convict, then revealConvict recovers the signer and pays half the deposit if it equals the named signer. With real code at the signer, recovery returns nothing and the reveal reverts; an EIP-7702 delegation still recovers.

## Evidence

- [revealConvict](https://etherscan.io/address/0x6c095a05764a23156efd9d603eada144a9b1af33#code) recovers the signer from the signed wrong blockhash and reverts unless it equals the named node signer.
- The [data contract](https://etherscan.io/address/0xaC1b824795E1EB1F6e609FE0dA9b9af8bEaAb60F) holds 0.54 WETH and 20 registered nodes; a matching signature pays the caller half the node's deposit.
- [EIP-8151](https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md) returns no address for a signer with real code; an EIP-7702 delegation still recovers.

## Reviewer notes

### Mechanism

convict (NodeRegistryLogic.sol lines 167-169) calls setConvict(_hash, msg.sender), storing block.number under convictMapping[msg.sender][_hash] in NodeRegistryData (lines 205-206); _hash = keccak256(wrong blockhash, caller, v, r, s), the signature being the node's on the wrong blockhash it provided (line 166). revealConvict (lines 296-366) requires the stored commit, block.number > convictBlockNumber + 2 (lines 326-331), and ecrecover(keccak256(_blockhash, _blockNumber, registryId), v, r, s) == _signer (lines 332-342). On a match it requires stage Active or DepositNotWithdrawn (line 344) and transfers deposit/2 to msg.sender (line 363). Under EIP-8151 ecrecover returns no address for an account with real code (an EIP-7702 delegation still recovers), so the require fails and the conviction reverts. Update path: adminUpdateLogic (lines 153-161, onlyAdmin) sets pendingNewLogic and updateTimeout = block.timestamp + 47 days; after the timeout activateNewLogic (lines 118-124) calls adminSetLogic(pendingNewLogic), which sets ownerContract (NodeRegistryData.sol lines 141-145). registerNodeFor (lines 210-253) is the only other ecrecover, a same-call check.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a signer with real code: the runtime code has no ERC-1271 selector; revealConvict compares ecrecover's output directly (lines 332-342).
- Ruled out: A fixed gas amount: revealConvict calls ecrecover directly with no gas cap (lines 332-342).
- Ruled out: A signer taking the deposit back without migrating: only the node owner can unregister (lines 399-401), and returnDeposit pays only the owner after the 40-day timeout (lines 258-263); while Active or locked the convictor can still reveal.
- Ruled out: An alternative slashing path: only revealConvict pays a caller; adminRemoveNodeFromRegistry is onlyAdmin and reverts 'only in 1st year' at the block.
- Ruled out: A same-call signature: registerNodeFor calls ecrecover too (lines 236-243), but checks it in the call that registers the node; revealConvict checks a signature made off chain.
- Ruled out: A signer already with real code: node 0 is Active and its signer has empty code; one registered signer holds an EIP-7702 delegation, which still recovers.
- Ruled out: A proxy or delegatecall: the EIP-1967 implementation slot is empty; the upgrade path is adminUpdateLogic, not proxy storage.
- Ruled out: The amended EIP-8151 still returns no address for an account with real code; its lower warm price changes nothing.
- Ruled out: The admin key is live: a 2-of-3 Safe with three owners and nonce 28; adminUpdateLogic from it succeeds, from another address reverts 'not the admin'.
- Ruled out: This address is in use: it is the data contract's ownerContract, and the data contract has 20 nodes.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
