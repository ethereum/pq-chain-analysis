---
id: legiontokendistributor-f4ba771a-distributor-claim-signer
format: 2
title: Forged Legion claim signature can take unclaimed sale tokens
status: candidate
severity: MEDIUM
justification: A forged signer signature claims any amount of the unclaimed tokens held; the fix needs a new distributor.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-17
block: 26647000
contract:
  address: "0xf4ba771ac24d4d54ebfb44ba512125aa6ae6c2ac"
  name: "LegionTokenDistributor"
  project: legion
  label:
  code: verified
  code_url: https://etherscan.io/address/0xf4ba771ac24d4d54ebfb44ba512125aa6ae6c2ac#code
  proxy_of:
  copies: 74
  family: 902889699b0872f1eba135c6a7c7312b
  upgradeable: "no"
  admin: "0x4a7aca57a685c9e893f60a716415e5e588500533"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Deploy a new distributor with a post-quantum claim check and move the remaining tokens to it.
evidence_level: source
checks:
- id: clone
  bytecode: "0xf4ba771ac24d4d54ebfb44ba512125aa6ae6c2ac"
  has: 735a3f0f420b42bfdba1e7dd65eb9b44e9b54af1275af4
  says: the address delegates every call to the fixed implementation 0x5a3f…f127
  for:
  - upgradeable
- id: size
  code: "0xf4ba771ac24d4d54ebfb44ba512125aa6ae6c2ac"
  is: contract
  bytes: 44
  says: the address is a 44-byte clone with no storage-based upgrade path
  for:
  - upgradeable
- id: no-upgrade
  selector: "0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the implementation the clone runs has no upgrade function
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
  says: the claim checks only that tokens are supplied and the caller has not settled; claimAmount has no cap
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
  - whose
- id: config
  call: "0xf4ba771ac24d4d54ebfb44ba512125aa6ae6c2ac"
  fn: distributorConfiguration()(uint16,uint16,bool,uint256,uint256,address,address,address,address,address,address,address)
  is:
  - 0
  - 0
  - true
  - "49007427000000000000000000"
  - "46474359999999999999999529"
  - "0xdefa1d21c5f1cbeac00eeb54b44c7d86467cc3a3"
  - "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  - "0x4a7aca57a685c9e893f60a716415e5e588500533"
  - "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  - "0x17c61f4a7f41b96eb9c0d8805255b8411387c63b"
  - "0x18eafffa3238251e5cdd1293e61218849fd64916"
  - "0x58ddd0816120cab3e646dd57b9722b016552aed7"
  says: tokens supplied, 2,588,622.56 unclaimed; signer 0x18ea…4916, bouncer 0x4a7a…0533, registry 0x58dd…aed7
  for:
  - what
  - evidence-1
  - evidence-2
  - justification
  - admin
- id: held
  call: "0xdefa1d21c5f1cbeac00eeb54b44c7d86467cc3a3"
  fn: balanceOf(address)(uint256)
  args:
  - "0xf4ba771ac24d4d54ebfb44ba512125aa6ae6c2ac"
  is: "2588622555555555555556026"
  says: the distributor holds 2,588,622.56 ALMANAK at the block, the unclaimed allocation
  for:
  - evidence-2
  - what
  - whose
  - justification
- id: symbol
  call: "0xdefa1d21c5f1cbeac00eeb54b44c7d86467cc3a3"
  fn: symbol()(string)
  is: ALMANAK
  says: the held token is ALMANAK
  for:
  - evidence-2
  - what
- id: notpaused
  call: "0xf4ba771ac24d4d54ebfb44ba512125aa6ae6c2ac"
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
  - 290
  has: s_tokenDistributorConfig.legionSigner = ILegionAddressRegistry(s_tokenDistributorConfig.addressRegistry)
  says: syncLegionAddresses, callable by the Legion bouncer, reloads the signer from the registry
  for:
  - action
  - justification
  - admin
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
sources:
- who: "skylenet:T-01a2824c-d277-7730-9dc6-3e689894cfad, DeepSeek"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews: []
related: [legiontokendistributor-bbe830d5-rotate-signer-before-migrating]
---

## What happens

LegionTokenDistributor pays an investor's token allocation when the caller brings two ECDSA signatures from Legion's signer. A quantum attacker who recovers that key can claim any amount of the unclaimed tokens the distributor holds, paid to themselves.

## Evidence

- [claimTokenAllocation](https://etherscan.io/address/0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127#code) recovers the stored Legion signer from the caller and claimAmount with ECDSA and has no cap on the amount.
- At block 26,647,000 the [distributor](https://etherscan.io/address/0xf4ba771ac24d4d54ebfb44ba512125aa6ae6c2ac) holds 2,588,622.56 ALMANAK, the unclaimed allocation, with tokens supplied and claims unpaused.
- Legion's [bouncer](https://etherscan.io/address/0x4a7aca57a685c9e893f60a716415e5e588500533#code) can set a new signer through the registry, but the clone itself cannot be upgraded.

## Reviewer notes

### Mechanism

The clone delegates to LegionTokenDistributor 0x5a3f0f42…f127. claimTokenAllocation(claimAmount, investorVestingConfig, claimSignature, vestingSignature) (lines 136-196) checks the vesting config, then _verifyCanClaimTokenAllocation (lines 365-375: tokensSupplied true and the caller has not settled; no comparison with totalAmountToDistribute), then _verifyValidPosition (lines 379-387) recovers (msg.sender, address(this), block.chainid, claimAmount) with ECDSA and requires legionSigner, then _verifyValidVestingPosition (lines 311-325) does the same over the vesting config. A forged signer key signs both; tokenAllocationOnTGERate = 1e18 pays the whole claimAmount to msg.sender at line 193 (the rest goes to a new vesting contract for msg.sender at line 188). totalAmountClaimed is only incremented at line 164, never bounded.

### Checks

- Header facts from tools/new_finding.py at block 26,647,000: 44-byte clone of 0x5a3f…f127, verified; value.usd 0 because ALMANAK is not in tools/tokens.json; it holds 2,588,622.56 ALMANAK (balanceOf check) = 49,007,427 total − 46,474,360 already claimed (config check). Not paused (paused check).
- The signer 0x18ea…4916 has no code and nonce 0; the registry's LEGION_SIGNER is the same address. The registry owner is the bouncer 0x4a7a…0533, whose owner is the 2-of-3 Safe 0x17c6…c63b; a broadcaster calls syncLegionAddresses through the bouncer. Rotating the key keeps ECDSA; a new distributor deployment is needed.
- Family: 74 copies run this code (LegionTokenDistributor, study copies data); 47 have tokens supplied. Six funded clones hold real tokens: 0x1883…00e6 (CORN), 0x2d3d…4d71 (RESOLV), 0xf9b0…95e (TRIA), 0x434c…191b (TEN), 0xeD31…578D (VOOI) and 0xf4Ba…c2ac (ALMANAK), each filed. The other 41 supplied clones hold only MockToken (MOCK) or Mock Token (MTK) test tokens. 0xbbe8…555 has a migration-notice card on the same code.
- Ruled out: the claim needs tokens supplied and the caller not settled; both hold for a fresh address here. The implementation has no upgrade function and the clone has no admin slot.

### History

- 2026-12-17: filed from discover task #3241 at block 26,647,000.
