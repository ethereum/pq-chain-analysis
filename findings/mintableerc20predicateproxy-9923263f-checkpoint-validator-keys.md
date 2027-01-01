---
id: mintableerc20predicateproxy-9923263f-checkpoint-validator-keys
format: 2
title: 'Polygon''s mintable-token bridge pays exits on forgeable validator keys'
status: confirmed
severity: MEDIUM
justification: 'Forged checkpoint signatures prove fake exits that drain or mint tokens; a Timelock upgrade fixes it.'
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-12
block: 26615000
contract:
  address: "0x9923263fa127b3d1484cfd649df8f1831c2a74e4"
  name: "MintableERC20PredicateProxy"
  project: polygon
  label:
  code: verified
  code_url: https://etherscan.io/address/0x9923263fa127b3d1484cfd649df8f1831c2a74e4#code
  proxy_of: '0x94d40724d6aa4ab313065006e4ba8ca448dcdfae'
  copies: 1
  family:
  upgradeable: 'yes'
  admin: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: 'Move checkpoint signatures to a post-quantum scheme through a Timelock upgrade, with validators registering new keys.'
evidence_level: source
checks:
- id: holds-gfarm2
  call: "0x831091da075665168e01898c6dac004a867f1e1b"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9923263fa127b3d1484cfd649df8f1831c2a74e4"]
  is: "35528340841379074488139"
  says: "the contract holds 35,528 GFARM2"
  for: [evidence-2, notes]
- id: gfarm2-moves
  call: "0x831091da075665168e01898c6dac004a867f1e1b"
  fn: "transfer(address,uint256)(bool)"
  args: ["0x000000000000000000000000000000000000dead", "35528340841379074488139"]
  from: "0x9923263fa127b3d1484cfd649df8f1831c2a74e4"
  is: true
  says: "the token lets the contract send all of its GFARM2 to anyone"
  for: [evidence-2, notes]
- id: holds-dimo
  call: "0x5fab9761d60419c9eeebe3915a8fa1ed7e8d2e1b"
  fn: "balanceOf(address)(uint256)"
  args: ["0x9923263fa127b3d1484cfd649df8f1831c2a74e4"]
  is: "440762982994824815305232390"
  says: "the contract holds 440.8 million DIMO"
  for: [evidence-2, notes]
- id: sends-dimo
  call: "0x5fab9761d60419c9eeebe3915a8fa1ed7e8d2e1b"
  data: "0xa9059cbb000000000000000000000000000000000000000000000000000000000a77acee0000000000000000000000000000000000000000016c97312f8aa06f8bdb1006"
  from: "0x9923263fa127b3d1484cfd649df8f1831c2a74e4"
  is: "0x0000000000000000000000000000000000000000000000000000000000000001"
  says: "the token lets the contract send all of its DIMO to anyone"
  for: [evidence-2, notes]
- id: impl
  call: '0x9923263fa127b3d1484cfd649df8f1831c2a74e4'
  fn: implementation()(address)
  is: '0x94d40724d6aa4ab313065006e4ba8ca448dcdfae'
  says: the proxy runs the predicate at 0x94d4
  for:
  - proxy_of
- id: owner
  call: '0x9923263fa127b3d1484cfd649df8f1831c2a74e4'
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
  source: '0x9923263fa127b3d1484cfd649df8f1831c2a74e4'
  file: MintableERC20PredicateProxy.sol
  line: 122
  has: function updateImplementation(address _newProxyTo) public onlyProxyOwner {
  says: the proxy owner can replace the implementation
  for:
  - upgradeable
  - action
  - justification
- id: manager
  call: '0x9923263fa127b3d1484cfd649df8f1831c2a74e4'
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
  call: '0x9923263fa127b3d1484cfd649df8f1831c2a74e4'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: '1'
  says: no other address holds that role
  for:
  - what
- id: registered
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: typeToPredicate(bytes32)(address)
  args:
  - '0x5ffef61af1560b9aefc0e42aaa0f9464854ab113ab7b8bfab271be94cdb1d053'
  is: '0x9923263fa127b3d1484cfd649df8f1831c2a74e4'
  says: RootChainManager routes this token type's exits to this predicate
  for:
  - what
  - evidence-2
- id: pay
  source: '0x94d40724d6aa4ab313065006e4ba8ca448dcdfae'
  file: contracts/root/TokenPredicates/MintableERC20Predicate.sol
  line: 115
  has: IERC20(rootToken).safeTransfer(withdrawer, amount);
  says: exitTokens pays the proven amount to the withdrawer
  for:
  - what
  - evidence-2
  - whose
- id: deposit
  source: '0x94d40724d6aa4ab313065006e4ba8ca448dcdfae'
  file: contracts/root/TokenPredicates/MintableERC20Predicate.sol
  line: 69
  has: IERC20(rootToken).safeTransferFrom(depositor, address(this), amount);
  says: deposits move users' tokens into the predicate
  for:
  - whose
  - what
- id: mint
  source: '0x94d40724d6aa4ab313065006e4ba8ca448dcdfae'
  file: contracts/root/TokenPredicates/MintableERC20Predicate.sol
  line: 110
  has: token.mint(address(this), amount - tokenBalance);
  says: exitTokens mints the shortfall when the predicate holds less than the proven amount
  for:
  - what
  - justification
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
  says: the RootChain proxy runs the RootChain code whose lines rc-call cites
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
  - justification
- id: rotate
  source: '0x1d9ee26f794676acf56bac9a479f766403d0f5cc'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 501
  has: function updateSigner(uint256 validatorId, bytes memory signerPubkey) public onlyStaker(validatorId) {
  says: validators rotate only to another secp256k1 public key
  for:
  - action
  - notes
- id: mindelay
  call: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  fn: getMinDelay()(uint256)
  is: '0'
  says: the Timelock has no minimum delay
  for:
  - notes
- id: proposer
  call: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xb09aa5aeb3702cfd50b6b62bc4532604938f21248a27a1d5ca736082b6819cc1'
  - '0xfa7d2a996ac6350f4b56c043112da0366a59b74c'
  is: 'true'
  says: Safe 0xfa7d holds the Timelock's proposer role
  for:
  - notes
  - action
- id: threshold
  call: '0xfa7d2a996ac6350f4b56c043112da0366a59b74c'
  fn: getThreshold()(uint256)
  is: '5'
  says: the Safe needs 5 of its 9 owners
  for:
  - notes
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
- id: rcm-admin
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xfa7d2a996ac6350f4b56c043112da0366a59b74c'
  says: Safe 0xfa7d holds RootChainManager's admin role
  for:
  - notes
- id: rcm-admins
  call: '0xa0c68c638235ee32657e8f720a23cec1bfc77c77'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '1'
  says: no other account holds that admin role
  for:
  - notes
- id: set-cpm
  source: '0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa'
  file: RootChainManager.sol
  lines:
  - 128
  - 134
  has: _checkpointManager = ICheckpointManager(newCheckpointManager);
  says: the admin role repoints the checkpoint manager in one call, with no delay
  for:
  - notes
- id: rc-owner
  call: '0x86e4dc95c7fbdbf52e33d563bbdb00823894c287'
  fn: owner()(address)
  is: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  says: the Timelock owns the RootChain proxy
  for:
  - notes
- id: sm-owner
  call: '0x5e3ef299fddf15eaa0432e6e66473ace8c13d908'
  fn: owner()(address)
  is: '0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef'
  says: the Timelock owns the stake manager proxy
  for:
  - notes
- id: polygon
  ref: https://github.com/maticnetwork/static/blob/0a240ed4b4bc642f7c6ef18a35d8a7153c0d9cac/network/mainnet/v1/index.json
  says: Polygon's own deployment file lists this address and the checkpoint contracts
  for:
  - project
- id: code
  code: '0x9923263fa127b3d1484cfd649df8f1831c2a74e4'
  is: contract
  bytes: 2949
  says: the proxy holds deployed contract code
  for:
  - action
  - justification
- id: impl-code
  code: '0x94d40724d6aa4ab313065006e4ba8ca448dcdfae'
  is: contract
  bytes: 5993
  says: the implementation holds the predicate code
  for:
  - what
  - justification
sources:
- who: "skylenet:T-01a26bb7-6806-7587-b2dd-d68ab38149e3"
  date: 2026-12-12
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok at block 26,615,000: exitTokens is RootChainManager-only, which proves the exit into a RootChain checkpoint that StakeManager passes on 2/3+1 of the stake's ECDSA signatures; ow"
  claims: "705caa1cd3221eec787e7618f0c851f5fe529e27aab18e208c2cf3a9c74212fb"
- who: "CPerezz:census-01a28342-ConfirmB, Claude"
  date: 2027-01-01
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: GFARM2 (35,528.34, balance check ok) and DIMO (440.76M) are the two largest holdings: $8.73M and $4.43M at DefiLlama; both are named as outside value.usd; the third, MOCA, is $0.13M."
  claims: "e142dbeb3963cc6f5bea703553de4de22845b6116fcbe5d1eaea14ab7f741f09"
related:
- erc20predicateproxy-40ec5b33-checkpoint-validator-keys
- etherpredicateproxy-8484ef72-checkpoint-validator-keys
- stakemanagerproxy-5e3ef299-checkpoint-validator-keys
---

## What happens

This predicate holds the tokens users bridge to Polygon PoS and pays them on an exit proven against a checkpoint. Checkpoints pass when validators holding two thirds of the stake sign with ECDSA, so a quantum attacker who derives those keys can prove fake exits and drain the balance.

## Evidence

- [RootChain](https://etherscan.io/address/0x86e4dc95c7fbdbf52e33d563bbdb00823894c287#code) stores a checkpoint once the [stake manager](https://etherscan.io/address/0x5e3ef299fddf15eaa0432e6e66473ace8c13d908#code) has recovered two thirds of the stake's signatures with ECDSA.
- [RootChainManager](https://etherscan.io/address/0xf0235dca8fb0d3999685724dcbb9dd00c5d62dfa#code) proves an exit into a checkpoint, then this [predicate](https://etherscan.io/address/0x94d40724d6aa4ab313065006e4ba8ca448dcdfae#code) pays the amount to the withdrawer. The predicate holds 35,528 GFARM2 and 440.8 million DIMO.
- The [proxy](https://etherscan.io/address/0x9923263fa127b3d1484cfd649df8f1831c2a74e4#code) is owned by Polygon's [Timelock](https://etherscan.io/address/0xcaf0aa768a3ae1297df20072419db8bb8b5c8cef#code), which can replace its code.

## Reviewer notes

### Mechanism

RootChainManager.exit (proxy 0xa0c6…7c77) decodes the exit payload, checks the receipt proof against the block's receiptRoot, proves the block into the header root RootChain stored for that checkpoint (_checkBlockMembershipInCheckpoint, headerBlocks), marks the exit processed, and calls exitTokens on the token's predicate with the burn log. MintableERC20Predicate.exitTokens is only(MANAGER_ROLE), held by the RootChainManager proxy alone, and safeTransfers the logged amount to the withdrawer, minting the shortfall first when its balance is lower. RootChain.submitCheckpoint is open to anyone and stores a header root after StakeManager.checkSignatures recovers each signature with ecrecover and finds two thirds of the stake plus one. Validators rotate only to another secp256k1 key (updateSigner). The predicate proxy, RootChainManager, RootChain and StakeManager proxies are all owned by the Timelock 0xcaf0…8cef, so a post-quantum checkpoint scheme is an upgrade plus new keys for every validator. The Timelock has no minimum delay (getMinDelay 0); its only proposer and executor is Safe 0xfa7d…b74c (5 of 9), which also holds DEFAULT_ADMIN_ROLE on this predicate and on RootChainManager directly. The Safe alone can repoint RootChainManager's checkpoint manager in one call (setCheckpointManager).

MintableERC20Predicate.exitTokens mints the shortfall (token.mint(address(this), amount - tokenBalance)) when its balance is less than the proven amount, so a forged exit can also create unbacked tokens.

### Checks

- The proxy uses a custom implementation slot: implementation() answers 0x94d40724d6aa4ab313065006e4ba8ca448dcdfae and proxyOwner() answers the Timelock; EIP-1967, EIP-1822, beacon and ZeppelinOS slots are empty.
- RootChainManager alone holds MANAGER_ROLE.
- RootChainManager routes this token type to the proxy (typeToPredicate), and its checkpoint manager is RootChain, whose implementation reads the registry and the StakeManager proxy.
- value at block 26,615,000: 0.00 ETH + 0 priced tokens = $0; the tokens and NFTs it holds are not in the priced list, so the header does not count them.
- Project polygon: Polygon's own deployment file lists this proxy under POSContracts.
- No card or review row on this address before; the checkpoint check itself is the stake manager's card (stakemanagerproxy-5e3ef299-checkpoint-validator-keys, PQ-5, MEDIUM).
- Rated MEDIUM as the stake manager: the fix is a Timelock upgrade plus validators registering new keys.
- Not in `value.usd`, at DefiLlama's prices of block 26,738,500, which no check re-runs: GFARM2 $8.7M, DIMO $4.4M. So large a holding may not sell at that price.

### History

- 2026-12-12: scaffolded by tools/new_finding.py at block 26615000; checks and text filled from the node, Sourcify source and Polygon's deployment file.
- 2026-12-13: confirmed (#2222).
- 2026-12-31: its largest holdings named (#209).
- 2027-01-01: GFARM2, its largest holding, named too (the census, #7030).
