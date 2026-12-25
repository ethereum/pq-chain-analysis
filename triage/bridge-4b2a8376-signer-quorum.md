---
id: bridge-4b2a8376-signer-quorum
format: 2
title: "NFT bridge releases NFTs on two validators' forgeable signatures"
status: confirmed
severity: MEDIUM
justification: "Two forged keys release the NFTs; both validators can sign an upgrade to a new verifier."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  name: "Bridge"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4b2a837613ba45c734439155cc7030c79095a2ed#code
  proxy_of: "0x12e614a372510cb3bcb75a12d11e7760de534ed0"
  copies: 1
  family:
  upgradeable: "yes"
  admin:
value:
  usd: 1
  whose: mixed
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Release the NFTs to their depositors, or sign in an upgrade that checks post-quantum signatures."
evidence_level: source
checks:
- id: "recover"
  source: "0x12e614a372510cb3bcb75a12d11e7760de534ed0"
  file: "contracts/Bridge.sol"
  lines: [894, 897]
  has: "address signer = recover(hash, signatures[i]);"
  says: "each signature is recovered with ECDSA and counted only if the signer is a stored validator"
  for: [what, evidence-1, justification, action]
- id: "threshold"
  source: "0x12e614a372510cb3bcb75a12d11e7760de534ed0"
  file: "contracts/Bridge.sol"
  line: 911
  has: "percentage >= ((validatorsCount * 2) / 3) + 1"
  says: "the signers must be two thirds of the validators plus one"
  for: [what, evidence-1, justification]
- id: "count"
  call: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  fn: "validatorsCount()(uint256)"
  is: "2"
  says: "the bridge has two validators at the block, so the threshold is two"
  for: [what, evidence-1, justification]
- id: "claim"
  source: "0x12e614a372510cb3bcb75a12d11e7760de534ed0"
  file: "contracts/Bridge.sol"
  line: 438
  has: "address[] memory validatorsToReward = verifySignature(hash, signatures);"
  says: "a claim needs the validators' signatures"
  for: [what, evidence-1]
- id: "add"
  source: "0x12e614a372510cb3bcb75a12d11e7760de534ed0"
  file: "contracts/Bridge.sol"
  lines: [233, 253]
  has: "verifySignature(keccak256(abi.encode(_validator)), signaturesArr);"
  says: "addValidator adds a validator when the current validators sign it"
  for: [notes]
- id: "blacklist"
  source: "0x12e614a372510cb3bcb75a12d11e7760de534ed0"
  file: "contracts/Bridge.sol"
  lines: [255, 275]
  has: "verifySignature(keccak256(abi.encode(_validator,\"blackList\")), signaturesArr);"
  says: "blackListValidator removes a validator when the current validators sign it"
  for: [notes]
- id: "upgrade"
  source: "0x12e614a372510cb3bcb75a12d11e7760de534ed0"
  file: "contracts/Bridge.sol"
  lines: [204, 231]
  has: "verifySignature(keccak256(abi.encode(newImplementation)), signaturesArr);"
  says: "an upgrade is allowed only for an implementation the validators signed"
  for: [what, justification, action]
- id: "reward"
  source: "0x12e614a372510cb3bcb75a12d11e7760de534ed0"
  file: "contracts/Bridge.sol"
  lines: [873, 881]
  has: "validators[validatorsToReward[i]].pendingReward += feePerValidator;"
  says: "the ETH the bridge holds is credited to the signing validators as rewards"
  for: [notes, whose]
- id: "st1-owner"
  call: "0xfeccd7f4071fcb4d9c617747eeb8417fd005c718"
  fn: "owner()(address)"
  is: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  says: "the first storage contract the bridge's deployer made is owned by the bridge"
  for: [what, whose]
- id: "st1-holds"
  call: "0x4b70a21613f11ffb68386771a26efd037f42b64c"
  fn: "balanceOf(address)(uint256)"
  args: ["0xfeccd7f4071fcb4d9c617747eeb8417fd005c718"]
  is: "1"
  says: "it holds one NFT of its collection"
  for: [what, whose]
- id: "st2-owner"
  call: "0x33acb83019af84acd1fea3dd2258fcf9bb166063"
  fn: "owner()(address)"
  is: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  says: "the second storage contract is owned by the bridge"
  for: [what, whose]
- id: "st2-holds"
  call: "0xdbb7fa18f4f2b42df59355d0a031a8fb1eaeb741"
  fn: "balanceOf(address)(uint256)"
  args: ["0x33acb83019af84acd1fea3dd2258fcf9bb166063"]
  is: "1"
  says: "it holds one NFT of its collection"
  for: [what, whose]
- id: "st3-owner"
  call: "0x2e744bb26c7639d1fa91cf551b8d84148429b2ac"
  fn: "owner()(address)"
  is: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  says: "the third storage contract is owned by the bridge"
  for: [what, evidence-3, whose]
- id: "st3-holds"
  call: "0xe428c901568ab6116f4e5ffa11fdafe008e51b6b"
  fn: "ownerOf(uint256)(address)"
  args: ["26076"]
  is: "0x2e744bb26c7639d1fa91cf551b8d84148429b2ac"
  says: "Async Blueprints V2 #26076, deposited by a user, sits in the bridge-owned storage"
  for: [what, evidence-3, whose]
- id: "st3-only-owner"
  call: "0x2e744bb26c7639d1fa91cf551b8d84148429b2ac"
  fn: "unlockToken(uint256,address)()"
  args: ["26076", "0x862bf52be02a2abf96fdaeb22ea9089e821b0591"]
  from: "0xe7d463dff4e8c01040dafd137598d006292a7aa3"
  reverts_with: "Only the owner can call this function"
  says: "nobody but the bridge, not even a validator, can unlock the NFT"
  for: [evidence-3, whose]
- id: "st3-no-transfer-owner"
  bytecode: "0x2e744bb26c7639d1fa91cf551b8d84148429b2ac"
  has: "f2fde38b"
  absent: true
  says: "the storage has no transferOwnership"
  for: [notes]
- id: "last"
  tx: "0xc995d6d287b50020db7b220bfb11f7320748d54d3182a22903f36c1fcb4f1582"
  to: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  ok: true
  says: "the last call that needed the signatures, a claimNFT721 in block 22,049,100"
  for: [evidence-2, justification]
- id: "claimrew"
  source: "0x12e614a372510cb3bcb75a12d11e7760de534ed0"
  file: "contracts/Bridge.sol"
  lines: [287, 289]
  has: "payable(_validator).transfer(rewards);"
  says: "validators collect their rewards from the bridge's balance"
  for: [whose]
- id: "val1"
  call: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  fn: "validators(address)(bool,uint256)"
  args: ["0xe7d463dff4e8c01040dafd137598d006292a7aa3"]
  is: [true, 1163809523809523]
  says: "0xe7d463 is a stored validator with pending rewards"
  for: [what, justification, notes]
- id: "val2"
  call: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  fn: "validators(address)(bool,uint256)"
  args: ["0x2a4685c8343c75ba8e0b605c221aaff1ae3e1613"]
  is: [true, 1163809523809523]
  says: "0x2a4685 is a stored validator with pending rewards"
  for: [what, justification, notes]
- id: "val1-code"
  code: "0xe7d463dff4e8c01040dafd137598d006292a7aa3"
  is: delegation
  target: "0x7515a27fcdc852039a1a1d7a512ae2e0e406b698"
  says: "the first validator's account holds an EIP-7702 delegation"
  for: [notes]
- id: "val2-code"
  code: "0x2a4685c8343c75ba8e0b605c221aaff1ae3e1613"
  is: empty
  says: "the second validator's account holds no code"
  for: [notes]
- id: "val1-nonce"
  nonce: "0xe7d463dff4e8c01040dafd137598d006292a7aa3"
  is: 67
  says: "the first validator's key has sent 67 transactions"
  for: [justification, notes]
- id: "val2-nonce"
  nonce: "0x2a4685c8343c75ba8e0b605c221aaff1ae3e1613"
  is: 1
  says: "the second validator's key has sent one transaction"
  for: [justification, notes]
- id: "impl-slot"
  storage: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  slot: "0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc"
  is: "0x00000000000000000000000012e614a372510cb3bcb75a12d11e7760de534ed0"
  says: "the proxy points to the Bridge implementation"
  for: [what, justification, notes]
- id: "admin-slot"
  storage: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  slot: "0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103"
  is: 0
  says: "the EIP-1967 admin slot is empty"
  for: [justification, notes]
- id: "no-owner"
  call: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  fn: "owner()(address)"
  reverts: true
  says: "the bridge has no owner function"
  for: [justification, notes]
- id: "claim1155"
  source: "0x12e614a372510cb3bcb75a12d11e7760de534ed0"
  file: "contracts/Bridge.sol"
  line: 602
  has: "address[] memory validatorsToReward = verifySignature(hash, signatures);"
  says: "claimNFT1155 needs the validators' signatures too"
  for: [what, evidence-1]
- id: "release"
  call: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  fn: "claimNFT721((uint256,string,string,address,string,string,string,uint256,address,string,string,uint256,string,uint256,string),bytes[])()"
  args:
  - [26076, "ETHEREUM", "ETHEREUM", "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57", "0xe428c901568ab6116f4e5ffa11fdafe008e51b6b", "Async Blueprints V2", "ASYNC", 0, "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57", "ipfs://test/26076", "0x1111111111111111111111111111111111111111111111111111111111111111", 1, "singular", 1, "ETHEREUM"]
  - ["0xdbba24c9910a6d4ec675911044b2b572b7068100f8630ff0cc6c0102dcb9a9153e5b5867fbd9cbb562464493882adfab56699424929d6316bff4272eab936d231c", "0x703bd4e4f31bad20adc1bd625f94fe12e8f0bfb0e5f878767e0bb54f21299b02746983bc31da203c501da7cfb880e8b86add6212870ccca9742a20a4b576fa6a1c"]
  from: "0x000000000000000000000000000000000000dEaD"
  value: 1
  is: []
  override: {"0x4b2a837613ba45c734439155cc7030c79095a2ed": {"stateDiff": {"0x8164ed0074f8e14a4a104083c9808a8315d03d3ab194e9def2673015b5ac89c8": "0x0000000000000000000000000000000000000000000000000000000000000001", "0xd28753e18928280df2e2dcd89b7436f98d53350ddae5f03f68c98a063250adc8": "0x0000000000000000000000000000000000000000000000000000000000000001"}}}
  says: "a claim for NFT 26076 signed by two test keys passes when their validator slots are marked"
  for: [what, justification, action]
- id: "release-revert"
  call: "0x4b2a837613ba45c734439155cc7030c79095a2ed"
  fn: "claimNFT721((uint256,string,string,address,string,string,string,uint256,address,string,string,uint256,string,uint256,string),bytes[])()"
  args:
  - [26076, "ETHEREUM", "ETHEREUM", "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57", "0xe428c901568ab6116f4e5ffa11fdafe008e51b6b", "Async Blueprints V2", "ASYNC", 0, "0xee2dEecD43eC023CF31F10d45F9E7c45543E4d57", "ipfs://test/26076", "0x1111111111111111111111111111111111111111111111111111111111111111", 1, "singular", 1, "ETHEREUM"]
  - ["0xdbba24c9910a6d4ec675911044b2b572b7068100f8630ff0cc6c0102dcb9a9153e5b5867fbd9cbb562464493882adfab56699424929d6316bff4272eab936d231c", "0x703bd4e4f31bad20adc1bd625f94fe12e8f0bfb0e5f878767e0bb54f21299b02746983bc31da203c501da7cfb880e8b86add6212870ccca9742a20a4b576fa6a1c"]
  from: "0x000000000000000000000000000000000000dEaD"
  value: 1
  reverts_with: "Threshold not reached!"
  says: "the same claim reverts with the deployed validators"
  for: [what]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2a9d6-cbd3-7648-84eb-25b39702001e, DeepSeek"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks hold: the proxy runs Bridge; two stored validators (nonces 67 and 1) must sign claims, validator changes and upgrades (2 of 2); no owner, admin slot empty; a test-key claim passes with their validator slots set, else reverts."
  claims: "8fdcfd4e10ba6dfbc14edfcca24bf7f42d7bfe0619f8f2513476e9c3fe414b7d"
related:
- bridge-4b2a8376-rotate-signer-before-migrating
---

## What happens

This bridge keeps users' NFTs in storage contracts it owns and releases them when both of its validators sign with ECDSA. A quantum attacker who derives the two keys can release every NFT to itself. Both validators must sign any change to the code or the validator list.

## Evidence

- [verifySignature](https://etherscan.io/address/0x12e614a372510cb3bcb75a12d11e7760de534ed0#code) recovers each signature with ECDSA and needs both of the two validators.
- The [last signed claim](https://etherscan.io/tx/0xc995d6d287b50020db7b220bfb11f7320748d54d3182a22903f36c1fcb4f1582) was in March 2025.
- Its storage holds NFTs such as [Async Blueprints V2 #26076](https://etherscan.io/nft/0xe428c901568ab6116f4e5ffa11fdafe008e51b6b/26076), which only the bridge can unlock.

## Reviewer notes

### Mechanism

The proxy runs Bridge 0x12e614a372510cb3bcb75a12d11e7760de534ed0, and validatorsCount is 2. verifySignature (886-916) recovers each signature with OpenZeppelin ECDSA over an eth_sign hash, counts distinct stored validators and requires validatorsCount*2/3+1, so both. claimNFT721 and claimNFT1155 (438, 602), addValidator (248), blackListValidator (269) and upgrade (227) all call it; _authorizeUpgrade (204-213) accepts only an implementation upgrade() approved. There is no owner function. The validators at the block are 0xe7d463dff4e8c01040dafd137598d006292a7aa3 (added at deployment, nonce 67, last transaction in December 2025, account holds an EIP-7702 delegation) and 0x2a4685c8343c75ba8e0b605c221aaff1ae3e1613 (added in block 21,257,832, nonce 1, no code). Both keys have signed transactions, so the upgrade path stays open: the validators can sign an upgrade to a post-quantum verifier. Three storage contracts the bridge owns each hold one deposited NFT; the last claim that needed signatures is in block 22,049,100 (March 2025). Rated MEDIUM (exposure rubric): forged validator keys release the pooled NFTs (step 1); the fix is a contract upgrade, which both validators must sign (steps 2-3); the verification can change, so not CRITICAL, and a fix without a protocol change exists, so not HIGH.

### Checks

- eth_getCode at block 26,700,000: 708 bytes proxy
- EIP-1967 implementation slot: 0x12e614a372510cb3bcb75a12d11e7760de534ed0; admin slot empty; owner() reverts
- validatorsCount 2; validators(address) true for 0xe7d463 and 0x2a4685; nonces 67 and 1; 0xe7d463 holds an EIP-7702 delegation to 0x7515a27fcdc852039a1a1d7a512ae2e0e406b698, 0x2a4685 has no code
- Sourcify: 0x4b2a837613ba45c734439155cc7030c79095a2ed is ERC1967Proxy, 0x12e614a372510cb3bcb75a12d11e7760de534ed0 is Bridge (verified)
- value at block 26,700,000: 0.0008 ETH + 0 priced tokens = $1; the three bridge-owned storage contracts hold one NFT each
- ruled out: an owner or admin path: no owner function, admin slot empty
- ruled out: changing the validators or the code without both validators' signatures: addValidator, blackListValidator and upgrade all go through verifySignature
- a claim for NFT 26076 with two test keys passes when their validator slots are set (release) and reverts with the deployed validators (release-revert)
- checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-24: second reading: re-rated CRITICAL to MEDIUM (step 3): the proxy is upgradeable and both validators can sign an upgrade, so the fix is a contract upgrade by the signers; added checks for the validators, the implementation and admin slots, and the release path.
