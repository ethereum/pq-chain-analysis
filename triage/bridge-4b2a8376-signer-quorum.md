---
id: bridge-4b2a8376-signer-quorum
format: 2
title: "NFT bridge releases NFTs on two validators' forgeable signatures"
status: candidate
severity: CRITICAL
justification: "Two forged keys release the NFTs; only those validators can change it, and none has signed here since 2025."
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
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- bridge-4b2a8376-rotate-signer-before-migrating
---

## What happens

This bridge keeps users' NFTs in storage contracts it owns and releases them when both of its validators sign with ECDSA. A quantum attacker who derives the two keys can release every NFT to itself. No owner can change the code or the list.

## Evidence

- [verifySignature](https://etherscan.io/address/0x12e614a372510cb3bcb75a12d11e7760de534ed0#code) recovers each signature with ECDSA and needs both of the two validators.
- The [last signed claim](https://etherscan.io/tx/0xc995d6d287b50020db7b220bfb11f7320748d54d3182a22903f36c1fcb4f1582) was in March 2025.
- Its storage holds NFTs such as [Async Blueprints V2 #26076](https://etherscan.io/nft/0xe428c901568ab6116f4e5ffa11fdafe008e51b6b/26076), which only the bridge can unlock.

## Reviewer notes

### Mechanism

claimNFT721 and claimNFT1155 (Bridge 438, 602), addValidator, blackListValidator and upgrade go through verifySignature (886-916): OpenZeppelin ECDSA, distinct stored validators, validatorsCount*2/3+1 of them, so both of two. _authorizeUpgrade accepts only an implementation the validators signed. There is no owner. Three storage contracts hold one deposited NFT each, all locked after the last claim. Every call to this address was listed: the last that needs signatures is in block 22,049,100, so nothing shows that the validators can still sign the NFTs out. Rated CRITICAL (exposure rubric): forged operator keys take pooled assets, and no fix can be counted on.

### Checks

- eth_getCode at block 26,700,000: 708 bytes
- EIP-1967 implementation slot at block 26,700,000: 0x12e614a372510cb3bcb75a12d11e7760de534ed0
- EIP-1967 admin slot empty; the implementation has an upgrade function; owner() at block 26,700,000: no answer
- the verified source of 0x12e614a372510cb3bcb75a12d11e7760de534ed0 can upgrade: _authorizeUpgrade in Bridge does not always revert
- Sourcify for 0x4b2a837613ba45c734439155cc7030c79095a2ed: verified, name ERC1967Proxy
- Sourcify for 0x12e614a372510cb3bcb75a12d11e7760de534ed0: verified, name Bridge
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $1
- Ruled out: an owner that could reset the validators or the code: none exists.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
