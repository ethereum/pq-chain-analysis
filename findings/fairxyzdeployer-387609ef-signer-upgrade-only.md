---
id: fairxyzdeployer-387609ef-signer-upgrade-only
format: 2
title: Fair.xyz drop's fixed signer key stops working if its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer key's account takes real code; only an upgrade replaces it, and senders cannot
  vouch.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-23
block: 26690000
contract:
  address: "0x387609ef46fce054593ac6e0013845d89ff28204"
  name: "FairXYZDeployer"
  project: fair-xyz
  label:
  code: verified
  code_url: https://etherscan.io/address/0x387609ef46fce054593ac6e0013845d89ff28204#code
  proxy_of: "0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3"
  copies: 1
  family:
  upgradeable: "yes"
  admin: "0xc5a2f45ff2d4ca27e167600b5225c7e6e187d8c0"
value:
  usd: 9
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
unfixed: third-party
action: Keep the signer free of real code, or first upgrade the beacon to a new key; the drop admin's releaseSignature frees only the mints.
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
  - justification
  - what
- id: uri-gate
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 497
  - 500
  has: if (!hasRole(SECOND_ADMIN_ROLE, msg.sender)) revert UnauthorisedUser(); // URI cannot be modified if it has been
    locked if (lockURI) revert AlreadyLockedURI();
  says: changeURI needs the second-admin role and an unlocked URI
  for:
  - what
- id: release
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 561
  - 565
  has: signatureReleased = true;
  says: only a default admin can switch off the mint signature check, and only once
  for:
  - what
  - notes
- id: lock
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 459
  - 463
  has: lockURI = true;
  says: only a default admin can lock the URI, and it is not reversible
  for:
  - what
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
  ref: 'https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md'
  says: the amended text makes ecrecover return nothing for real code and lets only the account's code vouch
  for:
  - justification
  - what
- id: proxy-code
  code: '0x387609ef46fce054593ac6e0013845d89ff28204'
  is: contract
  bytes: 822
  says: the address is the 822-byte BeaconProxy contract
  for:
  - notes
- id: beacon-slot
  storage: '0x387609ef46fce054593ac6e0013845d89ff28204'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x000000000000000000000000c02895b87f218e287a97581f4f308e06790350ec'
  says: the proxy's EIP-1967 beacon slot names the Fair.xyz beacon 0xc028...50ec
  for:
  - evidence-1
  - what
  - notes
- id: beacon-impl
  call: '0xc02895b87f218e287a97581f4f308e06790350ec'
  fn: implementation()(address)
  is: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  says: the beacon's implementation is the FairXYZDeployer code checked here
  for:
  - evidence-1
  - what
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
- id: beacon-upgrade-owner
  call: '0xc02895b87f218e287a97581f4f308e06790350ec'
  fn: upgradeTo(address)()
  args:
  - '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  from: '0xc5a2f45ff2d4ca27e167600b5225c7e6e187d8c0'
  is: '0x'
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
  says: an upgradeTo from another account reverts as not the owner
  for:
  - notes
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
  says: the Safe has three owners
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
  says: the signer account has sent 0 transactions
  for:
  - notes
- id: signature-released
  call: '0x387609ef46fce054593ac6e0013845d89ff28204'
  fn: signatureReleased()(bool)
  is: false
  says: signatureReleased is false at the block
  for:
  - evidence-3
  - what
- id: lock-uri
  call: '0x387609ef46fce054593ac6e0013845d89ff28204'
  fn: lockURI()(bool)
  is: false
  says: lockURI is false at the block
  for:
  - evidence-3
  - what
- id: minted
  call: '0x387609ef46fce054593ac6e0013845d89ff28204'
  fn: viewMinted()(uint256)
  is: 142
  says: 142 tokens have been minted
  for:
  - evidence-3
  - what
- id: max-tokens
  call: '0x387609ef46fce054593ac6e0013845d89ff28204'
  fn: tokensAvailable()(uint128,uint128)
  is:
  - 10000
  - 20
  says: maxTokens is 10,000 with a per-wallet limit of 20
  for:
  - evidence-3
  - what
- id: withdraw
  source: '0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3'
  file: contracts/v1/ERC721/FairXYZDeployer.sol
  lines:
  - 397
  - 401
  has: '(bool sent_, ) = _primarySaleReceiver.call{ value: address(this).balance }("");'
  says: withdraw sends the whole balance, the sale proceeds, to the drop's primary sale receiver
  for:
  - whose
- id: uri-admin
  call: '0x387609ef46fce054593ac6e0013845d89ff28204'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xfd63b67fde00b77f1f54f050135a475665b815acd10a8e7fd785ba074846734a'
  - '0x6986c7a6db03b7562ce5ee6b102f449752d1a93b'
  is: true
  says: "0x6986...a93b holds the second-admin role, so it can call changeURI"
  for: [what, notes]
- id: uri-wrong-signer
  call: '0x387609ef46fce054593ac6e0013845d89ff28204'
  data: '0xd7818e28000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000e000000000000000000000000000000000000000000000000000000000000001200000000000000000000000000000000000000000000000000000000000000041f1e05dc2df2b5626a30db4f04ee019e62fd199acaeb0e8e81b6c4c8866214e6178dfaf9668934504669b5c651a644307d52a449771ebdac9aead8f028c059f341c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000178000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x6986c7a6db03b7562ce5ee6b102f449752d1a93b'
  reverts_with: '0x65879c4a'
  says: "changeURI from that admin refuses another key's signature (UnrecognizableHash)"
  for: [what, evidence-1, justification]
- id: release-admin
  call: '0x387609ef46fce054593ac6e0013845d89ff28204'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x6986c7a6db03b7562ce5ee6b102f449752d1a93b'
  is: true
  says: "0x6986...a93b holds the default-admin role, which can call releaseSignature"
  for: [action, notes]
- id: stage-open
  call: '0x387609ef46fce054593ac6e0013845d89ff28204'
  fn: viewCurrentStage()(uint256)
  is: 0
  says: "sale stage 0 is open at the block"
  for: [what, notes]
- id: mint-wrong-signer
  call: '0x387609ef46fce054593ac6e0013845d89ff28204'
  data: '0x2955a21d00000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000019741d000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000f977814e90da44bfa03b6295a0616a897441acec00000000000000000000000000000000000000000000000000000000000000416df212bec562219793d8f2cd510b8db464d1f6acb4a0edff5100318171611192508ae0f7bf559a2cda1225dc37dc3fb35ae0570cb2c2b5149bdf9c93704b79711c00000000000000000000000000000000000000000000000000000000000000'
  from: '0xf977814e90da44bfa03b6295a0616a897441acec'
  value: 870000000000000
  reverts_with: '0x65879c4a'
  says: "a paid mint in the open stage refuses another key's signature (UnrecognizableHash)"
  for: [what, evidence-1, justification]
sources:
- who: "skylenet:T-01a2a63e-373a-7215-ab7d-029c9f940799, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Constant signer; only the beacon upgrade replaces it. changeURI open: 0x6986...a93b holds the role. URI unlocked. 142 of 10000 minted, sale open. releaseSignature frees only mints. Senders cannot make the key vouch."
  claims: "e35d2a6fc4aef93ba4a90d7c959adb81328ad1c1dfb33abf4a93076342090d12"
related:
- fairxyzdeployer-fa969c60-signer-upgrade-only
---

## What happens

This Fair.xyz drop checks mints and URI changes against a signer key fixed in its implementation. If that account takes real code, both checks revert; senders cannot make it vouch, so only a beacon upgrade replaces the key. A sale is open: 142 of 10,000 are minted.

## Evidence

- The [implementation](https://etherscan.io/address/0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3#code) behind this drop's beacon fixes the signer as a constant and checks it on mint and URI changes.
- The beacon's owner, a 2-of-3 [Safe](https://etherscan.io/address/0xC5A2f45fF2d4CA27e167600b5225C7E6E187d8C0), can upgrade the implementation; the [signer account](https://etherscan.io/address/0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71) has no code.
- At the block [this drop](https://etherscan.io/address/0x387609ef46fce054593ac6e0013845d89ff28204) has 142 of 10,000 tokens minted; the mint signature is still required and the URI is unlocked.

## Reviewer notes

### Mechanism

BeaconProxy (822 bytes): the EIP-1967 beacon slot names 0xc02895b87f218e287a97581f4f308e06790350ec, whose implementation() is 0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3, the same FairXYZDeployer as the card fairxyzdeployer-fa969c60-signer-upgrade-only. The implementation fixes FairxyzSignerAddress = 0x7A6F5866f97034Bb7153829bdAaC1FFCb8Facb71 as a constant (lines 95-97). mint (lines 710-721, unless signatureReleased) and changeURI (lines 492-505, needing SECOND_ADMIN_ROLE and lockURI false) recover with ECDSAUpgradeable and compare the result with that constant; recover reverts 'ECDSA: invalid signature' when ecrecover returns no address. merkleMint, for allowlist stages, needs no signature. Only a beacon upgrade replaces the key: upgradeTo is onlyOwner and the owner is the 2-of-3 Safe 0xC5A2f45fF2d4CA27e167600b5225C7E6E187d8C0 (nonce 27). At the block signatureReleased is false, lockURI false, viewMinted 142 and maxTokens 10,000. Users and the drop's admins send the signer's signatures and cannot make its account vouch: unfixed third-party.

### Checks

- eth_getCode at block 26,690,000: 822 bytes
- EIP-1967 beacon slot at block 26,690,000: beacon 0xc02895b87f218e287a97581f4f308e06790350ec, implementation() 0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3
- Sourcify for 0x387609ef46fce054593ac6e0013845d89ff28204: verified, name BeaconProxy
- Sourcify for 0x6b88eafa5d536df26fc0114d54eb63d1e4ab64b3: verified, name FairXYZDeployer
- value at block 26,690,000: 0.01 ETH + 0 priced tokens = $9
- Ruled out: an ERC-1271 path for a signer with code: neither isValidSignature selector is in the implementation.
- Ruled out: a setter for the signer key: it is a constant; only a beacon upgrade replaces it.
- Ruled out: a fixed gas amount: the ECDSA library calls ecrecover with all gas (line 139).
- Ruled out: another implementation: the beacon slot names the Fair.xyz beacon and its implementation() is the code read here.
- Value: the ETH it holds is unwithdrawn sale proceeds, which withdraw sends to the primary sale receiver (lines 397-401).
- The path is open: 0x6986...a93b holds the second-admin role and the default-admin role (from the RoleGranted logs). Run outside this file: with a test key put in the implementation's code, changeURI from that account passes; with the real code it reverts. Sale stage 0 is open to 10,000 tokens, and a mint run the same way passes with the test key only. releaseSignature frees only mints; changeURI keeps the check.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26690000.
- 2026-12-24: a copy of the code of fairxyzdeployer-fa969c60-signer-upgrade-only, found by the search for copies of the PQ-17 cards' code (#5023).
- 2026-12-24: confirmed by a second reader (#5124), who read the code and ran changeURI with a test key; the lead agreed that a beacon upgrade is no direct replacement.
