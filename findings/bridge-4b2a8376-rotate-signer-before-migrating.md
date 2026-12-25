---
id: bridge-4b2a8376-rotate-signer-before-migrating
format: 2
title: NFT bridge claims wait on its two validators vouching or changing the list
status: confirmed
severity: CRITICAL
justification: "If a validator's account takes real code, users' NFTs lock for good: a new key needs both validators' signatures."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4b2a837613ba45c734439155cc7030c79095a2ed'
  name: Bridge
  code: verified
  code_url: https://etherscan.io/address/0x12e614a372510cb3bcb75a12d11e7760de534ed0#code
  proxy_of: '0x12e614a372510cb3bcb75a12d11e7760de534ed0'
  copies: 1
  upgradeable: 'yes'
value:
  usd: 1
  whose: mixed
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Have both validators vouch for their signatures or add a new key before either account takes code that
  does not vouch.
evidence_level: source
checks:
- id: recover
  source: '0x12e614a372510cb3bcb75a12d11e7760de534ed0'
  file: contracts/Bridge.sol
  lines:
  - 894
  - 897
  has: address signer = recover(hash, signatures[i]);
  says: each signature is recovered with ECDSA and counted only if the signer is a stored validator
  for:
  - evidence-1
  - justification
  - what
- id: threshold
  source: '0x12e614a372510cb3bcb75a12d11e7760de534ed0'
  file: contracts/Bridge.sol
  line: 911
  has: percentage >= ((validatorsCount * 2) / 3) + 1
  says: the signers must be two thirds of the validators plus one
  for:
  - evidence-1
  - justification
  - what
- id: count
  call: '0x4b2a837613ba45c734439155cc7030c79095a2ed'
  fn: validatorsCount()(uint256)
  is: '2'
  says: the bridge has two validators at the block, so the threshold is two
  for:
  - action
  - evidence-1
  - justification
  - what
- id: claim
  source: '0x12e614a372510cb3bcb75a12d11e7760de534ed0'
  file: contracts/Bridge.sol
  line: 438
  has: address[] memory validatorsToReward = verifySignature(hash, signatures);
  says: a claim needs the validators' signatures
  for:
  - what
- id: add
  source: '0x12e614a372510cb3bcb75a12d11e7760de534ed0'
  file: contracts/Bridge.sol
  lines:
  - 233
  - 253
  has: verifySignature(keccak256(abi.encode(_validator)), signaturesArr);
  says: addValidator adds a validator when the current validators sign it
  for:
  - action
  - justification
  - what
- id: blacklist
  source: '0x12e614a372510cb3bcb75a12d11e7760de534ed0'
  file: contracts/Bridge.sol
  lines:
  - 255
  - 275
  has: verifySignature(keccak256(abi.encode(_validator,"blackList")), signaturesArr);
  says: blackListValidator removes a validator when the current validators sign it
  for:
  - action
  - justification
  - what
- id: upgrade
  source: '0x12e614a372510cb3bcb75a12d11e7760de534ed0'
  file: contracts/Bridge.sol
  lines:
  - 204
  - 231
  has: verifySignature(keccak256(abi.encode(newImplementation)), signaturesArr);
  says: an upgrade is allowed only for an implementation the validators signed
  for:
  - what
- id: reward
  source: '0x12e614a372510cb3bcb75a12d11e7760de534ed0'
  file: contracts/Bridge.sol
  lines:
  - 873
  - 881
  has: validators[validatorsToReward[i]].pendingReward += feePerValidator;
  says: the ETH the bridge holds is credited to the signing validators as rewards
  for:
  - whose
- id: claimrew
  source: '0x12e614a372510cb3bcb75a12d11e7760de534ed0'
  file: contracts/Bridge.sol
  lines:
  - 287
  - 289
  has: payable(_validator).transfer(rewards);
  says: validators collect their rewards from the bridge's balance
  for:
  - whose
- id: init
  storage: '0x4b2a837613ba45c734439155cc7030c79095a2ed'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the proxy is initialized
  for:
  - notes
- id: st1-owner
  call: '0xfeccd7f4071fcb4d9c617747eeb8417fd005c718'
  fn: owner()(address)
  is: '0x4b2a837613ba45c734439155cc7030c79095a2ed'
  says: the first storage contract the bridge's deployer made is owned by the bridge
  for:
  - whose
- id: st1-holds
  call: '0x4b70a21613f11ffb68386771a26efd037f42b64c'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfeccd7f4071fcb4d9c617747eeb8417fd005c718'
  is: '1'
  says: it holds one NFT of its collection
  for:
  - whose
- id: st2-owner
  call: '0x33acb83019af84acd1fea3dd2258fcf9bb166063'
  fn: owner()(address)
  is: '0x4b2a837613ba45c734439155cc7030c79095a2ed'
  says: the second storage contract is owned by the bridge
  for:
  - whose
- id: st2-holds
  call: '0xdbb7fa18f4f2b42df59355d0a031a8fb1eaeb741'
  fn: balanceOf(address)(uint256)
  args:
  - '0x33acb83019af84acd1fea3dd2258fcf9bb166063'
  is: '1'
  says: it holds one NFT of its collection
  for:
  - whose
- id: st3-owner
  call: '0x2e744bb26c7639d1fa91cf551b8d84148429b2ac'
  fn: owner()(address)
  is: '0x4b2a837613ba45c734439155cc7030c79095a2ed'
  says: the third storage contract is owned by the bridge
  for:
  - evidence-2
  - whose
- id: st3-holds
  call: '0xe428c901568ab6116f4e5ffa11fdafe008e51b6b'
  fn: ownerOf(uint256)(address)
  args:
  - '26076'
  is: '0x2e744bb26c7639d1fa91cf551b8d84148429b2ac'
  says: 'Async Blueprints V2 #26076, deposited by a user, sits in the bridge-owned storage'
  for:
  - evidence-2
  - what
  - whose
- id: st3-only-owner
  call: '0x2e744bb26c7639d1fa91cf551b8d84148429b2ac'
  fn: unlockToken(uint256,address)()
  args:
  - '26076'
  - '0x862bf52be02a2abf96fdaeb22ea9089e821b0591'
  from: '0xe7d463dff4e8c01040dafd137598d006292a7aa3'
  reverts_with: Only the owner can call this function
  says: nobody but the bridge, not even a validator, can unlock the NFT
  for:
  - evidence-2
  - what
  - whose
- id: st3-no-transfer-owner
  bytecode: '0x2e744bb26c7639d1fa91cf551b8d84148429b2ac'
  has: f2fde38b
  absent: true
  says: the storage has no transferOwnership
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-4b2a8376, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: refuted
  note: 'disagree: whose: not the operator''s own; bridge-owned storage contracts hold users'' NFTs (e.g. Async
    Blueprints V2 #26076) releasable only through claims both validators sign, so whose should be mixed; impact:
    if a validator migrates unprepared those users'' NFTs are locked for good (only the bridge can unlock, no upgrade
    without both signatures); impact should be funds-locked, and the card should say users'' NFTs are held (the
    card was edited after this answer)'
- who: reader-54, the reader who settled the row (also its author)
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: LOW to INFORMATIONAL PQ-17: both of two validators must sign everything. Refuter objections taken:
    whose set to mixed and impact to funds-locked, backed by checks on three bridge-owned storage contracts holding
    users'' NFTs that only signed claims release'
- who: "reader-54"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, GLM-5.3-Flash: checks and source confirm both of two stored validators must sign (threshold 2, validatorsCount 2) for claims, key changes and upgrades, with no owner path; rotation works before migrating"
  claims: "d6931ce8907ceb2c2520a96f3fc056732f41a9e67ec0d104925e1bb152193d88"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checked every claim against the node re-runs in brief.md (all source, call, storage and bytecode checks ok) and against the implementation source: verifySignature recovers with ECDSA and requires validatorsCount*2/3+1, which is both of the two validators at the block, and it gates every exit \u2014 claimNFT721 (line 438), claimNFT1155 (602), addValidator (248), blackListValidator (269) and _authorizeUpgrade (227) \u2014 with no onlyOwner function in Bridge.sol and the only unsigned transfers being private deposit helpers; the three bridge-owned storage contracts hold users' NFTs (ownerOf 26076 re-run) whose unlockToken reverts for anyone but the bridge and which has no transferOwnership selector, so an unprepared migration locks them. The unfixed: third-party reading holds: users lose NFTs they cannot unlock and can neither make a validator vouch nor call the validator setters, which need the validators' own signatures."
  claims: "492b6ce91353eb3b84dd020ed7d3a75d4b9bcf8ed9ea6c1a0713a2196cc89575"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: HIGH under R3/R4: users lose; only the validators, who govern this bridge by signature, can replace a key or upgrade in time. The checks were re-read at the card's block."
  claims: "1cf18efbd1a7bb011be786c9fc9e738d35057a0b4363a656d98e4d7e59c95186"
- who: "skylenet:T-01a2ace1-0dbb-7185-9723-f2b4acb3c35a, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: CRITICAL under R3/R4: both validators must sign claims, key changes and upgrades; once one migrates nothing replaces it and users' NFTs lock."
  claims: "fc98edd2d5696cf797ff736fbb4cf0ea90f2e3b95b2398ee45e3adab359d9a7e"
related: []
---

## What happens

This NFT bridge releases claims and changes its validator list only when its validators sign with ECDSA; it needs both of its two validators. The claims release users' NFTs, and no user can make the validators' accounts vouch once one takes code that does not.

## Evidence

- [verifySignature](https://etherscan.io/address/0x12e614a372510cb3bcb75a12d11e7760de534ed0#code) recovers each signature with ECDSA and needs two thirds of the validators plus one: both of the two.
- Its storage holds users' NFTs, such as [Async Blueprints V2 #26076](https://etherscan.io/nft/0xe428c901568ab6116f4e5ffa11fdafe008e51b6b/26076), which only the bridge can unlock.

## Reviewer notes

### Mechanism

The proxy runs Bridge (UUPS). verifySignature (lines 886-916) recovers each signature with OpenZeppelin ECDSA over an eth_sign hash, counts distinct stored validators, and requires validatorsCount*2/3+1. validatorsCount is 2 at the block, so both validators must sign. claimNFT721 and claimNFT1155 (lines 438, 602), addValidator (248), blackListValidator (269) and upgrade (227) all go through it; _authorizeUpgrade (204-213) only accepts an implementation that upgrade approved. There is no owner or admin path. If a validator's account takes real code, its recovery fails, the threshold cannot be met, and no claim, key change or upgrade can pass again. Before migrating, the two can blacklist the old key (threshold 2) and add the new one (threshold 1), or add first and then blacklist with all three signing. Blacklisting is permanent for that address. Three storage contracts the bridge owns each hold one deposited NFT (st1-st3); their unlockToken accepts only the bridge, which reaches it only through signed claims, and they have no transferOwnership, so an unprepared migration locks those NFTs for good.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for validators with code: verifySignature has none (lines 886-916).
- Ruled out: an owner or admin that could reset validators or upgrade without signatures: upgrades need upgrade() first (lines 208-209, 227), and the contract has no other setter.
- Ruled out: a gas amount fixed in the code: recovery is a plain ecrecover through OpenZeppelin ECDSA.
- Ruled out: unused implementation: this address is the initialized proxy (initializer slot 1, validatorsCount 2, selfChain ETHEREUM).
- Ruled out: claimValidatorRewards needs no signature but pays with a 2,300-gas transfer (line 289); a validator whose new code rejects such a transfer cannot collect its pending reward. Not part of this notice's rating.
- Ruled out: a fix the users can run: addValidator and blackListValidator themselves go through verifySignature (lines 248, 269), so once a validator's account has code that does not vouch, only the validators can change the list; hence unfixed: third-party.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: #5326: INFORMATIONAL to HIGH under R3/R4 (the owner, 2026-12-25): users lose; only the validators, who govern this bridge by signature, can replace a key or upgrade in time.
- 2026-12-25: #5326: HIGH to CRITICAL by the lead's reading of 12:25 UTC (#5325): addValidator, blackListValidator and upgrade need both validators, so once one has migrated nothing replaces it.
