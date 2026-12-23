---
id: symphonyaccount-16975df1-signed-shortcut-lost
format: 2
title: Symphony account operations need a vouching wallet once the owner takes code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner moves that account to real code; the owner's direct calls and key rotation
  still work.
category: migration-notice
pattern: PQ-19
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  name: SymphonyAccount
  code: verified
  code_url: https://etherscan.io/address/0xc1c3be454cc18eb58206517ccb6526f969664b19#code
  proxy_of: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb998f2d4df3178dd23387308ff9187535d18092d'
value:
  usd: 40
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell owners a vouching wallet keeps signing operations; direct calls never needed one, or rotate the key
  before the account takes code.
evidence_level: source
checks:
- id: impl
  storage: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000c1c3be454cc18eb58206517ccb6526f969664b19'
  says: the proxy runs the verified implementation
  for:
  - notes
- id: owner
  call: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  fn: owner()(address)
  is: '0xb998f2d4df3178dd23387308ff9187535d18092d'
  says: the account's owner
  for:
  - what
  - whose
- id: owner-code
  code: '0xb998f2d4df3178dd23387308ff9187535d18092d'
  is: empty
  says: the owner is a plain key
  for:
  - justification
  - what
- id: owner-nonce
  nonce: '0xb998f2d4df3178dd23387308ff9187535d18092d'
  is: 0
  says: the owner has never sent a transaction
  for:
  - notes
- id: pending
  call: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  fn: pendingOwner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no ownership transfer is pending
  for:
  - notes
- id: recover
  source: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  file: contracts/account-abstraction/SymphonyAccount.sol
  lines:
  - 883
  - 895
  has: address recovered = signedHash.recover(signature);
  says: each user operation's signature is recovered with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  file: contracts/account-abstraction/SymphonyAccount.sol
  lines:
  - 883
  - 895
  has: recovered == _owner
  says: the recovered address must equal the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: fallback1271
  source: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  file: contracts/account-abstraction/SymphonyAccount.sol
  lines:
  - 883
  - 895
  has: isValidERC1271SignatureNow(_owner, userOpHash, signature)
  says: a contract owner is asked through ERC-1271 with the operation hash after the recovery
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the library reads the precompile and treats an empty answer as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 169
  - 175
  has: revert ECDSAInvalidSignature();
  says: an empty recovery reverts the validation before the ERC-1271 call
  for:
  - what
- id: validateuserop
  source: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  file: '@account-abstraction/contracts/core/BaseAccount.sol'
  lines:
  - 35
  - 45
  has: validationData = _validateSignature(userOp, userOpHash);
  says: the entry point's validateUserOp runs the signature check
  for:
  - what
- id: exec-guard
  source: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  file: contracts/account-abstraction/SymphonyAccount.sol
  lines:
  - 467
  - 467
  has: onlyEntryPointOrOwner
  says: executeBatch accepts the entry point or the owner
  for:
  - evidence-2
  - what
- id: withdraw-guard
  source: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  file: contracts/account-abstraction/SymphonyAccount.sol
  lines:
  - 408
  - 408
  has: onlyEntryPointOrOwnerOrSelf
  says: withdrawToken accepts the entry point, the owner or the account itself
  for:
  - evidence-2
  - whose
- id: upgrade-guard
  source: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  file: contracts/account-abstraction/SymphonyAccount.sol
  lines:
  - 959
  - 959
  has: _authorizeUpgrade
  says: upgrades run for the entry point, the owner or the account itself
  for:
  - evidence-2
- id: rotate
  source: '0xc1c3be454cc18eb58206517ccb6526f969664b19'
  file: '@openzeppelin/contracts-upgradeable/access/Ownable2StepUpgradeable.sol'
  lines:
  - 62
  - 66
  has: function transferOwnership(address newOwner) public virtual override onlyOwner {
  says: a two-step rotation behind the owner check
  for:
  - evidence-2
  - justification
- id: exec-owner
  call: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  data: '0x47e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0xb998f2d4df3178dd23387308ff9187535d18092d'
  is: 0x
  says: the owner can run executeBatch directly
  for:
  - justification
  - what
- id: exec-other
  call: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  data: '0x47e1da2a000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x4a0bfec1'
  says: another caller is refused
  for:
  - notes
- id: rotate-owner
  call: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0xb998f2d4df3178dd23387308ff9187535d18092d'
  is: 0x
  says: the owner can start the two-step rotation directly
  for:
  - notes
- id: rotate-other
  call: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  data: '0xf2fde38b000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dEaD'
  reverts_with: '0x118cdaa7'
  says: another caller cannot start it
  for:
  - notes
- id: getnonce
  call: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  fn: getNonce()(uint256)
  is: 45
  says: the account's user-operation nonce is 45
  for:
  - evidence-3
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  is: 4000000000000
  says: the account holds 0.000004 ETH
  for:
  - evidence-3
- id: deposit
  call: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  fn: getDeposit()(uint256)
  is: 0
  says: nothing is deposited for the account at the entry point
  for:
  - notes
- id: entrypoint
  call: '0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: the account names its entry point, whose handleOps the holder can send after its wallet vouches
  for:
  - notes
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - justification
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800
    gas, plus 3,100 cold or 200 warm
  for:
  - notes
- id: ep-open
  source: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  file: contracts/core/EntryPoint.sol
  line: 174
  has: function handleOps(
  says: the account's entry point takes bundles from any caller, so the holder's wallet can vouch and bundle its
    own operation
  for:
  - action
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-16975df1, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-176, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: A Symphony ERC-4337 account, verified source at the block: validateUserOp accepts an operation when
    ECDSA recovers the stored owner (a live plain key) or the owner''s code answers ERC-1271, and an empty recovery
    reverts before the ERC-1271 ask; direct execution, two-step owner rotation and upgrades run for the owner with
    no signature. The census read the row as rotate-signer-before-migrating and not covered; the author moved it
    to signed-shortcut-lost (PQ-19) because every act stays open by direct call, and the reader''s correction applies
    the 2026-12-20 ruling on the sorting batch: the recovered key is the account''s own owner key and its entry
    point (v0.7, named by a call check) exposes handleOps with no caller gate, so the holder can bundle its own
    operation with its wallet vouching first. The card therefore carries no unfixed reason and waits for the lead''s
    sweep to move it to fixed/. The refuter agreed with the correction after 25 checks at the block (the owner gate
    held in both directions). Open: which three priced tokens hold the account''s small balance.'
- who: "reader-176"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The recovery-reverts-first chain, the owner gate in both directions and the entry point's open handleOps settle the corrected card."
  claims: "2974a3d5b628c2d4272b51d09a6abe6f6d9ec2a013f461f8c5203a9639c83740"
related: []
---

## What happens

The account accepts a user operation when ECDSA recovers its stored owner, or when owner code answers ERC-1271; an empty recovery reverts first. A bundler validation no longer recovers; the holder can bundle its own operation with its wallet vouching first, and direct calls never needed one.

## Evidence

- [The logic](https://etherscan.io/address/0xc1c3be454cc18eb58206517ccb6526f969664b19#code) recovers each signature with ECDSA against the stored owner, or asks a contract owner through ERC-1271.
- [Its guards](https://etherscan.io/address/0xc1c3be454cc18eb58206517ccb6526f969664b19#code) let the entry point, the owner or the account itself run its calls and upgrades.
- The [account](https://etherscan.io/address/0x16975df1927ee3555fce57ca2c5c58bfe0f2c9a2) has sent 45 user operations and holds 0.000004 ETH.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy of SymphonyAccount 0xc1c3be454cc18eb58206517ccb6526f969664b19. validateUserOp (BaseAccount.sol lines 35-45) calls _validateSignature (SymphonyAccount.sol lines 883-895), which recovers the signature with ECDSA (line 890) and passes when the recovered address equals owner() (line 892), or else asks the owner through ERC-1271 with the raw operation hash. The owner lives in the OpenZeppelin owner slot 0x9016d09d72d40fdae2fd8ceac6b6234c7706a6d43c52d1c8b3d5fdd0f4d4f2cf; transferOwnership (Ownable2StepUpgradeable.sol line 62) and acceptOwnership (line 81) replace it in two steps, both behind the owner check. The library recovers through the precompile and reverts ECDSAInvalidSignature when the precompile returns nothing (ECDSA.sol lines 148-152 and 169-175), so for an owner whose account has real code the check reverts at line 890 and the ERC-1271 call never...

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The census's 'no ERC-1271 call': line 892 asks a contract owner through ERC-1271, but only after a recovery that returned an address; for an owner whose account has real code the recovery returns nothing and the library reverts first, so the fallback cannot answer for that owner.
- Ruled out: The row's old issue (a key a function can replace): the owner key is replaceable by two-step transferOwnership, but the owner keeps every act by direct call, so the loss is the signed path and the card is signed-shortcut-lost.
- Ruled out: A break with nobody migrating: every static call in the runtime code forwards all remaining gas to the precompile, and the dossier lists no replay for this code, so no gas amount and no failing transaction is cited.
- Ruled out: An unused address: the account's operation nonce is 45 at the block.
- Ruled out: The solver's signature in executeIntent (line 634): its recovery is passed to the callback and compared with no stored value, so the census's 'permitted signer' names no second key.
- Ruled out: The owner key's forgeability to a quantum computer: a separate wallet-owner-keys issue, not part of this notice.
- Ruled out: The amended text covers the card per the 2026-12-20 ruling on the sorting batch: the recovered key is the account own owner key, and the entry point handleOps carries no caller gate, so the holder can bundle its own operation with its wallet vouching first; the card carries no un

### Questions

- Which three priced tokens hold the account's $40: the tool's value read counts them; their identities were not read.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
