---
id: stakemanagerproxy-65218a41-checkpoint-validator-keys
format: 2
title: Shibarium checkpoint votes rely on quantum-exposed validator keys
status: confirmed
severity: MEDIUM
justification: "A forged checkpoint releases the deposit manager's tokens; the owner can upgrade the check."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-08
block: 26588000
contract:
  address: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  name: "StakeManagerProxy"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x65218a41fb92637254b4f8c97448d3df343a3064#code
  proxy_of: "0x269c0ebb7a39995db531ccd61d015e431530b87a"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
value:
  usd: 0
  whose: users
  basis: escrow
activity:
  txs_90d: 1935
  last: 2026-12-08
impact: funds-loss
action: Upgrade checkpoint checks to a post-quantum signature or proof, with a Shibarium change; new ECDSA keys do not help.
evidence_level: source
checks:
- id: source-recovery
  source: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  file: contracts/staking/stakeManager/StakeManager.sol
  lines: [533, 553]
  has: 'address signer = ECVerify.ecrecovery(voteHash, sigs[i]);'
  says: checkSignatures recovers ECDSA signers and counts active validators' stake
  for: [what, evidence-2, notes]
- id: source-threshold
  source: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 748
  has: 'require(signedStakePower >= currentTotalStake.mul(2).div(3).add(1), "2/3+1 non-majority!");'
  says: consensus requires two thirds of current stake plus one
  for: [what, evidence-2, notes]
- id: shib-manager
  call: '0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa'
  fn: getRoleMember(bytes32,uint256)(address)
  args: ['0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08', 0]
  is: '0x80cc222ea02f4334f67e9e55e7412fed62599004'
  says: the ERC-20 predicate's only manager is an account without code, not the root chain manager
  for: [notes]
- id: shib-manager-count
  call: '0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa'
  fn: getRoleMemberCount(bytes32)(uint256)
  args: ['0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08']
  is: 1
  says: the ERC-20 predicate has one manager
  for: [notes]
- id: shib-rcm-denied
  call: '0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa'
  fn: hasRole(bytes32,address)(bool)
  args: ['0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08', '0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82']
  is: false
  says: RootChainManager does not hold the ERC-20 predicate's manager role
  for: [notes]
- id: shib-unmapped
  call: '0xf486e3b6a432bdd6edaae85a565cd7682a7862bb'
  fn: isTokenMapped(address)(bool)
  args: ['0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce']
  is: false
  says: SHIB is not mapped in the registry, so RootChainManager.exit cannot reach it
  for: [notes]
- id: impl
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: implementation()(address)
  is: "0x269c0ebb7a39995db531ccd61d015e431530b87a"
  says: the proxy runs implementation 0x269c...b87a
  for: [proxy_of, notes]
- id: matic-impl-slot
  storage: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  slot: "0xbaab7dbf64751104133af04abc7d9979f0fda3b059a322a8333f533d3f32bf7f"
  is: "0x000000000000000000000000269c0ebb7a39995db531ccd61d015e431530b87a"
  says: the matic.network.proxy.implementation slot holds the same implementation
  for: [proxy_of, notes]
- id: matic-owner-slot
  storage: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  slot: "0x44f6e2e8884cba1236b7f22f351fa5d88b17292b7e0225ca47e5ecdf6055cdd6"
  is: "0x000000000000000000000000bab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
  says: the matic.network.proxy.owner slot holds the admin
  for: [admin, notes]
- id: upgrade-owner
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: updateImplementation(address)()
  args: ["0x269c0ebb7a39995db531ccd61d015e431530b87a"]
  from: "0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
  is: ""
  says: the proxy's owner can replace the implementation
  for: [upgradeable, admin, action, justification]
- id: upgrade-other
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: updateImplementation(address)()
  args: ["0x269c0ebb7a39995db531ccd61d015e431530b87a"]
  from: "0x0000000000000000000000000000000000000001"
  reverts_with: NOT_OWNER
  says: anyone else is refused
  for: [upgradeable, admin]
- id: owner-eoa
  code: "0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
  is: empty
  says: the owner is an account without code, one key
  for: [notes]
- id: rootchain-owner
  call: "0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9"
  fn: owner()(address)
  is: "0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
  says: the RootChain that stores checkpoints has the same owner
  for: [notes]
- id: rcm-proxy-owner
  call: "0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82"
  fn: proxyOwner()(address)
  is: "0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
  says: the RootChainManager proxy has the same owner
  for: [notes]
- id: pred-proxy-owner
  call: "0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa"
  fn: proxyOwner()(address)
  is: "0xbab4f3e701f6d2e009af3c7f1ef2e7dd68225e96"
  says: the ERC-20 predicate proxy has the same owner
  for: [notes]
- id: sigsel
  selector: "0x269c0ebb7a39995db531ccd61d015e431530b87a"
  fn: checkSignatures(uint256,bytes32,bytes32,address,uint256[3][])
  says: the code has checkSignatures, which counts checkpoint votes
  for: [what, evidence-1]
- id: registry
  call: "0xf486e3b6a432bdd6edaae85a565cd7682a7862bb"
  fn: getStakeManagerAddress()(address)
  is: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  says: Shibarium's registry names this proxy as the stake manager that checks checkpoints
  for: [what, notes]
- id: rootchain-registry
  storage: "0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9"
  slot: 6
  is: "0xf486e3b6a432bdd6edaae85a565cd7682a7862bb"
  says: the RootChain that stores checkpoints reads that registry
  for: [what, notes]
- id: checkpoint-tx
  tx: "0xa530c5f97cc67c51f329cecad9e0effbbe7332b808a9c849bd5c98fe7e483272"
  to: "0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9"
  ok: true
  says: a checkpoint with its validators' signatures was submitted to RootChain on the block's day
  for: [evidence-1, what]
- id: vote-recovers
  call: "0x0000000000000000000000000000000000000001"
  data: "0xfa0e4c44ee5cab8bee84e083033eed62c50681a135c120bf569547491f047129000000000000000000000000000000000000000000000000000000000000001c809bd05e16db2f01e21aa766c61ab4a8aad7ed18e3d3a1ffad6804c6ea2b8f1549c2222173e60ce1ccf9e99796ca54d84cad59773cd7edb229e8a532eba236a7"
  is: "0x00000000000000000000000013580634d99d5cebf570ad9fbbf5d41da017b268"
  says: the first signature in that checkpoint, over keccak256(0x01 || data), recovers by ECDSA to 0x1358...b268
  for: [what, evidence-1]
- id: signer-validator
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: signerToValidator(address)(uint256)
  args: ["0x13580634d99d5cebf570ad9fbbf5d41da017b268"]
  is: 2
  says: 0x1358...b268 is validator 2's signer, so checkpoint votes are ECDSA signatures of validator keys
  for: [what, evidence-1]
- id: setsize
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: currentValidatorSetSize()(uint256)
  is: 11
  says: 11 validators at the block
  for: [what]
- id: total-stake
  call: "0x65218a41fb92637254b4f8c97448d3df343a3064"
  fn: currentValidatorSetTotalStake()(uint256)
  is: 9862331366816530225201355
  says: the validators' total stake is 9.86M, so two thirds plus one is 6.57M
  for: [notes, evidence-2]
- id: checkpoint-pass
  call: "0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9"
  data: "0x4e43e4950000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000012000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000013580634d99d5cebf570ad9fbbf5d41da017b268000000000000000000000000000000000000000000000000000000000134941d0000000000000000000000000000000000000000000000000000000001349a1c48c06a4fa45c86fa5f97e13f8095944781fbfce579c0f4d249f8b208ba327c2176afb575e9c27e66d74045cd8a4c879dc244fb7b9657783249f62e57da12042d000000000000000000000000000000000000000000000000000000000000006d0000000000000000000000000000000000000000000000000000000000000009809bd05e16db2f01e21aa766c61ab4a8aad7ed18e3d3a1ffad6804c6ea2b8f1549c2222173e60ce1ccf9e99796ca54d84cad59773cd7edb229e8a532eba236a7000000000000000000000000000000000000000000000000000000000000001cef853d4ab7d5838ce6e901958e421d2ba3b16df0bcd63607b7754ab1b4a87f000cbd4c15ac1063cbd035977d983894f97113a0b999e9de0f02f05e4431bc107b000000000000000000000000000000000000000000000000000000000000001bd5dc3f51f05884582ed91962ec94acc69e204c1fcb331a495b04ebd2d45b0c3c024d5b10fc477db03f6904eed992f1954ac62f397ea56ecd8e7e38268281df7e000000000000000000000000000000000000000000000000000000000000001b3a0725950a3b5fae8b7262b371808926e746d86ce0e991571f6f1123ce7553ed74659bb1057dbef59f65fd2deb3be57dac186d65d14b8913c592f9882f2de2a8000000000000000000000000000000000000000000000000000000000000001c7af93d8cb0363293e0c070ef165bdfa55ba0037768799162fac9bf336a5e53e7624c4fa5ddb0fb4ccc18e20cdb8124b4dfa0373fc508cdb7bbac7972a2088b87000000000000000000000000000000000000000000000000000000000000001bf3c3d24a393f6b7034f96043786f5b77d49a192e7ea0f0ed7c6441b428c69e337c24cbd0616d2e3c7503daa84863519c60d4503ad145d860b3cb04ebc0c391fa000000000000000000000000000000000000000000000000000000000000001bfd69563990f389e9d7cb82b43e672ffd8716cccdeb870156e6f0d185f0b0ff333af48f7e23e10532f0f1f841331d7dd50796516b4869bffbaa74538cf39097d5000000000000000000000000000000000000000000000000000000000000001b427f629e6652b157eaf2527c1f7bc85d46cd7fcec42657b57832b6cff9401eb91f235af63d76f104820774f15c272c36e1fd4b7165e86c0dfbd8a4e1e1233c81000000000000000000000000000000000000000000000000000000000000001b017cde5de69b5a2f08f1fc194c3d650f256e1ea01c995b9214206c968d91bce15d1ffd638f1e2b33cca77e9b0e61f2e908fa9c31db986a2f6c6a595636dc29b3000000000000000000000000000000000000000000000000000000000000001b"
  from: "0x13580634d99d5cebf570ad9fbbf5d41da017b268"
  at: 26587921
  is: ""
  says: replaying the checkpoint's own calldata against the state before it returns success, so its nine signatures pass the two-thirds rule
  for: [what, evidence-2, notes]
- id: rcm-checkpoints
  call: "0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82"
  fn: checkpointManagerAddress()(address)
  is: "0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9"
  says: RootChainManager names RootChain as its checkpoint manager
  for: [what, evidence-2]
- id: erc20-predicate
  call: "0x08c4b60fda8aa6239b7de7d165bcf6f1686cad82"
  fn: typeToPredicate(bytes32)(address)
  args: ["0x8ae85d849167ff996c04040c44924fd364217285e4cad818292c7ac37c0a345b"]
  is: "0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa"
  says: the predicate the root chain manager uses for ERC-20 tokens
  for: [notes]
- id: pred-shib
  call: "0x95ad61b0a150d79219dcf64e1e6cc01f0b64c4ce"
  fn: balanceOf(address)(uint256)
  args: ["0x6aca26bfce7675ff71c734bf26c8c0ac4039a4fa"]
  is: 90946554613286259280182819
  says: the ERC-20 predicate holds 90,946,554 SHIB, which the unmapped token keeps out of reach
  for: [notes]
- id: dm-bone
  call: "0x9813037ee2218799597d83d4a5b6f3b6778218d9"
  fn: balanceOf(address)(uint256)
  args: ["0x885fce983b6a01633f764325b8c3c5d31032c995"]
  is: 12449800756279449377570614
  says: the DepositManager holds 12,449,800 BONE bridged to Shibarium
  for: [evidence-3, whose, justification]
- id: dm-checkpoints
  call: "0xd46042f503b8ec0a166af8c0bfbb0a3c562353f9"
  fn: currentHeaderBlock()(uint256)
  is: 377010000
  says: RootChain has stored checkpoints up to header block 377,010,000
  for: [notes]
- id: bone-predicate
  call: "0xf486e3b6a432bdd6edaae85a565cd7682a7862bb"
  fn: isTokenMappedAndGetPredicate(address)(address)
  args: ["0x9813037ee2218799597d83d4a5b6f3b6778218d9"]
  is: "0xdaf14950155df895e9d0fd2521d05477d26f462c"
  says: BONE is mapped, to the burn-only ERC-20 predicate
  for: [evidence-3, notes]
- id: bone-child
  call: "0xf486e3b6a432bdd6edaae85a565cd7682a7862bb"
  fn: rootToChildToken(address)(address)
  args: ["0x9813037ee2218799597d83d4a5b6f3b6778218d9"]
  is: "0x0000000000000000000000000000000000001010"
  says: BONE's child token is the predeploy 0x1010, which a fabricated receipt can name
  for: [notes]
- id: predicate-type
  call: "0xf486e3b6a432bdd6edaae85a565cd7682a7862bb"
  fn: predicates(address)(uint8)
  args: ["0xdaf14950155df895e9d0fd2521d05477d26f462c"]
  is: 1
  says: the burn-only predicate is registered as an ERC-20 predicate, so addExitToQueue accepts it
  for: [notes]
- id: burn-exit-verifies
  source: "0xdaf14950155df895e9d0fd2521d05477d26f462c"
  file: contracts/root/predicates/ERC20PredicateBurnOnly.sol
  lines: [34, 45]
  has: "withdrawManager.verifyInclusion("
  says: a burn exit is proved through the withdraw manager's inclusion check
  for: [what, evidence-3, notes]
- id: burn-exit-checkpoint
  source: "0xd12b1d5f28736ce0bfd9330f5595d3ffe6e01a97"
  file: contracts/root/withdrawManager/WithdrawManager.sol
  line: 422
  has: "(bytes32 headerRoot, uint256 startBlock, , uint256 createdAt, ) = rootChain.headerBlocks(headerNumber);"
  says: inclusion is checked against nothing but the checkpoint root RootChain stored
  for: [what, evidence-3, notes]
- id: deposit-pays
  source: "0x79a674d373551e6cfd22b2ed65cc1ac09250f430"
  file: DepositManager.sol
  lines: [1484, 1498]
  has: 'require(IERC20(_token).transfer(_user, _amountOrNFTId), "TRANSFER_FAILED");'
  says: on finalize, the deposit manager transfers the token it holds to the exitor
  for: [what, evidence-3]
- id: exit-checkpoint
  source: "0x1b50d902f01ad1e6358fd6116bc115e0a43fe925"
  file: RootChainManager.sol
  line: 2287
  has: ") = _checkpointManager.headerBlocks(headerNumber);"
  says: the root chain manager's exit, the other release path, reads the same checkpoint root
  for: [what, notes]
- id: held-bone
  call: '0x9813037ee2218799597d83d4a5b6f3b6778218d9'
  fn: balanceOf(address)(uint256)
  args:
  - '0x65218a41fb92637254b4f8c97448d3df343a3064'
  is: 828293273648886041141031
  says: The stake manager holds 828,293 BONE at the block
  for:
  - notes
- id: stake-transfer
  source: '0x269c0ebb7a39995db531ccd61d015e431530b87a'
  file: contracts/staking/stakeManager/StakeManager.sol
  line: 374
  has: 'return token.transfer(delegator, amount);'
  says: StakeManager pays its BONE only to a validator's delegation contract or the slashing manager; no owner sweep
  for:
  - notes
sources:
- who: "parithosh:01a257ba-645f"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a25bf2-fcf0-7683-b6fd-bf216e7c50ec, Z.ai GLM"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 -I /home/user/glm-reader glm-5.3-flash-uncensored {prompt} {folder}: checkSignatures recovers ECDSA votes and requires 2/3+1 stake (StakeManager.sol:513,748); checkpoint tx, registry wiring and upgrade path all check out; PQ-17 card is a different issue"
  claims: "d5e02100af23b73dc7f6af594b18913472be1e41cd3d8f6f09466389a7d50684"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: checkSignatures recovers ECDSA votes and needs 2/3+1 (533, 748); the checkpoint replay passes only at the block before it; the burn-only exit reads the checkpoint root alone (WithdrawManager 422) and the deposit manager pays (1484-1498); all four proxies share owner 0xbab4, so the fix is an upgrade, MEDIUM."
  claims: "d5d785ce76e4b31d709b9152704eb150df7cd76d48e9569414ec3a06701cde41"
- who: "qu0b:coord-20261209, DeepSeek"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed: checkSignatures recovers ECDSA votes and needs 2/3+1 (533, 748); the checkpoint replay passes only at the block before it; the burn-only exit reads the checkpoint root alone (WithdrawManager 422) and the deposit manager pays (1484-1498); all four proxies share owner 0xbab4, so the fix is an upgrade, MEDIUM."
  claims: "af87a7b0670242a3be8ebce208c597bc3aee9bc2bab9822c77c0c0654ffe758d"
- who: "CPerezz:01a257fe, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkSignatures ecrecover + 2/3+1 stake (StakeManager.sol:533,748) gates the root; burn exit reads only that root (WithdrawManager.sol:422) and DepositManager.transferAssets pays 12,449,800 BONE"
  claims: "fb1d6667c7a7f7ee646564e2e59a69f5e5c5ca7f14bd951c6098cd8f6069aab6"
related: [stakemanagerproxy-65218a41-rotate-signer-before-migrating]
---

## What happens

Shibarium accepts a checkpoint when ECDSA-recovered validator signatures cover two thirds of stake. A quantum computer that recovers a quorum's keys can submit any checkpoint root. A burn exit then proves a fabricated withdrawal against that root, and the deposit manager pays it.

## Evidence

- A [checkpoint](https://etherscan.io/tx/0xa530c5f97cc67c51f329cecad9e0effbbe7332b808a9c849bd5c98fe7e483272) carries nine validator signatures; the first recovers by ECDSA to validator 2's signer, and the [code](https://etherscan.io/address/0x269c0ebb7a39995db531ccd61d015e431530b87a#code) counts them.
- [checkSignatures](https://etherscan.io/address/0x269c0ebb7a39995db531ccd61d015e431530b87a#code) requires two thirds of stake plus one; the checkpoint's own calldata passes it when replayed.
- The [withdraw manager](https://etherscan.io/address/0x5f683665ca87dbc3d1358913da80e3c71c328fb0#code) proves a burn exit against the checkpoint root alone, and the [deposit manager](https://etherscan.io/address/0x885fce983b6a01633f764325b8c3c5d31032c995#code) pays its 12,449,800 BONE.

## Reviewer notes

### Mechanism

RootChain.submitCheckpoint (816-842) requires stakeManager.checkSignatures (StakeManager.sol 513-583), which recovers each signer with ECVerify.ecrecovery (533) and sums stake until two thirds plus one of the total (748). A forged root reaches funds through the plasma path: ERC20PredicateBurnOnly.startExitWithBurntTokens calls withdrawManager.verifyInclusion, whose checkBlockMembershipInCheckpoint (WithdrawManager.sol 422) reads only rootChain.headerBlocks(headerNumber); processExits (228-286) calls onFinalizeExit, which calls depositManager.transferAssets (45-58) and pays the mapped token to the exitor. BONE is mapped (predicate 0xdaf149..., child 0x1010) and the deposit manager holds 12,449,800 BONE.

The root chain manager's exit reads the same root (RootChainManager.sol 2287) but its predicate's MANAGER_ROLE is an account without code (0x80cc222e), so that path reverts today; SHIB and WBTC are not mapped either, so the SHIB drain claim stays withdrawn.

The owner 0xbab4 controls the StakeManager and RootChain proxies and the RootChainManager and predicate proxies: one key can upgrade the checkpoint check. That is the fix, so MEDIUM: CRITICAL needs a check nobody can change, HIGH an unreachable owner or many parties.

### Checks

- Block 26,588,000: matic implementation and owner slots plus implementation() of the StakeManager proxy; RootChain owner; proxyOwner of RootChainManager and the predicate (all 0xbab4, no code); 11 validators, 9.86M stake; the EIP-1967, EIP-1822 and ZeppelinOS slots are zero.
- Checkpoint tx 0xa530... at block 26,587,922: nine signatures; ecrecover over keccak256(0x01 || data) gives validators 1-8 and 11, 8,267,058,313,838,953,333,091,275 of 9,862,331,366,816,530,225,201,355 stake, 83.8%. Its calldata replayed at block 26,587,921 returns success; at the pinned block it reverts INCORRECT_HEADER_DATA.
- Exit path re-read in verified source: startExitWithBurntTokens (34-45), WithdrawManager 422, DepositManager 45-58; predicates(0xdaf149...) = 1, BONE -> 0xdaf149..., child 0x1010.
- The root chain manager path is blocked: predicate 0x6aca's MANAGER_ROLE is 0x80cc222e (no code, hasRole false) and SHIB and WBTC are not mapped.
- Value: header $0 (ETH, priced tokens); the stake manager holds 828,293 BONE (validators' stake) and the deposit manager 12,449,800 BONE, both unpriced. The stake manager's exits (transferFunds, unstakeClaim, claimFee, withdrawRewards, forceUnstake) have no owner sweep and are off this path.

### History

- 2026-12-09: found on issue 324 (foreign validator signatures checked on Ethereum).
- 2026-12-09: withdrew the SHIB drain claim after manager-role reads contradicted it; impact left empty pending the exit path.
- 2026-12-09: confirmed: nine signatures cover 83.8% of stake, the replay passes the two-thirds rule, and the burn-only exit releases the deposit manager's BONE against that root, so impact is funds-loss; the owner can upgrade the check, so MEDIUM.
