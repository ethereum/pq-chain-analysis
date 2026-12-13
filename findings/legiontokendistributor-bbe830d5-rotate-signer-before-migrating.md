---
id: legiontokendistributor-bbe830d5-rotate-signer-before-migrating
format: 2
title: Legion token claims stop if Legion's signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless Legion's signer account takes real code, and Legion can install a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xbbe830d5b5377c1bdedd94e87c0fb1cfd45f7555'
  name: LegionTokenDistributor
  project: legion
  code: verified
  code_url: https://etherscan.io/address/0xbbe830d5b5377c1bdedd94e87c0fb1cfd45f7555#code
  copies: 74
  family: 902889699b0872f1eba135c6a7c7312b
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new LEGION_SIGNER in the registry and call syncLegionAddresses before moving the signer's account
  to real code.
evidence_level: source
checks:
- id: clone
  bytecode: '0xbbe830d5b5377c1bdedd94e87c0fb1cfd45f7555'
  has: 735a3f0f420b42bfdba1e7dd65eb9b44e9b54af1275af4
  says: the address delegates every call to the fixed implementation 0x5a3f…f127
  for:
  - upgradeable
- id: size
  code: '0xbbe830d5b5377c1bdedd94e87c0fb1cfd45f7555'
  is: contract
  bytes: 44
  says: the address is a 44-byte clone with no storage-based upgrade path
  for:
  - upgradeable
- id: name
  source: '0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127'
  file: src/distribution/LegionTokenDistributor.sol
  line: 37
  has: contract LegionTokenDistributor is
  says: the code that runs is LegionTokenDistributor
  for:
  - name
- id: author
  source: '0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127'
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 32
  - 34
  has: '@author Legion'
  says: the verified source names Legion as its author
  for:
  - project
- id: purpose
  source: '0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127'
  file: src/distribution/LegionTokenDistributor.sol
  line: 34
  has: Manages the distribution of ERC20 tokens sold through the Legion Protocol.
  says: the contract distributes tokens sold to investors
  for:
  - whose
- id: payout
  source: '0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127'
  file: src/distribution/LegionTokenDistributor.sol
  line: 193
  has: SafeTransferLib.safeTransfer(tokenDistributorConfig.askToken, msg.sender, amountToDistributeOnClaim);
  says: a claim pays the investor who calls it
  for:
  - whose
- id: claim
  source: '0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127'
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 381
  - 387
  has: if (_data.recover(_signature) != s_tokenDistributorConfig.legionSigner) { revert Errors.LegionSale__InvalidSignature(_signature);
  says: the claim signature is recovered with ECDSA and must equal the stored Legion signer
  for:
  - evidence-1
  - justification
  - what
- id: vest
  source: '0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127'
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 319
  - 325
  has: if (_data.recover(_vestingSignature) != s_tokenDistributorConfig.legionSigner) {
  says: the vesting signature is recovered with ECDSA and must equal the stored Legion signer
  for:
  - evidence-1
  - justification
  - what
- id: notsupplied
  source: '0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127'
  file: src/distribution/LegionTokenDistributor.sol
  line: 370
  has: if (!s_tokenDistributorConfig.tokensSupplied) revert Errors.LegionSale__TokensNotSupplied();
  says: claims revert until the tokens are supplied
  for:
  - what
- id: keyholder
  source: '0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127'
  file: src/interfaces/distribution/ILegionTokenDistributor.sol
  lines:
  - 64
  - 65
  has: // Signer address of Legion. address legionSigner;
  says: the signer key is Legion's
  for:
  - action
  - what
- id: sync
  source: '0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127'
  file: src/distribution/LegionTokenDistributor.sol
  lines:
  - 213
  - 290
  has: s_tokenDistributorConfig.legionSigner = ILegionAddressRegistry(s_tokenDistributorConfig.addressRegistry)
    .getLegionAddress(Constants.LEGION_SIGNER_ID);
  says: syncLegionAddresses, callable by the Legion bouncer, reloads the signer from the registry
  for:
  - action
  - evidence-2
  - justification
  - what
- id: config
  call: '0xbbe830d5b5377c1bdedd94e87c0fb1cfd45f7555'
  fn: distributorConfiguration()(uint16,uint16,bool,uint256,uint256,address,address,address,address,address,address,address)
  is:
  - 0
  - 0
  - false
  - '49007427000000000000000000'
  - 0
  - '0x9b7ed9757e0e97e11427377fed3bb46f92d53ce9'
  - '0x17c61f4a7f41b96eb9c0d8805255b8411387c63b'
  - '0x4a7aca57a685c9e893f60a716415e5e588500533'
  - '0x17c61f4a7f41b96eb9c0d8805255b8411387c63b'
  - '0x17c61f4a7f41b96eb9c0d8805255b8411387c63b'
  - '0x18eafffa3238251e5cdd1293e61218849fd64916'
  - '0x58ddd0816120cab3e646dd57b9722b016552aed7'
  says: tokens not supplied, nothing claimed; signer 0x18ea…4916, bouncer 0x4a7a…0533, registry 0x58dd…aed7, project
    admin the Safe 0x17c6…c63b
  for:
  - evidence-1
  - what
- id: notpaused
  call: '0xbbe830d5b5377c1bdedd94e87c0fb1cfd45f7555'
  fn: paused()(bool)
  is: false
  says: the distributor is not paused
  for:
  - notes
- id: signercode
  code: '0x18eafffa3238251e5cdd1293e61218849fd64916'
  is: empty
  says: the signer has no code at the block
  for:
  - notes
- id: regsigner
  call: '0x58ddd0816120cab3e646dd57b9722b016552aed7'
  fn: getLegionAddress(bytes32)(address)
  args:
  - '0x4c4547494f4e5f5349474e455200000000000000000000000000000000000000'
  is: '0x18eafffa3238251e5cdd1293e61218849fd64916'
  says: the registry's LEGION_SIGNER is the same signer
  for:
  - notes
- id: setaddr
  source: '0x58ddd0816120cab3e646dd57b9722b016552aed7'
  file: src/LegionAddressRegistry.sol
  lines:
  - 47
  - 52
  has: function setLegionAddress(bytes32 id, address updatedAddress) external onlyOwner {
  says: the registry's owner can set a new address for any id
  for:
  - action
  - evidence-2
  - justification
- id: regowner
  call: '0x58ddd0816120cab3e646dd57b9722b016552aed7'
  fn: owner()(address)
  is: '0x4a7aca57a685c9e893f60a716415e5e588500533'
  says: the registry's owner is the Legion bouncer
  for:
  - action
  - evidence-2
  - justification
- id: bounceowner
  call: '0x4a7aca57a685c9e893f60a716415e5e588500533'
  fn: owner()(address)
  is: '0x17c61f4a7f41b96eb9c0d8805255b8411387c63b'
  says: the bouncer's owner is the Safe 0x17c6…c63b
  for:
  - action
  - evidence-2
- id: funcall
  source: '0x4a7aca57a685c9e893f60a716415e5e588500533'
  file: src/LegionBouncer.sol
  lines:
  - 56
  - 57
  has: function functionCall(address target, bytes memory data) external onlyRoles(BROADCASTER_ROLE) { target.functionCall(data);
  says: a broadcaster calls the registry and the distributor through the bouncer
  for:
  - action
- id: grant
  source: '0x4a7aca57a685c9e893f60a716415e5e588500533'
  file: lib/solady/src/auth/OwnableRoles.sol
  line: 207
  has: function grantRoles(address user, uint256 roles) public payable virtual onlyOwner {
  says: the bouncer's owner can grant the broadcaster role
  for:
  - action
- id: threshold
  call: '0x17c61f4a7f41b96eb9c0d8805255b8411387c63b'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 signatures
  for:
  - evidence-2
- id: owners
  call: '0x17c61f4a7f41b96eb9c0d8805255b8411387c63b'
  fn: getOwners()(address[])
  is:
  - '0xa09b3e9b8be17cfb327adfb9f7756311ecff34d3'
  - '0xc175208f1c2b69e1d03eee8570bf18c0efe58f4f'
  - '0x05966f6bd4dcb360aeb673fbb70a26d390dd3925'
  says: the Safe has 3 owners
  for:
  - notes
- id: safenonce
  call: '0x17c61f4a7f41b96eb9c0d8805255b8411387c63b'
  fn: nonce()(uint256)
  is: 556
  says: the Safe has executed 556 transactions, so it is in use
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-bbe830d5, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Legion token distributor clone: claims need Legion''s signer (ECDSA); Legion''s registry via
    a 2-of-3 Safe bouncer can install a new signer. Claim path dormant (tokens not supplied). PQ-17 INFORMATIONAL.
    Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims recover with ECDSA against Legion's stored signer, no 1271; the registry owner (bouncer, 2-of-3 Safe) can set a new signer and sync it. Dormant claim path stated as such. PQ-17 INFORMATIONAL fits."
  claims: "6765a1045f83863e37083575d122392ae78e02271ac01ca9a2abb977183edb83"
- who: "skylenet:T-01a26bac-af94-7449-be75-3f3557f17c7c, Z.ai GLM"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claims and vesting both require the stored Legion signer's ECDSA recovery, read in the verified distributor source with the registry sync path checked"
  claims: "6aab031d8a9aab5e0fe88eaaea7cf24522cbf04ec03815687556d9014344476b"
related: []
---

## What happens

Investors claim tokens here only with two signatures by Legion's signer key, checked with ECDSA. The project has not supplied the tokens yet, so no claim works today. If the signer's account takes real code, claims fail until Legion installs a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [_verifyValidPosition and _verifyValidVestingPosition](https://etherscan.io/address/0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127#code) recover each signature with ECDSA and require Legion's stored signer.
- [syncLegionAddresses](https://etherscan.io/address/0x5a3f0f420b42bfdba1e7dd65eb9b44e9b54af127#code) reloads the signer from Legion's registry, whose owner is Legion's bouncer, owned by a 2-of-3 Safe.

## Reviewer notes

### Mechanism

This address is a 44-byte clone that delegates every call to the fixed implementation 0x5a3f…f127. claimTokenAllocation (lines 136-195) first requires tokensSupplied (line 370), then _verifyValidPosition (lines 379-388) and _verifyValidVestingPosition (lines 311-326) recover the claim and vesting signatures with OpenZeppelin ECDSA and revert unless each equals s_tokenDistributorConfig.legionSigner. At the block that signer is 0x18ea…4916, an account with no code and nonce 0, the same address the registry holds under LEGION_SIGNER. The signer is replaced by syncLegionAddresses (lines 213-215, onlyLegion, the bouncer 0x4a7a…0533), which reloads it from the registry 0x58dd…aed7. The registry's setLegionAddress is onlyOwner, and its owner is the bouncer. The bouncer's functionCall needs BROADCASTER_ROLE; its owner, the Safe 0x17c6…c63b (2-of-3, nonce 556), holds no role at the block but can grant one with grantRoles. tokensSupplied is false and totalAmountClaimed is 0; the project admin (the same Safe) can still call supplyTokens, and the contract is not paused, so the claim path is dormant, not closed.

### Checks

- Header facts: this address alone, at block 26,438,999; 74 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: both checks compare the recovered address directly (lines 323 and 385).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover plainly (ECDSA.sol line 181), forwarding all gas.
- Ruled out: the replay 0x4401c6a5…63b5 is a claim on another copy (0xf9b03154…d95e) with the same signer; it succeeds under EIP-8151 and fails only with code at the signer. It is not cited, because it does not call this address.
- Ruled out: the signer key being unset or already a contract: it is set and has no code at the block.
- Ruled out: a closed path: no tokens supplied yet, but the project admin can supply them and the contract is not paused.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
