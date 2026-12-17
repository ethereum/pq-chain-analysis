---
id: legiontokendistributor-1883a4c5-distributor-claim-signer
format: 2
title: Forged Legion claim signature can take unclaimed sale tokens
status: confirmed
severity: MEDIUM
justification: A forged signer signature claims any amount of the unclaimed tokens held; the fix needs a new distributor.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26647000
contract:
  address: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  name: "LegionTokenDistributor"
  project: legion
  label:
  code: verified
  code_url: https://etherscan.io/address/0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6#code
  proxy_of:
  copies: 74
  family: 902889699b0872f1eba135c6a7c7312b
  upgradeable: "no"
  admin: "0x4a7aca57a685c9e893f60a716415e5e588500533"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new distributor with a post-quantum claim check and move the remaining tokens to it.
evidence_level: source
checks:
- id: clone
  bytecode: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  has: 735a3f0f420b42bfdba1e7dd65eb9b44e9b54af1275af4
  says: the address delegates every call to the fixed implementation 0x5a3f…f127
  for:
  - upgradeable
- id: size
  code: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  is: contract
  bytes: 44
  says: the address is a 44-byte clone that delegates to a fixed implementation
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation's code has no upgradeToAndCall selector
  for:
  - upgradeable
- id: name
  source: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  file: src/distribution/LegionTokenDistributor.sol
  line: 37
  has: contract LegionTokenDistributor is
  says: the code that runs is LegionTokenDistributor
  for:
  - name
- id: author
  source: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 32
  - 34
  has: "@author Legion"
  says: the verified source names Legion as its author
  for:
  - project
- id: claim
  source: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 379
  - 387
  has: if (_data.recover(_signature) != s_tokenDistributorConfig.legionSigner) {
  says: the claim signature is recovered with ECDSA and must equal the stored Legion signer
  for:
  - what
  - evidence-1
  - justification
- id: vest
  source: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 311
  - 325
  has: if (_data.recover(_vestingSignature) != s_tokenDistributorConfig.legionSigner) {
  says: the vesting-terms signature is recovered with ECDSA and must equal the stored Legion signer
  for:
  - what
  - evidence-1
  - justification
- id: nocap
  source: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 365
  - 375
  has: if (!s_tokenDistributorConfig.tokensSupplied) revert Errors.LegionSale__TokensNotSupplied();
  says: the claim requires tokens supplied and the caller not yet settled
  for:
  - what
  - justification
- id: payout
  source: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  file: src/distribution/LegionTokenDistributor.sol
  line: 193
  has: SafeTransferLib.safeTransfer(tokenDistributorConfig.askToken, msg.sender, amountToDistributeOnClaim);
  says: the claim transfers tokens to the caller, the signer-specified amount at the TGE rate
  for:
  - what
  - evidence-1
- id: config
  call: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  fn: distributorConfiguration()(uint16,uint16,bool,uint256,uint256,address,address,address,address,address,address,address)
  is:
  - 0
  - 0
  - true
  - "114429574000000000000000000"
  - "61269544000000000000000000"
  - "0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"
  - "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  - "0x4a7aca57a685c9e893f60a716415e5e588500533"
  - "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  - "0x0000000000000000000000000000000000000000"
  - "0x18eafffa3238251e5cdd1293e61218849fd64916"
  - "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  says: tokens supplied, 53,160,030 unclaimed; signer 0x18ea…4916, bouncer 0x4a7a…0533, registry 0x58dd…aed7
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - admin
- id: held
  call: "0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"
  fn: balanceOf(address)(uint256)
  args:
  - "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  is: "53160030000000000000000000"
  says: the distributor holds 53,160,030 CORN at the block, the unclaimed allocation
  for:
  - evidence-2
  - what
  - justification
- id: symbol
  call: "0x44f49ff0da2498bcb1d3dc7c0f999578f67fd8c6"
  fn: symbol()(string)
  is: CORN
  says: the held token is CORN
  for:
  - evidence-2
  - what
- id: notpaused
  call: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  fn: paused()(bool)
  is: false
  says: the distributor is not paused
  for:
  - what
  - notes
- id: signercode
  code: "0x18eafffa3238251e5cdd1293e61218849fd64916"
  is: empty
  says: the signer has no code at the block, so its ECDSA key is what authorises claims
  for:
  - what
  - notes
- id: sync
  source: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 213
  - 215
  has: function syncLegionAddresses() external onlyLegion {
  says: syncLegionAddresses carries the onlyLegion modifier
  for:
  - action
  - justification
  - admin
  - evidence-3
- id: reload
  source: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 285
  - 290
  has: s_tokenDistributorConfig.legionSigner = ILegionAddressRegistry(s_tokenDistributorConfig.addressRegistry)
  says: syncing reloads the stored signer from the registry's LEGION_SIGNER entry
  for:
  - action
  - justification
  - admin
  - evidence-3
- id: regsigner
  call: "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  fn: getLegionAddress(bytes32)(address)
  args:
  - "0x4c4547494f4e5f5349474e455200000000000000000000000000000000000000"
  is: "0x18eafffa3238251e5cdd1293e61218849fd64916"
  says: the registry's LEGION_SIGNER is the same signer the distributor stores
  for:
  - notes
- id: withdraw
  source: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 127
  - 133
  has: function emergencyWithdraw(address receiver, address token, uint256 amount) external onlyLegion {
  says: the Legion bouncer can withdraw any amount of any token to any receiver
  for:
  - action
  - evidence-3
  - justification
- id: pause
  source: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 218
  - 220
  has: function pause() external onlyLegion {
  says: the Legion bouncer can pause claims
  for:
  - evidence-3
  - action
- id: setaddr
  source: "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  file: src/LegionAddressRegistry.sol
  lines:
  - 47
  - 52
  has: function setLegionAddress(bytes32 id, address updatedAddress) external onlyOwner {
  says: the registry owner can set a new Legion signer address
  for:
  - action
  - justification
- id: regowner
  call: "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  fn: owner()(address)
  is: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  says: the registry owner is the Legion bouncer
  for:
  - action
  - admin
- id: bounceowner
  call: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  fn: owner()(address)
  is: "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  says: the bouncer's owner is the Safe 0x17c6…c63b
  for:
  - action
- id: funcall
  source: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  file: src/LegionBouncer.sol
  lines:
  - 56
  - 57
  has: function functionCall(address target, bytes memory data) external onlyRoles(BROADCASTER_ROLE) {
  says: a broadcaster calls the registry and the distributor through the bouncer
  for:
  - action
- id: safe
  call: "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe that owns the bouncer needs two signatures
  for:
  - notes
- id: signernonce
  nonce: "0x18eafffa3238251e5cdd1293e61218849fd64916"
  is: 0
  says: the signer account has sent no transaction at the block
  for:
  - notes
- id: forged
  call: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  data: "0x57e72d9f0000000000000000000000000000000000000000002bf913003271eb16b800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000418e7146edb06541c481b4385199830438a03d6aa2e6783350fcab07e672ae3c444a3ee75087246c4aaf032303d4774e608ad8abb49fdba36fd9c80c826c7c8e5f1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004101a92d54ddd183f9feeb849d7cdf35d1e454ddd003a5bd385b0a798c8eeba94112aeb713d6a78d55d638aab4c01ade9be02ec3db7fb060a88f8e8f874da760b41b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x3333333333333333333333333333333333333333"
  override:
    "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6":
      stateDiff:
        "0x000000000000000000000000000000000000000000000000000000000000000b": "0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266"
  is: "0x"
  says: with the stored signer (slot 11) replaced by a test key, a fresh address claims the whole balance with that key's two signatures
  for:
  - what
  - evidence-1
  - justification
- id: forged-real
  call: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  data: "0x57e72d9f0000000000000000000000000000000000000000002bf913003271eb16b800000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000de0b6b3a7640000000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000001c000000000000000000000000000000000000000000000000000000000000000418e7146edb06541c481b4385199830438a03d6aa2e6783350fcab07e672ae3c444a3ee75087246c4aaf032303d4774e608ad8abb49fdba36fd9c80c826c7c8e5f1b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004101a92d54ddd183f9feeb849d7cdf35d1e454ddd003a5bd385b0a798c8eeba94112aeb713d6a78d55d638aab4c01ade9be02ec3db7fb060a88f8e8f874da760b41b00000000000000000000000000000000000000000000000000000000000000"
  from: "0x3333333333333333333333333333333333333333"
  reverts_with: "0x7bae8416"
  says: the same claim against the real signer reverts with LegionSale__InvalidSignature, so the signer's key is what decides
  for:
  - what
  - evidence-1
- id: inuse
  logs: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  topic: "0x2d5e35638cf358db0cb3c0b403fecdecfd5660da5ec0ce5d29106ee59da69a6c"
  from: 26637001
  to: 26647000
  count: 2
  says: two TokenAllocationClaimed events in blocks 26,637,001 to 26,647,000
  for:
  - notes
- id: upgrade-call
  call: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  data: "0x4f1ef286000000000000000000000000444444444444444444444444444444444444444400000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000"
  from: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  reverts: true
  says: upgradeToAndCall sent to the clone by the Legion bouncer reverts
  for:
  - evidence-3
  - notes
  - upgradeable
  - justification
- id: upgrade-to
  call: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  data: "0x3659cfe60000000000000000000000004444444444444444444444444444444444444444"
  from: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  reverts: true
  says: upgradeTo sent to the clone by the Legion bouncer reverts
  for:
  - evidence-3
  - notes
  - upgradeable
  - justification
- id: sync-other
  call: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  data: "0x0a636d5b"
  from: "0x3333333333333333333333333333333333333333"
  reverts_with: "0xb1a7cd18"
  says: syncLegionAddresses from another address reverts with LegionSale__NotCalledByLegion
  for:
  - notes
  - action
- id: sync-bouncer
  call: "0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6"
  data: "0x0a636d5b"
  from: "0x4a7aca57a685c9e893f60a716415e5e588500533"
  is: "0x"
  says: syncLegionAddresses from the Legion bouncer succeeds
  for:
  - notes
  - action
  - evidence-3
- id: owners
  call: "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  data: "0xa0e67e2b"
  is: "0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000003000000000000000000000000a09b3e9b8be17cfb327adfb9f7756311ecff34d3000000000000000000000000c175208f1c2b69e1d03eee8570bf18c0efe58f4f00000000000000000000000005966f6bd4dcb360aeb673fbb70a26d390dd3925"
  says: the Safe has three owners (getOwners)
  for:
  - notes
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimTokenAllocation requires two ECDSA signatures from legionSigner (lines 311-325, 379-387); forged-key simulation claims the 53,160,030 CORN held; live: supplied, unpaused"
  claims: "c5b5eea3e30c224302e7be19c1ce58c31fed6777b2aefb2374fe732eee0e7658"
related: [legiontokendistributor-2d3d95f3-distributor-claim-signer, legiontokendistributor-434c5622-distributor-claim-signer, legiontokendistributor-ed3148df-distributor-claim-signer, legiontokendistributor-f4ba771a-distributor-claim-signer, legiontokendistributor-f9b03154-distributor-claim-signer, legiontokendistributor-bbe830d5-rotate-signer-before-migrating]
---

## What happens

LegionTokenDistributor pays an investor's token allocation when the caller brings two ECDSA signatures from Legion's signer. A quantum attacker who recovers that key can claim any amount of the unclaimed tokens the distributor holds, paid to themselves.

## Evidence

- [claimTokenAllocation](https://etherscan.io/address/0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127#code) checks two ECDSA signatures over the caller and the amount against Legion's stored signer; with a test key as signer, one claim takes the whole remaining balance.
- At block 26,647,000 the [distributor](https://etherscan.io/address/0x1883a4c5c73caefafe0e6a9d07b54d6d8a9200e6) holds 53,160,030 CORN, the unclaimed allocation, with tokens supplied and claims unpaused.
- Legion's [bouncer](https://etherscan.io/address/0x4a7aca57a685c9e893f60a716415e5e588500533#code) can pause claims, withdraw the tokens and install a new ECDSA signer; the clone itself cannot be upgraded.

## Reviewer notes

### Mechanism

The clone delegates to LegionTokenDistributor 0x5a3f0f42…f127. claimTokenAllocation(claimAmount, investorVestingConfig, claimSignature, vestingSignature) (lines 136-195) checks the vesting config, then _verifyCanClaimTokenAllocation (lines 365-375: tokensSupplied true and the caller has not settled), then _verifyValidPosition (lines 379-387) recovers (msg.sender, address(this), block.chainid, claimAmount) with ECDSA and requires legionSigner, then _verifyValidVestingPosition (lines 311-325) does the same over the vesting config. A forged signer key signs both; tokenAllocationOnTGERate = 1e18 pays the whole claimAmount to msg.sender at line 193 (the rest goes to a new vesting contract for msg.sender at line 188). totalAmountClaimed is incremented at line 164.

### Checks

- Header facts from tools/new_finding.py at block 26,647,000: 44-byte clone of 0x5a3f…f127, verified; value.usd 0 because CORN is not in tools/tokens.json; it holds 53,160,030 CORN (balanceOf check) = 114,429,574 total − 61,269,544 already claimed (config check). Not paused (paused check). value.usd misses these sale tokens, which are not in the price list, so whose stays empty; they are investors' unclaimed allocations.
- Live: tokens supplied, not paused and tokens left. Two claims landed in the last 10,000 blocks.
- Simulated at the block from a fresh address: with slot 11 (legionSigner) set to a test key, claimTokenAllocation for the whole CORN balance at a TGE rate of 1e18 succeeds; with the real signer the same call reverts with LegionSale__InvalidSignature.
- The signer 0x18ea…4916 has no code and nonce 0 and equals the registry's LEGION_SIGNER; this clone stores it (config check). The registry owner is the bouncer 0x4a7a…0533, owned by the Safe 0x17c6…c63b (threshold 2, three owners); syncLegionAddresses reverts from another address and succeeds from the bouncer (sync checks). A new signer is still an ECDSA key, so the fix is a new distributor the bouncer moves the tokens to with emergencyWithdraw (MEDIUM, step 3: a new deployment).
- Family: 74 addresses run this code by the study's family table, which counts 4 holding value on 2026-11-20 at the study's prices. The six funded clones filed together each have a card (related); the other copies were not read for this card; 0xbbe8…7555 has a migration-notice card on the same code.
- Upgrade: upgradeToAndCall and upgradeTo sent from the bouncer to the clone both revert at the block (upgrade checks).

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
- 2026-12-17: confirmed for #3272 by parithosh:01a25a43-beea.
