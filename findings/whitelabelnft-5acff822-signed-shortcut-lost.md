---
id: whitelabelnft-5acff822-signed-shortcut-lost
format: 2
title: NFT holders whose accounts take real code lose the signed permit path
status: confirmed
severity: INFORMATIONAL
justification: Only the signed way to approve is lost; holders can still approve directly, and permits are off today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5acff8221356cfe066fd850c3b770832768954c5'
  name: WhitelabelNFT
  code: verified
  code_url: https://etherscan.io/address/0x5acff8221356cfe066fd850c3b770832768954c5#code
  copies: 3
  family: 3d8de76e55c18b6978af40ccada9861b
  upgradeable: 'no'
  admin: '0xb0eeba3fc42c582cc5d3acf96acb826ea5db5d9a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Approve operators with approve or setApprovalForAll from the account itself once it has real code.
evidence_level: source
checks:
- id: code
  code: '0x5acff8221356cfe066fd850c3b770832768954c5'
  is: contract
  bytes: 14090
  says: the address runs the 14,090-byte verified code
  for:
  - notes
- id: permit
  source: '0x5acff8221356cfe066fd850c3b770832768954c5'
  file: contracts/token/TinyERC721.sol
  line: 766
  has: require(signer == _owner, "invalid signature");
  says: permit accepts only a signature that recovers to the holder
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0x5acff8221356cfe066fd850c3b770832768954c5'
  file: contracts/token/TinyERC721.sol
  line: 660
  has: require(_owner == owner || isApprovedForAll(owner, _owner), "access denied");
  says: an approval concerns the token holder's own NFT
  for:
  - whose
- id: approve-owner
  source: '0x5acff8221356cfe066fd850c3b770832768954c5'
  file: contracts/token/TinyERC721.sol
  line: 696
  has: approvedOperators[_owner][_operator] = _approved;
  says: an operator approval is for the holder's own tokens
  for:
  - whose
- id: permit-all
  source: '0x5acff8221356cfe066fd850c3b770832768954c5'
  file: contracts/token/TinyERC721.sol
  line: 814
  has: require(signer == _owner, "invalid signature");
  says: permitForAll accepts only a signature that recovers to the holder
  for:
  - evidence-1
- id: recover
  source: '0x5acff8221356cfe066fd850c3b770832768954c5'
  file: contracts/token/TinyERC721.sol
  line: 837
  has: address signer = ECDSA.recover(digest, v, r, s);
  says: the signer is recovered with ECDSA, with no ERC-1271 branch
  for:
  - evidence-1
  - what
- id: approve
  source: '0x5acff8221356cfe066fd850c3b770832768954c5'
  file: contracts/token/TinyERC721.sol
  lines:
  - 628
  - 630
  has: __approve(msg.sender, _approved, _tokenId);
  says: a holder can approve by calling approve directly
  for:
  - action
  - justification
  - what
- id: approve-all
  source: '0x5acff8221356cfe066fd850c3b770832768954c5'
  file: contracts/token/TinyERC721.sol
  lines:
  - 672
  - 674
  has: __approveForAll(msg.sender, _operator, _approved);
  says: a holder can approve all by calling setApprovalForAll directly
  for:
  - action
  - what
- id: features
  call: '0x5acff8221356cfe066fd850c3b770832768954c5'
  fn: features()(uint256)
  is: '3'
  says: only the two transfer features are on at the block
  for:
  - justification
  - what
- id: flag-permit
  call: '0x5acff8221356cfe066fd850c3b770832768954c5'
  fn: isFeatureEnabled(uint256)(bool)
  args:
  - 512
  is: 'false'
  says: permit is disabled at the block
  for:
  - what
- id: flag-operator
  call: '0x5acff8221356cfe066fd850c3b770832768954c5'
  fn: isFeatureEnabled(uint256)(bool)
  args:
  - 1024
  is: 'false'
  says: permitForAll is disabled at the block
  for:
  - what
- id: supply
  call: '0x5acff8221356cfe066fd850c3b770832768954c5'
  fn: totalSupply()(uint256)
  is: '0'
  says: no token exists at the block
  for:
  - what
- id: update
  source: '0x5acff8221356cfe066fd850c3b770832768954c5'
  file: contracts/utils/AccessControl.sol
  line: 181
  has: require(isSenderInRole(ROLE_ACCESS_MANAGER), "access denied");
  says: the access manager can change the features, including the permit flags
  for:
  - what
- id: admin-role
  call: '0x5acff8221356cfe066fd850c3b770832768954c5'
  fn: getRole(address)(uint256)
  args:
  - '0xb0eeba3fc42c582cc5d3acf96acb826ea5db5d9a'
  is: '115792089237316195423570985008687907853269984665640564039457584007913129639935'
  says: the admin holds every role, including the access manager
  for:
  - what
- id: safe-threshold
  call: '0xb0eeba3fc42c582cc5d3acf96acb826ea5db5d9a'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin Safe needs two signatures
  for:
  - what
- id: safe-nonce
  call: '0xb0eeba3fc42c582cc5d3acf96acb826ea5db5d9a'
  fn: nonce()(uint256)
  is: '22'
  says: the admin Safe has executed 22 transactions, so it is in use
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-5acff822, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-93, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Study LOW to INFORMATIONAL: WhiteLabelNFT permit and permitForAll are ECDSA-only, direct approve
    open; flags off but the admin Safe can turn them on. The refuter agrees with no objections.'
- who: "reader-93"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "8a35e0e8a5572c853d4aee71f046573cc716e61bac711e79e8c59c54777decc3"
related: []
---

## What happens

Holders approve operators by ECDSA-signed permit or by calling approve. Permit is dormant: both permit features are off and no token exists, but the 2-of-3 Safe admin can turn them on. A holder whose account takes real code loses permit only; an EIP-7702 delegation keeps working.

## Evidence

- [permit and permitForAll](https://etherscan.io/address/0x5acff8221356cfe066fd850c3b770832768954c5#code) accept only an ECDSA signature whose recovered address equals the holder.

## Reviewer notes

### Mechanism

permit (TinyERC721.sol 757-772) and permitForAll (805-820) first require FEATURE_PERMITS (0x200) or FEATURE_OPERATOR_PERMITS (0x400), then derive the signer with __deriveSigner, which calls ECDSA.recover (line 837), and require signer == _owner. There is no ERC-1271 branch. approve (628-631) and setApprovalForAll (672-675) do the same with msg.sender and no signature. features() is userRoles[this] = 3 (transfers only), so both permit functions revert today; totalSupply is 0. updateRole/updateFeatures (AccessControl) need ROLE_ACCESS_MANAGER; the deployer-set admin 0xb0ee...5d9a holds the full mask and is a Safe 1.4.1 with threshold 2 of 3 owners and nonce 22, so it can enable permits again.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit and permitForAll have none (lines 757-820).
- Ruled out: path closed for good: the features flag can be set again by the access manager, a live 2-of-3 Safe.
- Ruled out: a rated issue: nothing is checked later on another party's behalf and no fixed gas is given to the precompile; ECDSA.recover uses the ecrecover builtin with all gas.
- Ruled out: owner() is nominal (RoyalERC721 says it has no authority); the admin role is read with getRole.
- Ruled out: the code read at the block hashes to the dossier's code hash 0x1d64ad48...1311.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
