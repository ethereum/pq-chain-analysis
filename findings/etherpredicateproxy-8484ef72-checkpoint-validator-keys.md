---
id: etherpredicateproxy-8484ef72-checkpoint-validator-keys
format: 2
title: 'Polygon''s ether bridge pays exits signed by keys a quantum computer could forge'
status: confirmed
severity: MEDIUM
justification: "Forged checkpoints or five forged Safe keys drain the ether; the fix is an upgrade and new keys for the Safe."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-10
block: 26598000
contract:
  address: "0x8484ef722627bf18ca5ae6bcf031c23e6e922b30"
  name: "EtherPredicateProxy"
  project: polygon
  label:
  code: verified
  code_url: https://etherscan.io/address/0x8484ef722627bf18ca5ae6bcf031c23e6e922b30#code
  proxy_of: '0xeb185ed8f664d105903ef434e5becd214a8ac874'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
value:
  usd: 123453875
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Upgrade checkpoints to post-quantum signatures with new validator keys, and give the admin Safe owners that can't be forged."
evidence_level: source
checks:
- id: impl
  call: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  fn: implementation()(address)
  is: '0xeb185ed8f664d105903ef434e5becd214a8ac874'
  says: the proxy runs the predicate at 0xeb18
  for:
  - proxy_of
- id: owner
  call: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  fn: proxyOwner()(address)
  is: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  says: the proxy's owner is Polygon's Timelock
  for:
  - upgradeable
  - admin
  - action
  - justification
  - evidence-3
- id: upgrade
  source: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  file: EtherPredicateProxy.sol
  line: 122
  has: function updateImplementation(address _newProxyTo) public onlyProxyOwner {
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
  - action
  - justification
- id: sm-ecdsa
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 546
  has: address signer = ECVerify.ecrecovery(voteHash, sigs[i]);
  says: each checkpoint signature is recovered with ECDSA
  for:
  - what
  - evidence-1
  - justification
- id: sm-quorum
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 766
  has: require(signedStakePower >= currentTotalStake.mul(2).div(3).add(1), "2/3+1 non-majority!");
  says: the signers must hold two thirds of the stake plus one
  for:
  - what
  - evidence-1
- id: rc-call
  source: '0x536c55cfe4892e581806e10b38dfe8083551bd03'
  file: RootChain.sol
  lines:
  - 869
  - 870
  has: uint256 _reward = stakeManager.checkSignatures(
  says: RootChain stores a checkpoint only after the stake manager checks its signatures
  for:
  - what
  - evidence-1
- id: rotate
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 501
  has: function updateSigner(uint256 validatorId, bytes memory signerPubkey) public onlyStaker(validatorId) {
  says: validators rotate only to another secp256k1 public key
  for:
  - action
  - notes
- id: polygon
  ref: https://github.com/maticnetwork/static/blob/0a240ed4b4bc642f7c6ef18a35d8a7153c0d9cac/network/mainnet/v1/index.json
  says: Polygon's own deployment file lists this address and the checkpoint contracts
  for:
  - project

- id: manager
  call: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  is: 'true'
  says: the RootChainManager proxy holds the role that may call exitTokens
  for:
  - what
  - evidence-2
- id: managers
  call: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: '1'
  says: no other address holds that role
  for:
  - what
- id: pay
  source: '0xeb185ed8f664d105903ef434e5becd214a8ac874'
  file: EtherPredicate.sol
  line: 97
  has: '(bool success, /* bytes memory data */) = withdrawer.call{value: logRLPList[2].toUint()}("");'
  says: exitTokens sends the ether amount in the proven burn log to the withdrawer
  for:
  - what
  - evidence-2
  - whose
- id: exit
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: RootChainManager.sol
  line: 418
  has: _checkBlockMembershipInCheckpoint(
  says: RootChainManager.exit proves the burn's block into a checkpoint before it calls the predicate
  for:
  - what
  - evidence-2
- id: headers
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: RootChainManager.sol
  line: 507
  has: ') = _checkpointManager.headerBlocks(headerNumber);'
  says: the checkpoint roots come from the checkpoint manager
  for:
  - what
- id: cpm
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: checkpointManagerAddress()(address)
  is: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  says: that checkpoint manager is Polygon's RootChain proxy
  for:
  - what
  - evidence-1
- id: rc-impl
  call: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  fn: implementation()(address)
  is: '0x536c55cfe4892e581806e10b38dfe8083551bd03'
  says: the RootChain proxy runs the RootChain code whose lines the rc-call check cites
  for:
  - what
  - evidence-1
- id: rc-registry
  storage: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  slot: '0x6'
  is: '0x00000000000000000000000033a02e6cc863d393d6bf231b697b82f6e499ca71'
  says: RootChain reads its stake manager from Polygon's registry
  for:
  - what
  - evidence-1
- id: sm-reg
  call: '0x33a02e6cc863d393d6bf231b697b82f6e499ca71'
  fn: getStakeManagerAddress()(address)
  is: '0x5e3ef299fddf15eaa0432e6e66473ace8c13d908'
  says: the registry names the stake manager proxy that checks checkpoint signatures
  for:
  - what
  - evidence-1
- id: sm-impl
  call: '0x5e3ef299fddf15eaa0432e6e66473ace8c13d908'
  fn: implementation()(address)
  is: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  says: the stake manager proxy runs the code whose lines sm-ecdsa and sm-quorum cite
  for:
  - what
  - evidence-1
- id: mindelay
  call: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  fn: getMinDelay()(uint256)
  is: '0'
  says: the Timelock has no minimum delay
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: proposer
  call: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xfa7d2a996ac6350f4b56c043112da0366a59b74c'
  is: 'true'
  says: Safe 0xfa7d…b74c holds the Timelock's proposer role
  for:
  - what
  - justification
  - evidence-3
  - notes
  - action
- id: threshold
  call: '0xfa7d2a996ac6350f4b56c043112da0366a59b74c'
  fn: getThreshold()(uint256)
  is: '5'
  says: the Safe needs 5 of its 9 owners
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: live
  tx: '0x0a5b24c94d3c8080c713833ce130c44f402a585ab78154f48de8aae7f9d4d12e'
  to: '0xfa7d2a996ac6350f4b56c043112da0366a59b74c'
  ok: true
  says: the Safe executed a Timelock call at block 26532440, so the party that can fix is live
  for:
  - notes
  - action
- id: registered
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: typeToPredicate(bytes32)(address)
  args:
  - '0xa234e09165f88967a714e2a476288e4c6d88b4b69fe7c300a03190b858990bfc'
  is: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  says: RootChainManager routes ether exits to this predicate
  for:
  - what
  - evidence-2
- id: admin-role
  call: '0x8484ef722627bf18ca5ae6bcf031c23e6e922b30'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xfa7d2a996ac6350f4b56c043112da0366a59b74c'
  says: the Timelock's proposer Safe also holds this predicate's admin role directly
  for:
  - what
  - justification
  - evidence-3
  - notes
- id: safe-grants
  call: "0x8484ef722627bf18ca5ae6bcf031c23e6e922b30"
  from: "0xfa7d2a996ac6350f4b56c043112da0366a59b74c"
  data: "0x2f2ff15d241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b0800000000000000000000000000000000000000000000000000000000000a77ac"
  is: "0x"
  says: "the 5-of-9 Safe gives any account the role that may call exitTokens, in one call"
  for: [what, justification, action, evidence-3, notes]
- id: stranger-grants
  call: "0x8484ef722627bf18ca5ae6bcf031c23e6e922b30"
  from: "0x00000000000000000000000000000000000a77ac"
  data: "0x2f2ff15d241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b0800000000000000000000000000000000000000000000000000000000000a77ac"
  reverts_with: "AccessControl: sender must be an admin to grant"
  says: "an account without the admin role can't give it"
  for: [evidence-3, notes]
- id: timelock-grants
  call: "0x8484ef722627bf18ca5ae6bcf031c23e6e922b30"
  from: "0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef"
  data: "0x2f2ff15d241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b0800000000000000000000000000000000000000000000000000000000000a77ac"
  reverts_with: "AccessControl: sender must be an admin to grant"
  says: "nor can the Timelock: it isn't on the path of this role"
  for: [evidence-3, notes]
- id: role-pays
  call: "0x8484ef722627bf18ca5ae6bcf031c23e6e922b30"
  from: "0x00000000000000000000000000000000000a77ac"
  data: "0x8274664f00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000009df89b94eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeef863a0ddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3efa000000000000000000000000000000000000000000000000000000000000a77aca00000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000119c458bb08568f6c7dc000000"
  override:
    "0x8484ef722627bf18ca5ae6bcf031c23e6e922b30":
      stateDiff:
        "0x52ec6572a413c5c000efa1a5791d5a1fb33048a05462bfc414af21587e6f3636": "0x0000000000000000000000000000000000000000000000000000000000000001"
  is: "0x"
  says: "with that role set for a test account, one exitTokens call with a made-up burn log pays it all 83,162 ETH it holds"
  for: [what, justification, evidence-3, notes]
- id: no-role
  call: "0x8484ef722627bf18ca5ae6bcf031c23e6e922b30"
  from: "0x00000000000000000000000000000000000a77ac"
  data: "0x8274664f00000000000000000000000000000000000000000000000000000000000a77ac000000000000000000000000eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee0000000000000000000000000000000000000000000000000000000000000060000000000000000000000000000000000000000000000000000000000000009df89b94eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeeef863a0ddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3efa000000000000000000000000000000000000000000000000000000000000a77aca00000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000119c458bb08568f6c7dc000000"
  reverts_with: "EtherPredicate: INSUFFICIENT_PERMISSIONS"
  says: "without the role the same call is refused"
  for: [what, evidence-3]
- id: one-admin
  call: "0x8484ef722627bf18ca5ae6bcf031c23e6e922b30"
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ["0x0000000000000000000000000000000000000000000000000000000000000000"]
  is: "1"
  says: "the Safe is the only account with the admin role"
  for: [evidence-3, notes]
- id: safe-executes
  call: "0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef"
  fn: hasRole(bytes32,address)(bool)
  args: ["0xd8aa0f3194971a2a116679f7c2090f6939c8d4e01a2a8d7e41d55e5351469e63", "0xfa7d2a996ac6350f4b56c043112da0366a59b74c"]
  is: "true"
  says: "the same Safe executes what it schedules on the Timelock"
  for: [justification, evidence-3, notes]
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257ba-645f, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: exit, headers, cpm, manager and pay show exits proven into checkpoints that sm-ecdsa and sm-quorum accept pay out ether; owner and upgrade back the fix"
  claims: "b7f9ed95f11729540089bb89d7edd0abd998fcd8089279ccb5a84eff5b9cbafa"
- who: "fradamt-agent:01a25d0c-defe, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 23 checks pass: exit and headers prove burns into RootChain checkpoints, which sm-ecdsa and sm-quorum accept on 2/3 ECDSA stake; pay sends ether; owner and upgrade back the Timelock fix"
  claims: "dc2e58c31bfb58c9967eea4685b6e11e7e6e265361de1139c9b2b77c58dca48f"
- who: "CPerezz:census-01a28342-ConfirmA, Claude"
  date: 2026-12-30
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Safe grants the exit role (stranger and Timelock refused); a role holder is paid 83,162.9 ETH, the whole balance, on a made-up log; without it refused. Timelock delay 0, Safe executes. MEDIUM fits."
  claims: "028daa8ce578dee7d51f70d588eb0994483c4562cae2f930098bbc0af6de517e"
related: [stakemanagerproxy-5e3ef299-checkpoint-validator-keys, erc20predicateproxy-40ec5b33-checkpoint-validator-keys, safe-fa7d2a99-admin-owner-keys]
---

## What happens

This bridge holds ether for Polygon PoS users. It pays on checkpoints that validators sign with ECDSA, and its admin, a 5-of-9 Safe, can let any account take payouts. A quantum attacker who forges keys with two thirds of the stake, or five of the Safe's, takes it all.

## Evidence

- [RootChain](https://etherscan.io/address/0x86e4dc95c7fbdbf52e33d563bbdb00823894c287#code), the checkpoint contract the bridge reads, stores a checkpoint once the [stake manager](https://etherscan.io/address/0x5e3ef299fddf15eaa0432e6e66473ace8c13d908#code) has recovered two thirds of the stake's signatures with ECDSA.
- [RootChainManager](https://etherscan.io/address/0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa#code) proves an exit into a checkpoint, then this [predicate](https://etherscan.io/address/0xeb185ed8f664d105903ef434e5becd214a8ac874#code) pays the amount to the withdrawer.
- The [Safe](https://etherscan.io/address/0xfa7d2a996ac6350f4b56c043112da0366a59b74c) lets any account call exitTokens at once. It also runs the [Timelock](https://etherscan.io/address/0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef) that can replace the code, with no delay.

## Reviewer notes

### Mechanism

RootChainManager.exit (proxy 0xa0c6…7c77) decodes the exit payload, checks the receipt proof against the block's receiptRoot, proves the block (number, time, txRoot, receiptRoot) into the header root RootChain stored for that checkpoint (_checkBlockMembershipInCheckpoint, headerBlocks), marks the exit processed, and calls exitTokens on the token's predicate with the burn log. EtherPredicate.exitTokens is only(MANAGER_ROLE), held by the RootChainManager proxy alone, and sends the logged amount of ether to the withdrawer. RootChain.submitCheckpoint is open to anyone and stores a header root after StakeManager.checkSignatures recovers each signature with ecrecover and finds two thirds of the stake plus one. Validators rotate only to another secp256k1 key (updateSigner). The predicate proxy, RootChainManager, RootChain and StakeManager proxies are all owned by the Timelock 0xcaf0…8cef, so a post-quantum checkpoint scheme is an upgrade plus new keys for every validator. The Timelock has no minimum delay (getMinDelay 0); its only proposer and executor is Safe 0xfa7d…b74c (5 of 9, last executed at block 26532440), which also holds DEFAULT_ADMIN_ROLE on this predicate and on RootChainManager (setCheckpointManager) directly.

So the Timelock guards only the replacement of the code, and it guards that with two steps by the same Safe and no wait. It has no part in who may call exitTokens: the Safe alone grants MANAGER_ROLE, and exitTokens takes the burn log as given. Five forged owner keys pay out everything in two transactions, without a checkpoint. Post-quantum checkpoints alone leave this route open, so the Safe needs new owners too.

### Checks

- value at block 26,598,000: 83,162.93 ETH + 2 priced tokens = $123,453,875
- Value: the header's $123,453,875 is what this predicate holds at the block, nearly all of it ether; unpriced tokens are not counted.
- Not counted in activity: the predicate is called internally; the RootChainManager proxy had 17,403 successful transactions in the 90 days to the block (XATU).
- The checkpoint check itself is the stake manager's card (same pattern, MEDIUM); this card covers the ether it guards here. No card or review row on this address before.
- Run on a fork at block 26,740,000: five owners approve, the Safe grants the role on both bridges, and the account empties them. With four approvals the Safe refuses (GS020). Record: branch material/one-time-signer-runs, multisig-power/fork/polygon.txt.
- Rated MEDIUM as the stake manager: the fix is a Timelock upgrade plus validators registering new keys.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26598000.
- 2026-12-10: reviewed for #1273: the checkpoint contract it trusts named (RootChain proxy), with checks; MEDIUM kept.
- 2026-12-30: the admin Safe's own route added to the text, with runs (#209); MEDIUM kept, since Polygon can upgrade and replace the owners.
