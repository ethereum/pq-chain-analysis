---
id: burnmarket-825058ef-rotate-signer-before-migrating
format: 2
title: BurnMarket's signed entries fail for a signer whose account takes real code
status: confirmed
severity: INFORMATIONAL
justification: No sale has a signer now; one set later stops counting once its account takes real code, and the
  owner can replace it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  name: BurnMarket
  code: verified
  code_url: https://etherscan.io/address/0x825058ef7517b02c6049bbdb1eba44ff9e632f3d#code
  copies: 1
  upgradeable: 'no'
  admin: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with updateItem before a sale signer's account moves to real code; no sale sets a signer
  today.
evidence_level: source
checks:
- id: ecdsa
  source: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  file: contracts/BurnMarket.sol
  lines:
  - 248
  - 253
  has: items[id].signer != ECDSA .toEthSignedMessageHash(abi.encodePacked(msg.sender, id, qty)) .recover(signature)
    ) revert InvalidSignature();
  says: a signed entry must recover, with ECDSA, to the sale's stored signer
  for:
  - evidence-1
  - justification
  - what
- id: signedentry
  source: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  file: contracts/BurnMarket.sol
  lines:
  - 197
  - 202
  has: _checkSignature(id, qty, signature);
  says: the signed participate functions call _checkSignature
  for:
  - what
- id: unsigned
  source: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  file: contracts/BurnMarket.sol
  line: 192
  has: if (items[id].signer != address(0)) revert SignatureRequired();
  says: the unsigned participate functions are refused when a sale has a signer
  for:
  - what
- id: throws
  source: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 88
  - 91
  has: _throwError(error);
  says: recover reverts on a malformed signature instead of returning zero
  for:
  - notes
- id: setter
  source: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  file: contracts/BurnMarket.sol
  lines:
  - 509
  - 510
  has: function updateItem(uint256 id, Item calldata item) external onlyOwner { items[id] = item;
  says: the owner can replace a whole sale, its signer included
  for:
  - action
  - evidence-2
  - justification
  - what
- id: add
  source: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  file: contracts/BurnMarket.sol
  lines:
  - 503
  - 505
  has: function addItem(Item calldata item) external onlyOwner {
  says: the owner can add a new sale with any signer
  for:
  - what
- id: late
  source: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  file: contracts/BurnMarket.sol
  line: 211
  has: if (block.timestamp > item.endTime) revert TooLate();
  says: entries are refused after a sale's end time
  for:
  - what
- id: owner
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: owner()(address)
  is: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  is: empty
  says: the owner is a plain account without code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownernonce
  nonce: '0x48cf2a4b8a74974beabf8db1f45f9123edc79c06'
  min: 1000
  says: the owner has sent over a thousand transactions
  for:
  - notes
- id: count
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: itemCount()(uint256)
  is: 112
  says: 112 sales exist
  for:
  - evidence-3
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  is: 0
  says: the contract holds no ETH
  for:
  - notes
- id: item1
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 1
  is:
  - 1
  - 0
  - 1
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683410400
  - 1683583200
  - 1000000
  - 50
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 1 has no signer (zero address) and ended at timestamp 1683583200
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item2
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 2
  is:
  - 1
  - 0
  - 1
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683410400
  - 1683583200
  - 1000000
  - 50
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 2 has no signer (zero address) and ended at timestamp 1683583200
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item3
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 3
  is:
  - 1
  - 0
  - 1
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683410400
  - 1683583200
  - 1000000
  - 50
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 3 has no signer (zero address) and ended at timestamp 1683583200
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item4
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 4
  is:
  - 1
  - 0
  - 1
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683410400
  - 1683583200
  - 1000000
  - 50
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 4 has no signer (zero address) and ended at timestamp 1683583200
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item5
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 5
  is:
  - 1
  - 0
  - 1
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683410400
  - 1683583200
  - 1000000
  - 50
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 5 has no signer (zero address) and ended at timestamp 1683583200
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item6
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 6
  is:
  - 2
  - 0
  - 50
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683410400
  - 1683583200
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 6 has no signer (zero address) and ended at timestamp 1683583200
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item7
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 7
  is:
  - 2
  - 0
  - 50
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683410400
  - 1683583200
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 7 has no signer (zero address) and ended at timestamp 1683583200
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item8
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 8
  is:
  - 2
  - 0
  - 50
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683410400
  - 1683583200
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 8 has no signer (zero address) and ended at timestamp 1683583200
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item9
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 9
  is:
  - 2
  - 0
  - 50
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683410400
  - 1683583200
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 9 has no signer (zero address) and ended at timestamp 1683583200
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item10
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 10
  is:
  - 2
  - 0
  - 50
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683410400
  - 1683583200
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 10 has no signer (zero address) and ended at timestamp 1683583200
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item11
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 11
  is:
  - 1
  - 0
  - 1
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 1000000
  - 50
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 11 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item12
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 12
  is:
  - 2
  - 0
  - 6
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 88
  - 3
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 12 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item13
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 13
  is:
  - 2
  - 0
  - 2
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 120
  - 4
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 13 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item14
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 14
  is:
  - 2
  - 0
  - 6
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 88
  - 3
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 14 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item15
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 15
  is:
  - 2
  - 0
  - 6
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 88
  - 3
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 15 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item16
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 16
  is:
  - 2
  - 0
  - 6
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 120
  - 4
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 16 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item17
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 17
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 17 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item18
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 18
  is:
  - 2
  - 0
  - 2
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 200
  - 4
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 18 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item19
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 19
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 19 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item20
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 20
  is:
  - 2
  - 0
  - 20
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 22
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 20 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item21
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 21
  is:
  - 2
  - 0
  - 4
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 21 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item22
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 22
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 22 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item23
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 23
  is:
  - 2
  - 0
  - 8
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 23 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item24
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 24
  is:
  - 2
  - 0
  - 6
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 24 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item25
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 25
  is:
  - 2
  - 0
  - 6
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 25 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item26
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 26
  is:
  - 2
  - 0
  - 20
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 22
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 26 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item27
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 27
  is:
  - 2
  - 0
  - 4
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 90
  - 3
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 27 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item28
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 28
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 22
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 28 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item29
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 29
  is:
  - 2
  - 0
  - 50
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1683928800
  - 1684188000
  - 22
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 29 has no signer (zero address) and ended at timestamp 1684188000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item30
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 30
  is:
  - 1
  - 0
  - 3
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 1000000
  - 16
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 30 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item31
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 31
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 31 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item32
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 32
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 32 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item33
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 33
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 33 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item34
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 34
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 34 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item35
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 35
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 35 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item36
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 36
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 36 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item37
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 37
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 37 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item38
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 38
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 38 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item39
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 39
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 39 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item40
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 40
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 40 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item41
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 41
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 41 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item42
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 42
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 42 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item43
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 43
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 43 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item44
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 44
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 44 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item45
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 45
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 45 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item46
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 46
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 46 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item47
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 47
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 47 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item48
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 48
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 48 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item49
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 49
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 49 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item50
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 50
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 50 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item51
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 51
  is:
  - 2
  - 0
  - 200
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 8
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 51 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item52
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 52
  is:
  - 2
  - 0
  - 200
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 8
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 52 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item53
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 53
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 30
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 53 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item54
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 54
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1684540800
  - 1684713600
  - 30
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 54 has no signer (zero address) and ended at timestamp 1684713600
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item55
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 55
  is:
  - 1
  - 0
  - 3
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 1000000
  - 16
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 55 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item56
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 56
  is:
  - 1
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 1000000
  - 10
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 56 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item57
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 57
  is:
  - 2
  - 0
  - 120
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 11
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 57 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item58
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 58
  is:
  - 2
  - 0
  - 120
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 11
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 58 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item59
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 59
  is:
  - 2
  - 0
  - 12
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 59 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item60
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 60
  is:
  - 2
  - 0
  - 12
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 60 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item61
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 61
  is:
  - 2
  - 0
  - 12
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 61 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item62
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 62
  is:
  - 2
  - 0
  - 12
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 62 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item63
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 63
  is:
  - 2
  - 0
  - 30
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 22
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 63 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item64
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 64
  is:
  - 2
  - 0
  - 8
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 88
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 64 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item65
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 65
  is:
  - 2
  - 0
  - 8
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 88
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 65 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item66
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 66
  is:
  - 2
  - 0
  - 12
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 100
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 66 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item67
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 67
  is:
  - 2
  - 0
  - 16
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 67 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item68
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 68
  is:
  - 2
  - 0
  - 24
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 22
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 68 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item69
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 69
  is:
  - 2
  - 0
  - 20
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 22
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 69 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item70
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 70
  is:
  - 2
  - 0
  - 30
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 11
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 70 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item71
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 71
  is:
  - 2
  - 0
  - 30
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 11
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 71 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item72
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 72
  is:
  - 2
  - 0
  - 20
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 72 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item73
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 73
  is:
  - 2
  - 0
  - 20
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1685718000
  - 1685890800
  - 44
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 73 has no signer (zero address) and ended at timestamp 1685890800
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item74
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 74
  is:
  - 1
  - 0
  - 3
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 1000000
  - 16
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 74 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item75
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 75
  is:
  - 2
  - 0
  - 6
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 12
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 75 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item76
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 76
  is:
  - 2
  - 0
  - 6
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 12
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 76 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item77
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 77
  is:
  - 2
  - 0
  - 2
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 22
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 77 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item78
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 78
  is:
  - 2
  - 0
  - 8
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 12
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 78 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item79
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 79
  is:
  - 2
  - 0
  - 16
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 10
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 79 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item80
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 80
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 12
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 80 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item81
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 81
  is:
  - 2
  - 0
  - 2
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 22
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 81 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item82
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 82
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 12
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 82 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item83
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 83
  is:
  - 2
  - 0
  - 3
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 20
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 83 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item84
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 84
  is:
  - 2
  - 0
  - 6
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 12
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 84 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item85
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 85
  is:
  - 2
  - 0
  - 3
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 20
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 85 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item86
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 86
  is:
  - 2
  - 0
  - 4
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 12
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 86 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item87
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 87
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 12
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 87 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item88
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 88
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 12
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 88 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item89
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 89
  is:
  - 2
  - 0
  - 12
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 8
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 89 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item90
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 90
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 12
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 90 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item91
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 91
  is:
  - 2
  - 0
  - 16
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 8
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 91 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item92
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 92
  is:
  - 2
  - 0
  - 25
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 8
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 92 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item93
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 93
  is:
  - 2
  - 0
  - 8
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 15
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 93 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item94
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 94
  is:
  - 2
  - 0
  - 4
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 20
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 94 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item95
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 95
  is:
  - 2
  - 0
  - 4
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1689379200
  - 1689552000
  - 20
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 95 has no signer (zero address) and ended at timestamp 1689552000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item96
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 96
  is:
  - 2
  - 0
  - 45
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 40
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 96 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item97
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 97
  is:
  - 2
  - 0
  - 30
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 97 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item98
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 98
  is:
  - 2
  - 0
  - 80
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 8
  - 1
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 98 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item99
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 99
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 99 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item100
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 100
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 100 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item101
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 101
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 101 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item102
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 102
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 102 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item103
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 103
  is:
  - 2
  - 0
  - 5
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 20
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 103 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item104
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 104
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 104 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item105
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 105
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 105 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item106
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 106
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 106 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item107
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 107
  is:
  - 2
  - 0
  - 10
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 15
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 107 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item108
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 108
  is:
  - 2
  - 0
  - 15
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 8
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 108 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item109
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 109
  is:
  - 2
  - 0
  - 15
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 8
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 109 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item110
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 110
  is:
  - 2
  - 0
  - 15
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 8
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 110 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item111
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 111
  is:
  - 2
  - 0
  - 15
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 8
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 111 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
  - what
- id: item112
  call: '0x825058ef7517b02c6049bbdb1eba44ff9e632f3d'
  fn: items(uint256)(uint8,uint8,uint256,address,address,uint32,uint32,uint32,uint32,address,uint32)
  args:
  - 112
  is:
  - 2
  - 0
  - 15
  - '0x0000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000000000'
  - 1700683200
  - 1700856000
  - 8
  - 2
  - '0x0000000000000000000000000000000000000000'
  - 10
  says: sale 112 has no signer (zero address) and ended at timestamp 1700856000
  for:
  - action
  - evidence-3
  - justification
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
- who: r-825058ef, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-146, the reader who settled the row (also its author)
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL PQ-17: BurnMarket admits entries to a sale with a stored signer only if ECDSA recovers
    it (no ERC-1271); dormant: all 112 sales have no signer and had ended by 24 November 2023; the owner (live EOA)
    can add or edit sales. Reader applied the refuter''s date objection; refuter agreed on the final text.'
- who: "reader-146"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _checkSignature (BurnMarket.sol:248-253) needs ECDSA from items[id].signer; owner EOA can reset it via addItem/updateItem; node reads all 112 sales signerless and ended"
  claims: "ff92328667578387f64800133f49a013f18fee3f42fa78c87c7d995277b3c42e"
related: []
---

## What happens

BurnMarket sells and raffles items; a sale with a stored signer admits only entries that signer signed with ECDSA. No sale sets a signer and all 112 had ended by 24 November 2023; the owner can add or edit sales. A signer whose account takes real code stops counting; a 7702 delegation still works.

## Evidence

- [_checkSignature](https://etherscan.io/address/0x825058ef7517b02c6049bbdb1eba44ff9e632f3d#code) compares a sale's stored signer with the ECDSA signer of the entrant, sale id and quantity.
- [updateItem](https://etherscan.io/address/0x825058ef7517b02c6049bbdb1eba44ff9e632f3d#code) lets the owner, a plain account at the block, replace any sale and its signer.
- [items](https://etherscan.io/address/0x825058ef7517b02c6049bbdb1eba44ff9e632f3d#code) holds 112 sales, none with a signer; the last closed on 24 November 2023.

## Reviewer notes

### Mechanism

participate(id,qty,signature) and participate(id,qty,vol1,vol2,vol3,signature) call _checkSignature (BurnMarket.sol 243-254), which recovers with OpenZeppelin ECDSA.recover the eth-signed hash of (msg.sender, id, qty) and requires it to equal items[id].signer; recover reverts on malformed signatures, so a zero signer never matches. The unsigned participate overloads are refused when a signer is set (lines 172, 192). The signer is a field of each sale, set by the owner through addItem (503-507) or replaced through updateItem (509-512). At the block itemCount is 112, every sale's signer is the zero address and every end time is at or before 1700856000 (2023-11-24), so the signed path is dormant; the owner, an account without code that has sent over 1,000 transactions, can open a sale with a signer at any time.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: _checkSignature compares only the ECDSA-recovered address (lines 248-253).
- Ruled out: the path closed for good: the owner is a plain account (nonce over 1,000) and addItem/updateItem can set a signer and new times.
- Ruled out: a fixed gas amount: the recovery goes through OpenZeppelin ECDSA, a staticcall forwarding all gas, and nothing fails under the change with nobody migrating.
- Ruled out: who would hold a future signer key is not shown on chain; the action is addressed to the owner, who sets it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
