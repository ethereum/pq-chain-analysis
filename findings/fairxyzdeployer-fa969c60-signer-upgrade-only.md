---
id: fairxyzdeployer-fa969c60-signer-upgrade-only
format: 2
title: Fair.xyz drop's fixed signer key stops working if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; only an upgrade replaces it, and senders
  cannot vouch.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfa969c60a78195c631787d4585ba15a07578c979'
  name: FairXYZDeployer
  project: fair-xyz
  code: verified
  code_url: https://etherscan.io/address/0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3#code
  proxy_of: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  copies: 1
  upgradeable: 'yes'
  admin: '0xc5a2f45ff2d4ca27e167600b5225c7e6e187d8c0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the Fair.xyz signer account without real code, or upgrade the beacon to a new signer key before that
  account takes real code.
evidence_level: source
checks:
- id: signer
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 95
  - 97
  has: address internal constant FairxyzSignerAddress = 0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71;
  says: the signer key is a constant in the implementation code
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint-check
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 710
  - 721
  has: if (messageHash.recover(signature) != FairxyzSignerAddress)
  says: mint recovers the signature and requires the fixed signer key unless released
  for:
  - evidence-1
  - justification
  - what
- id: uri-check
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 492
  - 505
  has: if (messageHash.recover(signature) != FairxyzSignerAddress)
  says: changeURI recovers the signature and requires the fixed signer key
  for:
  - evidence-1
  - evidence-3
  - justification
  - what
- id: uri-gate
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 497
  - 500
  has: if (!hasRole(SECOND_ADMIN_ROLE, msg.sender)) revert UnauthorisedUser(); // URI cannot be modified if it has
    been locked if (lockURI) revert AlreadyLockedURI();
  says: changeURI needs the second-admin role and an unlocked URI
  for:
  - what
- id: mint-order
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 687
  - 703
  has: if (currentMintedTokens >= dropData.phaseLimit) revert PhaseLimitEnd();
  says: mint stops at the active stage and phase limit before the signature check
  for:
  - what
- id: stage-floor
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 297
  - 298
  has: if (newStage.phaseLimit < _mintedTokens) revert TokenCountExceedsPhaseLimit();
  says: a new stage's limit cannot be below the minted count
  for:
  - what
- id: stage-cap
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 329
  - 330
  has: if (newStage.phaseLimit > tokensAvailable.maxTokens) revert PhaseLimitExceedsTokenCount();
  says: a new stage's limit cannot exceed maxTokens
  for:
  - what
- id: minted-write
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/ERC721xyzUpgradeable.sol
  lines:
  - 161
  - 166
  has: _mintedTokens = new_count;
  says: the only write to _mintedTokens is the increment in _mint
  for:
  - what
- id: maxmints
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 552
  - 556
  has: tokensAvailable.globalMintsPerWallet = newGlobalMaxMintsPerWallet;
  says: setGlobalMaxMints writes only the per-wallet limit, not maxTokens
  for:
  - notes
- id: release
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 561
  - 565
  has: signatureReleased = true;
  says: only a default admin can switch off the mint signature check
  for:
  - notes
- id: receiver
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 92
  - 93
  has: address internal constant FairxyzReceiverAddress = 0x1075266C86Cd9b1B021Af63e09102AF3D2DCBDb7;
  says: the Fair.xyz fee recipient is 0x1075...BDb7, one of the Safe's owners
  for:
  - notes
- id: team
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  line: 100
  has: bytes32 constant EIP712_NAME_HASH = keccak256("Fair.xyz");
  says: the EIP-712 domain names Fair.xyz
  for:
  - project
- id: ecdsa-zero
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns no address is an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'recover reverts with ECDSA: invalid signature when no address returns'
  for:
  - justification
  - what
- id: ecdsa-gas
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the precompile call sets no gas amount
  for:
  - notes
- id: no-1271
  selector: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 isValidSignature(bytes32,bytes)
  for:
  - what
- id: no-1271-legacy
  selector: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy isValidSignature(bytes,bytes)
  for:
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text makes ecrecover return nothing for real code and lets only the account's code vouch
  for:
  - justification
  - what
- id: proxy-code
  code: '0xfa969c60a78195c631787d4585ba15a07578c979'
  is: contract
  bytes: 822
  says: the address is the 822-byte BeaconProxy contract
  for:
  - notes
- id: beacon-slot
  storage: '0xfa969c60a78195c631787d4585ba15a07578c979'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x000000000000000000000000c02895b87f218e287a97581f4f308e06790350ec'
  says: the proxy's EIP-1967 beacon slot names 0xc028...50ec
  for:
  - notes
- id: beacon-impl
  call: '0xc02895b87f218e287a97581f4f308e06790350ec'
  fn: implementation()(address)
  is: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  says: the beacon's implementation is the FairXYZDeployer code checked here
  for:
  - notes
- id: beacon-owner
  call: '0xc02895b87f218e287a97581f4f308e06790350ec'
  fn: owner()(address)
  is: '0xc5a2f45ff2d4ca27e167600b5225c7e6e187d8c0'
  says: the beacon owner is the Safe 0xC5A2...d8C0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: beacon-upgrade-sel
  selector: '0xc02895b87f218e287a97581f4f308e06790350ec'
  fn: upgradeTo(address)
  says: the beacon has upgradeTo(address)
  for:
  - action
  - evidence-2
  - justification
  - what
- id: beacon-upgrade-owner
  call: '0xc02895b87f218e287a97581f4f308e06790350ec'
  fn: upgradeTo(address)()
  args:
  - '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  from: '0xc5a2f45ff2d4ca27e167600b5225c7e6e187d8c0'
  is: 0x
  says: the beacon owner can call upgradeTo at the block
  for:
  - action
  - evidence-2
  - what
- id: beacon-upgrade-other
  call: '0xc02895b87f218e287a97581f4f308e06790350ec'
  fn: upgradeTo(address)()
  args:
  - '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: 'Ownable: caller is not the owner'
  says: any other caller's upgradeTo reverts as not the owner
  for:
  - notes
- id: safe-code
  code: '0xc5a2f45ff2d4ca27e167600b5225c7e6e187d8c0'
  is: contract
  says: the beacon owner is a contract
  for:
  - evidence-2
- id: safe-threshold
  call: '0xc5a2f45ff2d4ca27e167600b5225c7e6e187d8c0'
  fn: getThreshold()(uint256)
  is: 2
  says: the Safe needs 2 of its owners to sign
  for:
  - action
  - evidence-2
  - justification
  - what
- id: safe-owners
  call: '0xc5a2f45ff2d4ca27e167600b5225c7e6e187d8c0'
  fn: getOwners()(address[])
  is:
  - '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  - '0x957794dce9f2079f99064bc9fb09b0ede4f6f690'
  - '0xd26632a9403f0cc471be1916a843e65192e59555'
  says: the Safe's owners are 0x1075..., 0x9577... and 0xd266...
  for:
  - action
  - evidence-2
  - what
- id: safe-nonce
  call: '0xc5a2f45ff2d4ca27e167600b5225c7e6e187d8c0'
  fn: nonce()(uint256)
  is: 27
  says: the Safe has executed 27 transactions
  for:
  - evidence-2
- id: owner1-nonce
  nonce: '0x1075266c86cd9b1b021af63e09102af3d2dcbdb7'
  min: 1
  says: owner 0x1075... has sent transactions
  for:
  - notes
- id: owner2-nonce
  nonce: '0x957794dce9f2079f99064bc9fb09b0ede4f6f690'
  min: 1
  says: owner 0x9577... has sent transactions
  for:
  - notes
- id: owner3-nonce
  nonce: '0xd26632a9403f0cc471be1916a843e65192e59555'
  min: 1
  says: owner 0xd266... has sent transactions
  for:
  - notes
- id: signer-code
  code: '0x7a6f5866f97034bb7153829bdaac1ffcb8facb71'
  is: empty
  says: the signer account has no code at the block
  for:
  - evidence-2
  - what
- id: signer-nonce
  nonce: '0x7a6f5866f97034bb7153829bdaac1ffcb8facb71'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: owner-code
  code: '0x7e335118109437dbf575ecec645fa8c762aaac8a'
  is: empty
  says: the contract owner account has no code
  for:
  - notes
- id: owner-nonce
  nonce: '0x7e335118109437dbf575ecec645fa8c762aaac8a'
  is: 5
  says: the contract owner account has sent 5 transactions
  for:
  - notes
- id: role-admin
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x7e335118109437dbf575ecec645fa8c762aaac8a'
  is: false
  says: the owner account holds no DEFAULT_ADMIN_ROLE
  for:
  - notes
- id: role-second
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd63b67fde00b77f1f54f050135a475665b815acd10a8e7fd785ba074846734a'
  - '0x7e335118109437dbf575ecec645fa8c762aaac8a'
  is: false
  says: the owner account holds no SECOND_ADMIN_ROLE
  for:
  - notes
- id: signature-released
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: signatureReleased()(bool)
  is: false
  says: signatureReleased is false at the block
  for:
  - notes
- id: lock-uri
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: lockURI()(bool)
  is: false
  says: lockURI is false at the block
  for:
  - evidence-3
  - what
- id: minted
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: viewMinted()(uint256)
  is: 9999
  says: 9,999 tokens have been minted
  for:
  - evidence-3
  - what
- id: max-tokens
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: tokensAvailable()(uint128,uint128)
  is:
  - 9999
  - 5
  says: maxTokens is 9,999 with a per-wallet limit of 5
  for:
  - evidence-3
  - what
- id: stages
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: totalStages()(uint256)
  is: 4
  says: there are four sale stages
  for:
  - evidence-3
  - what
- id: latest-stage
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: viewLatestStage()(uint256)
  is: 4
  says: all four sale stages have ended
  for:
  - evidence-3
  - what
- id: stage-now
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: viewCurrentStage()(uint256)
  reverts_with: '0xb7b24097'
  says: no sale stage is active at the block (SaleNotActive)
  for:
  - evidence-3
  - what
- id: mint-closed
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: mint(bytes,uint256,uint256,uint256,address)
  args:
  - 0x
  - 1
  - 1
  - 0
  - '0x7e335118109437dbf575ecec645fa8c762aaac8a'
  reverts_with: '0xb7b24097'
  says: a mint call reverts with SaleNotActive at the block
  for:
  - evidence-3
  - what
- id: init-done
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  data: '0x6e49aa0a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001600000000000000000000000000000000000000000000000000000000000000180000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001a00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001c0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001e0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: 'Initializable: contract is already initialized'
  says: the initializer that set maxTokens cannot run again
  for:
  - notes
- id: uri-admin
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd63b67fde00b77f1f54f050135a475665b815acd10a8e7fd785ba074846734a'
  - '0x6e17dbaf9b8753380f2d3e703cf7e822d0d4e254'
  is: true
  says: "0x6e17...e254 holds the second-admin role, so it can call changeURI"
  for:
  - notes
  - what
- id: release-admin
  call: '0xfa969c60a78195c631787d4585ba15a07578c979'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6e17dbaf9b8753380f2d3e703cf7e822d0d4e254'
  is: true
  says: "0x6e17...e254 holds the default-admin role"
  for:
  - notes
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fa969c60, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-179, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: FairXYZDeployer beacon proxy (beacon 0xc02895b8, implementation 0x6b88eafa verified, beacon owner
    2-of-3 Safe 0xC5A2...d8C0, upgradeable): the implementation fixes FairxyzSignerAddress 0x7A6F...b71 as a constant
    and checks it in mint (unless signatureReleased) and changeURI (SECOND_ADMIN_ROLE, lockURI false) with ECDSAUpgradeable.recover.
    If the signer account takes real code, recovery returns nothing and both revert; senders cannot make the signer
    vouch, so unfixed: third-party; only a beacon upgrade replaces it. At the block the drop is sold out (9999/9999,
    all four stages ended; mint reverts SaleNotActive/PhaseLimitEnd) and changeURI still reaches the signer while
    unlocked. PQ-17 INFORMATIONAL, impact liveness, value 0, candidate (one open question: role holders for changeURI,
    only in logs). Refuter agreed with no objection; no correction.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: FairXYZDeployer fixes signer 0x7A6F...b71 as a constant, checked in mint (closed, sold out) and changeURI (live while unlocked); ECDSA reverts on real code; beacon upgrade by 2-of-3 Safe; senders cannot vouch (third-party)."
  claims: "ace80d500897a6e484a0238eba83cdb26a823fa39376ad481cbfd33b15a36a80"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant signer; only the beacon upgrade replaces it, so third-party. Sold out; changeURI open: 0x6e17...e254 holds the second-admin role at the block and the URI is unlocked. Senders cannot make the key vouch."
  claims: "babcf6e435988ee87c590dd07f14f14169570b4417a143d464b6bea3d3370382"
related: []
---

## What happens

Its code checks mints and URI changes against a signer key fixed in its implementation. If that account takes real code, the checks revert; senders cannot make it vouch, so only a beacon upgrade replaces it. It is sold out and all stages ended, so only URI changes still reach the signer.

## Evidence

- The [implementation](https://etherscan.io/address/0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3#code) fixes the signer as a constant and checks it on mint and URI changes.
- The beacon's owner, a 2-of-3 [Safe](https://etherscan.io/address/0xC5A2f45fF2d4CA27e167600b5225C7E6E187d8C0), can upgrade the implementation; the [signer account](https://etherscan.io/address/0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71) has no code.
- At the block it is [sold out](https://etherscan.io/address/0xfa969c60a78195c631787d4585ba15a07578c979): all four stages ended, minting reverts, and only URI changes still need the signer.

## Reviewer notes

### Mechanism

BeaconProxy: EIP-1967 beacon slot names 0xc02895b87f218e287a97581f4f308e06790350ec, whose implementation() is 0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3. FairXYZDeployer fixes FairxyzSignerAddress = 0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71 as a constant (lines 95-97). mint (lines 710-721, unless signatureReleased) and changeURI (lines 492-505, needing SECOND_ADMIN_ROLE and lockURI false) recover with ECDSAUpgradeable and compare the result with that constant. recover calls ecrecover and reverts 'ECDSA: invalid signature' when it returns no address (ECDSAUpgradeable.sol lines 139-141, 26-27). No ERC-1271 path and no call to the signer; no function writes the constant. Only a beacon upgrade replaces it: upgradeTo is onlyOwner and the beacon owner is the 2-of-3 Safe 0xC5A2f45fF2d4CA27e167600b5225C7E6E187d8C0 (owners 0x1075...BDb7, 0x9577...f690, 0xd266...9555; nonce 27). At the block signatureReleased is false, lockURI false, totalStages 4, viewLatestStage 4, viewMinted 9999, maxTokens 9999: viewCurrentStage reverts SaleNotActive and any new stage must have phaseLimit 9999 (lines 297, 329), where mint reverts PhaseLimitEnd (line 703) before the signature check; changeURI still reaches the signer while unlocked. The signer account has no code, nonce 0. Under EIP-8151 real code makes the recovery return nothing; senders cannot make the signer's account vouch (only its own code can), so unfixed third-party; fix by a beacon upgrade or keeping the signer account without real code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the implementation.
- Ruled out: a setter for the signer key: it is a constant and no function writes it; only a beacon upgrade replaces it.
- Ruled out: a fixed gas amount: the ECDSA library calls ecrecover with all gas (line 139), so nothing fails on activation.
- Ruled out: a live mint path: it is sold out and all stages ended, so mint reverts before the signature check; the card states the dormancy.
- Ruled out: a direct call without the signer's signature: changeURI always compares; mint's signatureReleased is false and releaseSignature needs the admin role.
- Ruled out: other copies: the dossier lists none; this card covers this address alone.
- 0x6e17...e254 holds both admin roles (from the RoleGranted logs), so changeURI can be called; owner() 0x7E33...Ac8a has neither.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-24: confirmed by an outside reader (#5111): the question about the role holders is answered, and the lead agreed that a beacon upgrade is no direct replacement of the key.
