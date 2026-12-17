---
id: maviapresalerounds-dc3d1277-rotate-signer-before-migrating
format: 2
title: Mavia presale stops minting if its validator key moves to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if a validator moves its account to real code; the role admin can grant the role to a
  new key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  name: MaviaPresaleRounds
  project: mavia
  code: verified
  code_url: https://etherscan.io/address/0xd69358ebcaf9a8fc0e9f5e28de7cedc740b45b98#code
  proxy_of: '0xd69358ebcaf9a8fc0e9f5e28de7cedc740b45b98'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf4ff7017c011bd8692264bf193af32facfa5f246'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant VALIDATOR_ROLE to a new key and revoke the old one before a validator's account moves to real code.
evidence_level: source
checks:
- id: mint
  source: '0xd69358ebcaf9a8fc0e9f5e28de7cedc740b45b98'
  file: /src/active/MaviaPresaleRounds.sol
  lines:
  - 258
  - 264
  has: IMintableNFT(mintableNFT).fBulkMint(sender_, _pFromId, _pToId);
  says: fBuy requires the ticket to verify, then mints the NFTs to the buyer
  for:
  - evidence-1
  - what
- id: verify
  source: '0xd69358ebcaf9a8fc0e9f5e28de7cedc740b45b98'
  file: /src/active/MaviaPresaleRounds.sol
  line: 327
  has: return hasRole(VALIDATOR_ROLE, ECDSAUpgradeable.recover(_pDigest, _pSignature));
  says: the ticket counts only if the address ECDSA recovers holds VALIDATOR_ROLE
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xd69358ebcaf9a8fc0e9f5e28de7cedc740b45b98'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 170
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is ecrecover, with no ERC-1271 call
  for:
  - evidence-1
  - what
- id: grant
  source: '0xd69358ebcaf9a8fc0e9f5e28de7cedc740b45b98'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 138
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can grant it to a new account
  for:
  - action
  - evidence-2
  - justification
- id: revoke
  source: '0xd69358ebcaf9a8fc0e9f5e28de7cedc740b45b98'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 151
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role))
  says: the role's admin can revoke it from an old account
  for:
  - action
  - evidence-2
- id: admin-role
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: VALIDATOR_ROLE is administered by DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: owner()(address)
  is: '0xa743292ea46b99458b6555cbbcbdda887fadf051'
  says: the presale's owner
  for:
  - evidence-2
- id: owner-admin
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xa743292ea46b99458b6555cbbcbdda887fadf051'
  is: true
  says: the owner holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0xa743292ea46b99458b6555cbbcbdda887fadf051'
  is: empty
  says: the owner is an account without code
  for:
  - justification
- id: owner-nonce
  nonce: '0xa743292ea46b99458b6555cbbcbdda887fadf051'
  is: 34
  says: the owner has sent 34 transactions
  for:
  - notes
- id: minter
  call: '0x2ac4fa0d831514e5ddc616526acc409ab498240e'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  is: true
  says: the NFT grants this presale MINTER_ROLE
  for:
  - what
- id: nft-name
  call: '0x2ac4fa0d831514e5ddc616526acc409ab498240e'
  fn: name()(string)
  is: MaviaNFTLand
  says: the NFT this presale mints is named MaviaNFTLand
  for:
  - what
- id: mint-call
  call: '0x2ac4fa0d831514e5ddc616526acc409ab498240e'
  data: '0x5e0cc644000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000f423f00000000000000000000000000000000000000000000000000000000000f423f'
  from: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  is: 0x
  says: fBulkMint called by this presale succeeds at the block
  for:
  - what
- id: nft-target
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: mintableNFT()(address)
  is: '0x2ac4fa0d831514e5ddc616526acc409ab498240e'
  says: the presale mints on this NFT
  for:
  - what
- id: round
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: roundIndex()(uint8)
  is: 0
  says: the round index is 0, the private round
  for:
  - notes
- id: window
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: receiveWindow()(uint256)
  is: 300
  says: a ticket is valid for 300 seconds after its time
  for:
  - notes
- id: limit0
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: limitByType(uint8)(uint256)
  args:
  - 0
  is: 4600
  says: the common pool's limit is 4,600
  for:
  - notes
- id: sold0
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: soldByType(uint8)(uint256)
  args:
  - 0
  is: 0
  says: nothing sold in the common pool
  for:
  - what
- id: sold1
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: soldByType(uint8)(uint256)
  args:
  - 1
  is: 0
  says: nothing sold in the rare pool
  for:
  - what
- id: sold2
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: soldByType(uint8)(uint256)
  args:
  - 2
  is: 0
  says: nothing sold in the legendary pool
  for:
  - what
- id: logs-empty
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: fGetLogsLength()(uint256)
  is: 0
  says: the buy log is empty
  for:
  - what
- id: owner-not-validator
  call: '0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x21702c8af46127c7fa207f89d0b0a8441bb32959a0ac7df790e9ab1a25c98926'
  - '0xa743292ea46b99458b6555cbbcbdda887fadf051'
  is: false
  says: the owner does not hold VALIDATOR_ROLE
  for:
  - notes
- id: team
  source: '0xd69358ebcaf9a8fc0e9f5e28de7cedc740b45b98'
  file: /src/active/MaviaPresaleRounds.sol
  line: 22
  has: '@author mavia.com'
  says: the verified source names mavia.com as its author
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice, a candidate (VALIDATOR_ROLE holders not established, the card''s open question;
    the refuter could not settle it either): MaviaPresaleRounds proxy mints only on a VALIDATOR_ROLE signature;
    the owner can grant and revoke the role. LOW -> INFORMATIONAL.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The signer check, the fix path, the dormancy stated and the rating rest on passing checks of the code and the node at the block."
  claims: "2522ffd6de43ef254b120ea9275bfd5ed132c33459f47dbf5d0e6dc340f30049"
related: []
---

## What happens

This presale mints Mavia land NFTs to a buyer only with a purchase ticket signed in ECDSA by an account holding its validator role. If that account moves to real code, tickets stop verifying and sales stop; an EIP-7702 delegation keeps working. No purchase has gone through yet.

## Evidence

- [fBuy](https://etherscan.io/address/0xd69358ebcaf9a8fc0e9f5e28de7cedc740b45b98#code) mints only if ECDSA recovers an account holding VALIDATOR_ROLE from the buyer's ticket.
- The [owner](https://etherscan.io/address/0xa743292ea46b99458b6555cbbcbdda887fadf051) holds the admin role that grants and revokes VALIDATOR_ROLE.

## Reviewer notes

### Mechanism

The proxy runs MaviaPresaleRounds 0xd69358eb through its EIP-1967 slot. fBuy (lines 240-280) checks the pool limit, the buyer's maximum, the ticket time plus receiveWindow (300 s), the round index, the blacklist, then _fVerify (lines 326-328): hasRole(VALIDATOR_ROLE, ECDSAUpgradeable.recover(digest, signature)) over an EIP-712 ticket naming the buyer. On success it calls fBulkMint on the NFT at 0x2ac4...240e, which grants this proxy MINTER_ROLE; an eth_call of fBulkMint from the proxy succeeds at the block. VALIDATOR_ROLE's admin is DEFAULT_ADMIN_ROLE, held by the owner 0xa743...f051, an account without code that has sent 34 transactions; grantRole and revokeRole (AccessControlUpgradeable lines 138, 151) replace a validator. At the block roundIndex is 0, the limits are 4,600, 1,600 and 800, nothing is sold and the buy log is empty.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a validator with code: _fVerify calls only ECDSA recover (line 327), which uses ecrecover (ECDSAUpgradeable line 170).
- Ruled out: a closed path: limits are set, nothing is sold, and the round and window are owner settings the live owner can change; the NFT still lets this proxy mint.
- Ruled out: a fixed gas amount: the recovery is a plain ecrecover through Solidity, which forwards gas.
- Ruled out: a direct buy without a ticket: fBuy is the only function that mints, and the owner functions only change settings or withdraw.

### Questions

- Which accounts hold VALIDATOR_ROLE at block 26,438,999? The role is not enumerable; the RoleGranted and RoleRevoked logs of 0xdc3d12779e811a8eaf14fc6db79b97fa5cfeccfa for role 0x21702c8a...98926 would say, and whether any validator key is set at all. The owner 0xa743...f051 does not hold it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
