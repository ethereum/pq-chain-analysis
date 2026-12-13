---
id: hvmtlactivated-4de566ac-rotate-signer-before-migrating
format: 2
title: HV-MTL activation signer must rotate its key before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer moves its account to real code; the owner can replace the key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x4de566ac60e83015156cfd5c180f4bcad320a56d'
  name: HVMTLActivated
  code: verified
  code_url: https://etherscan.io/address/0x18d69aeaf7054edf8628d5246e2a468592d26371#code
  proxy_of: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf5d2fe3edbc2239d446f620236d50901b12631fd'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setAuthorizedSigner before the signer's account moves to real code.
evidence_level: source
checks:
- id: impl-slot
  storage: '0x4de566ac60e83015156cfd5c180f4bcad320a56d'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x00000000000000000000000018d69aeaf7054edf8628d5246e2a468592d26371'
  says: the EIP-1967 slot names the logic 0x18d69aea, whose verified source is HVMTLActivated
  for:
  - evidence-1
  - what
- id: flag-guard
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: HVMTLActivated.sol
  line: 159
  has: if (!isMintingActive) revert MintingNotActive();
  says: mintBatch reverts while the minting flag is off
  for:
  - evidence-3
  - what
- id: recover
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: HVMTLActivated.sol
  lines:
  - 163
  - 164
  has: address signer = _recoverSigner(messageHash, signature);
  says: mintBatch recovers the signer of the mint request
  for:
  - evidence-1
  - what
- id: compare
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: HVMTLActivated.sol
  line: 165
  has: if (signer != authorizedSigner) revert InvalidSignature();
  says: the recovered address must equal the stored authorizedSigner, else the mint reverts
  for:
  - evidence-1
  - justification
  - what
- id: recover-lib
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: HVMTLActivated.sol
  lines:
  - 303
  - 306
  has: return ECDSA.recoverCalldata(messageHash, signature);
  says: the recovery is Solady's ECDSA.recoverCalldata on a 65-byte signature
  for:
  - evidence-1
  - what
- id: ecdsa-gas
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: ECDSA.sol
  line: 104
  has: result := mload(staticcall(gas(), 1, 0x00, 0x80, 0x01, 0x20))
  says: recoverCalldata calls the ecrecover precompile with all remaining gas
  for:
  - notes
- id: ecdsa-empty
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: ECDSA.sol
  lines:
  - 87
  - 109
  has: if returndatasize() { break }
  says: recoverCalldata reverts InvalidSignature unless the precompile returns an address
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: HVMTLActivated.sol
  lines:
  - 128
  - 130
  has: function setAuthorizedSigner(address signer) external onlyOwner { address oldSigner = authorizedSigner; authorizedSigner
    = signer;
  says: setAuthorizedSigner, owner only, stores a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: flag-setter
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: HVMTLActivated.sol
  lines:
  - 135
  - 136
  has: function setIsMintingActive(bool active) external onlyOwnerOrRoles(ADMIN_ROLE) { isMintingActive = active;
  says: the owner or an admin-role account sets the minting flag
  for:
  - evidence-3
  - what
- id: og-owner
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: HVMTLActivated.sol
  lines:
  - 169
  - 170
  has: if (tokenOwner != mintToWallet) revert NotTokenOwner();
  says: each original token must belong to the wallet that receives the activated one
  for:
  - whose
- id: burn-mint
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: HVMTLActivated.sol
  lines:
  - 183
  - 184
  has: IOGHVMTL(ogHvmtl).burn(hvIds[i]); _mint(mintToWallet, hvIds[i]);
  says: the mint burns the holder's original token and mints the same id to the holder
  for:
  - what
  - whose
- id: only-owner
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: Ownable.sol
  lines:
  - 151
  - 155
  has: if iszero(eq(caller(), sload(_OWNER_SLOT))) {
  says: onlyOwner reverts unless the caller is the stored owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: upgrade-auth
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: HVMTLActivated.sol
  line: 259
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: only the owner may authorize an upgrade
  for:
  - notes
- id: upgrade-fn
  source: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  file: UUPSUpgradeable.sol
  lines:
  - 69
  - 75
  has: _authorizeUpgrade(newImplementation);
  says: upgradeToAndCall replaces the logic after that authorization
  for:
  - notes
- id: og-burn-guard
  source: '0x4b15a9c28034dc83db40cd810001427d3bd7163d'
  file: HVMTL.sol
  lines:
  - 295
  - 311
  has: if (isContractBurnEnabled && minters[_msgSender()]) {
  says: the original contract lets a contract burn only while contract burn is on and it is a listed minter
  for:
  - evidence-3
  - what
- id: og-gate
  source: '0x4b15a9c28034dc83db40cd810001427d3bd7163d'
  file: HVMTL.sol
  lines:
  - 277
  - 287
  has: if (_isValidAgainstRegistry(msg.sender)) {
  says: the original contract checks the burning caller against its registry when the registry is active
  for:
  - evidence-3
  - what
- id: signer
  call: '0x4de566ac60e83015156cfd5c180f4bcad320a56d'
  fn: authorizedSigner()(address)
  is: '0x5d7328564149e211ce9b14bbe092847d952c13cc'
  says: the stored signer at the block is 0x5d73
  for:
  - what
- id: signer-code
  code: '0x5d7328564149e211ce9b14bbe092847d952c13cc'
  is: empty
  says: the signer's account has no code at the block, so its signatures recover
  for:
  - what
- id: owner
  call: '0x4de566ac60e83015156cfd5c180f4bcad320a56d'
  fn: owner()(address)
  is: '0xf5d2fe3edbc2239d446f620236d50901b12631fd'
  says: the owner at the block is 0xf5d2
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: owner-code
  code: '0xf5d2fe3edbc2239d446f620236d50901b12631fd'
  is: empty
  says: the owner's account has no code at the block, so a key holds it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint-flag
  call: '0x4de566ac60e83015156cfd5c180f4bcad320a56d'
  fn: isMintingActive()(bool)
  is: false
  says: the minting flag is off at the block
  for:
  - evidence-3
  - what
- id: og
  call: '0x4de566ac60e83015156cfd5c180f4bcad320a56d'
  fn: ogHvmtl()(address)
  is: '0x4b15a9c28034dc83db40cd810001427d3bd7163d'
  says: the original HV-MTL contract this proxy burns from is 0x4b15a9c2
  for:
  - evidence-3
  - what
- id: og-left
  call: '0x4b15a9c28034dc83db40cd810001427d3bd7163d'
  fn: totalSupply()(uint128)
  is: 12901
  says: 12,901 original tokens are not burned, so still open to activation
  for:
  - evidence-3
  - what
- id: og-burn-on
  call: '0x4b15a9c28034dc83db40cd810001427d3bd7163d'
  fn: isContractBurnEnabled()(bool)
  is: true
  says: the original contract allows burns by listed contracts at the block
  for:
  - evidence-3
  - what
- id: og-minter
  call: '0x4b15a9c28034dc83db40cd810001427d3bd7163d'
  fn: minters(address)(bool)
  args:
  - '0x4de566ac60e83015156cfd5c180f4bcad320a56d'
  is: true
  says: the original contract lists this proxy as a minter, which may burn
  for:
  - evidence-3
  - what
- id: og-registry
  call: '0x4b15a9c28034dc83db40cd810001427d3bd7163d'
  fn: isRegistryActive()(bool)
  is: true
  says: the original contract's registry gate is on at the block
  for:
  - evidence-3
  - what
- id: og-registry-addr
  call: '0x4b15a9c28034dc83db40cd810001427d3bd7163d'
  fn: registryAddress()(address)
  is: '0x2d3ebffce89a69529e25aee01cadf1549d8aa90e'
  says: the registry the original contract asks is 0x2d3ebffc
  for:
  - evidence-3
  - what
- id: og-allowed
  call: '0x2d3ebffce89a69529e25aee01cadf1549d8aa90e'
  fn: isAllowedOperator(address)(bool)
  args:
  - '0x4de566ac60e83015156cfd5c180f4bcad320a56d'
  is: true
  says: that registry allows this proxy as the caller of a burn
  for:
  - evidence-3
  - what
- id: no-1271a
  bytecode: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  has: 1626ba7e
  absent: true
  says: the logic's code does not hold the ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271b
  bytecode: '0x18d69aeaf7054edf8628d5246e2a468592d26371'
  has: 0b135d3f
  absent: true
  says: the logic's code does not hold the shifted ERC-1271 constant either
  for:
  - evidence-1
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-4de566ac, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: HVMTLActivated proxy: mintBatch burns original HV-MTL tokens and mints activated ones only on
    an ECDSA signature of the stored signer (Solady recover, no ERC-1271 path); the owner, a key without code, replaces
    it with setAuthorizedSigner. Dormant at the block: minting is switched off; the owner can switch it on, and
    the original contract still lets this proxy burn, so the path is not closed for good. PQ-17 INFORMATIONAL: replace
    the signer before its account takes real code. No correction by the reader. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintBatch reverts unless the Solady-recovered address is the stored signer; owner-only setAuthorizedSigner replaces it; stated dormant: minting off, the owner can switch it on, burns still allowed"
  claims: "42d2aeab0ead6e33a1bc01d2fd5dfd6374e76d8c6fa6fd26968c0f87cfadd3ed"
related: []
---

## What happens

This contract turns original HV-MTL tokens into activated ones when a stored signer approves the mint with ECDSA. Minting is switched off; the owner can reopen it. If the signer's account takes real code, minting stays refused until the owner sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [mintBatch](https://eth.blockscout.com/address/0x18d69aeaf7054edf8628d5246e2a468592d26371?tab=contract) reverts unless the address recovered with ECDSA equals the stored signer; the code has no ERC-1271 path.
- [setAuthorizedSigner](https://eth.blockscout.com/address/0x18d69aeaf7054edf8628d5246e2a468592d26371?tab=contract) lets the owner replace the signer, and the owner is a key without code.
- Minting is off today; [setIsMintingActive](https://eth.blockscout.com/address/0x18d69aeaf7054edf8628d5246e2a468592d26371?tab=contract) lets the owner switch it on, and the original contract still lets this one burn its 12,901 remaining tokens.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy for HVMTLActivated at 0x18d69aea. mintBatch (HVMTLActivated.sol, lines 152-190) is the only function that mints. It reverts unless isMintingActive (159), takes 1 to 200 ids (160-161), hashes (mintToWallet, hvIds, ampIds, ampAmounts) (163), recovers a 65-byte signature with Solady ECDSA.recoverCalldata (303-306; ECDSA.sol 87-109 forwards all gas and reverts when the precompile returns nothing) and reverts unless the result equals authorizedSigner (165). Each original token must belong to mintToWallet (167-171) and the caller must be that wallet, its Warm hot wallet or its delegate (173-175, 274-300). It burns each original token and mints the same id (182-185), then mints AMPs if any are named (187-189). The original contract lets this proxy burn only while isContractBurnEnabled and minters[proxy] hold (its HVMTL.sol, 295-311), and its registry gate applies to the burn (277-287). At the block: isMintingActive is false; signer 0x5d73 and owner 0xf5d2 have no code; the original contract has 12,901 tokens left, contract burn on, this proxy listed, and its active registry 0x2d3e allows this proxy. So the path is dormant on one flag. setAuthorizedSigner (128-132) and upgradeToAndCall (259) are owner-only; setIsMintingActive (135-138) is for the owner or the admin role, whose holders only logs would show. Under EIP-8151 a signer account with real code recovers nothing, recoverCalldata reverts, and every mint fails until the owner sets another signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with real code: the source has no isValidSignature, and the implementation's bytecode holds neither 1626ba7e nor 0b135d3f.
- Ruled out: a gas amount fixed in the code: recoverCalldata calls the precompile with all remaining gas (ECDSA.sol, line 104).
- Ruled out: a signature others already relied on: the signature is checked in the same call that uses it, so this is a notice.
- Ruled out: a mint without the signature: _mint is called only in mintBatch (line 184); the owner has no mint of its own.
- Ruled out: the implementation 0x18d69aea used on its own: its row was removed (initializers disabled, signer and owner unset); this card is the proxy that runs it.
- Ruled out: closed for good: the owner, a key without code, can switch minting on, replace the signer and upgrade; the original contract's burn guards pass for this proxy. Dormant, not closed.
- Ruled out: the AMPs contract's own minter check: reached only when a mint names AMPs (187-189); not read.
- Ruled out: an owner change after the block (the explorer shows a transferOwnership at block 26,479,663): the card states the owner at its own block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.
