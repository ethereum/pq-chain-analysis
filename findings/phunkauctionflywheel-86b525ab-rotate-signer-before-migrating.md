---
id: phunkauctionflywheel-86b525ab-rotate-signer-before-migrating
format: 2
title: An admin Safe must replace the Flywheel's price signer before it takes real code
status: confirmed
severity: INFORMATIONAL
justification: Sales stop only if the one price signer moves to real code; an admin Safe can replace that key today.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  name: PhunkAuctionFlywheel
  code: verified
  code_url: https://etherscan.io/address/0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962#code
  copies: 2
  family: 4b6da0de19b8edb2757770ef00dd3e44
  upgradeable: 'no'
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the price signer with setAddressRegistry from an admin Safe before that key's account takes real
  code.
evidence_level: source
checks:
- id: code
  code: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  is: contract
  bytes: 21229
  says: the address holds contract code of 21,229 bytes
  for:
  - notes
- id: recover
  source: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  file: contracts/PhunkAuctionFlywheel.sol
  line: 190
  has: address signer = message.recover(signature);
  says: sellPhunkWithSignature recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: compare
  source: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  file: contracts/PhunkAuctionFlywheel.sol
  line: 192
  has: require(signer == addressRegistry.priceAppraisalSignerAddress, "Invalid Signature");
  says: the recovered signer must equal the one stored price-signer address
  for:
  - evidence-1
  - justification
  - what
- id: pay
  source: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  file: contracts/PhunkAuctionFlywheel.sol
  line: 203
  has: _safeTransferETHWithFallback(msg.sender, phunkPrice);
  says: the contract pays the seller the signed price in ETH
  for:
  - what
  - whose
- id: allow
  source: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  file: contracts/PhunkAuctionFlywheel.sol
  line: 194
  has: require(startOfWeekToWeeklyAllowanceMapping[getStartOfCurrentWeek()] >= phunkPrice, "Weekly allowance exceeded");
  says: a sale needs the current week's allowance to cover the price
  for:
  - what
- id: deposit
  source: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  file: contracts/PhunkAuctionFlywheel.sol
  line: 348
  has: function depositEthWithWeeklySpendingLimits(uint[] calldata weekStarts, uint[] calldata weeklyLimits) public
    payable onlyRole(DEFAULT_ADMIN_ROLE)
  says: only admin-role holders deposit the ETH that sales pay out
  for:
  - whose
- id: setter
  source: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  file: contracts/PhunkAuctionFlywheel.sol
  line: 431
  has: function setAddressRegistry(AddressRegistry calldata _addressRegistry) external onlyRole(DEFAULT_ADMIN_ROLE)
  says: setAddressRegistry is callable by admin-role holders
  for:
  - action
  - evidence-2
  - justification
- id: assign
  source: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  file: contracts/PhunkAuctionFlywheel.sol
  line: 437
  has: addressRegistry = _addressRegistry;
  says: setAddressRegistry replaces the whole registry, the price-signer address included
  for:
  - action
  - evidence-2
  - justification
- id: registry
  call: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  fn: addressRegistry()(address,address,address,address,address,address,address,address,address)
  is:
  - '0x61f874551c69f0e40c9f55219107b408c989adec'
  - '0x769a9fe72ad5dd35d7a28ca85248f5ffd17916e9'
  - '0xf07468ead8cf26c752c676e43c814fee9c8cf402'
  - '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  - '0x514910771af9ca656af840dff83e8264ecf986ca'
  - '0xc780c666f17f661851ee11a8730b36d0b25219f9'
  - '0xb39185e33e8c28e0bb3dbbce24da5dea6379ae91'
  - '0xd3e31f8aac930e354283ca3efda1e22525f98af1'
  - '0xe6a11840b4f531530d35b252b2db709d0504a6be'
  says: the registry names the treasury and the price-signer address
  for:
  - evidence-1
- id: status
  call: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  fn: contractConfig()(uint256,bytes32,uint256,uint256,uint256,uint8)
  is:
  - 2500000000000000000
  - '0x3531323636383165386664633466626638323361383163636135633138623431'
  - 150
  - 40
  - 90
  - 2
  says: the status is 2, SIGNATURE_MODE_ACTIVE
  for:
  - what
- id: week
  call: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  fn: getStartOfCurrentWeek()(uint256)
  is: 1794787200
  says: the current week starts at 1794787200
  for:
  - what
- id: allowance
  call: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  fn: startOfWeekToWeeklyAllowanceMapping(uint256)(uint256)
  args:
  - 1794787200
  is: 0
  says: the allowance of the current week is 0
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  is: 0
  says: the contract's ETH balance is 0
  for:
  - what
- id: safeadmin
  call: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x61f874551c69f0e40c9f55219107b408c989adec'
  is: true
  says: the treasury Safe holds the default admin role
  for:
  - action
  - evidence-2
  - justification
- id: oldadmin1
  call: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xc2172a6315c1d7f6855768f843c420ebb36eda97'
  is: false
  says: the first constant admin address no longer holds the admin role
  for:
  - notes
- id: oldadmin2
  call: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b'
  is: false
  says: the second constant admin address no longer holds the admin role
  for:
  - notes
- id: rotatesim
  call: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  data: '0xd983ec4700000000000000000000000061f874551c69f0e40c9f55219107b408c989adec000000000000000000000000769a9fe72ad5dd35d7a28ca85248f5ffd17916e9000000000000000000000000f07468ead8cf26c752c676e43c814fee9c8cf402000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca000000000000000000000000c780c666f17f661851ee11a8730b36d0b25219f9000000000000000000000000b39185e33e8c28e0bb3dbbce24da5dea6379ae91000000000000000000000000d3e31f8aac930e354283ca3efda1e22525f98af1000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x61f874551c69f0e40c9f55219107b408c989adec'
  is: 0x
  says: a setAddressRegistry call from the treasury Safe that sets a new price signer does not revert
  for:
  - action
  - justification
- id: outsider
  call: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  data: '0xd983ec4700000000000000000000000061f874551c69f0e40c9f55219107b408c989adec000000000000000000000000769a9fe72ad5dd35d7a28ca85248f5ffd17916e9000000000000000000000000f07468ead8cf26c752c676e43c814fee9c8cf402000000000000000000000000c02aaa39b223fe8d0a0e5c4f27ead9083c756cc2000000000000000000000000514910771af9ca656af840dff83e8264ecf986ca000000000000000000000000c780c666f17f661851ee11a8730b36d0b25219f9000000000000000000000000b39185e33e8c28e0bb3dbbce24da5dea6379ae91000000000000000000000000d3e31f8aac930e354283ca3efda1e22525f98af1000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: missing role
  says: the same call from an address without the role reverts
  for:
  - notes
- id: threshold
  call: '0x61f874551c69f0e40c9f55219107b408c989adec'
  fn: getThreshold()(uint256)
  is: 3
  says: the treasury Safe's threshold is 3
  for:
  - evidence-2
- id: owners
  call: '0x61f874551c69f0e40c9f55219107b408c989adec'
  fn: getOwners()(address[])
  is:
  - '0xe5b8af85b59ae6ba159477841a4c3477f6573062'
  - '0xe58b357431dd78f7486ea5d6d034574c83c59f06'
  - '0xb396fca2d58421c550ce24ef4ecc2029233e0b31'
  - '0xbcf7b8242a24ab61aa29f645c208289c38bf8b5f'
  - '0xf1aa941d56041d47a9a18e99609a047707fe96c7'
  says: the treasury Safe has 5 owners
  for:
  - evidence-2
- id: safeadmin2
  call: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x769a9fe72ad5dd35d7a28ca85248f5ffd17916e9'
  is: true
  says: the second Safe holds the default admin role
  for:
  - evidence-2
- id: threshold2
  call: '0x769a9fe72ad5dd35d7a28ca85248f5ffd17916e9'
  fn: getThreshold()(uint256)
  is: 3
  says: the second Safe's threshold is 3
  for:
  - evidence-2
- id: owners2
  call: '0x769a9fe72ad5dd35d7a28ca85248f5ffd17916e9'
  fn: getOwners()(address[])
  is:
  - '0xf1aa941d56041d47a9a18e99609a047707fe96c7'
  - '0xbcf7b8242a24ab61aa29f645c208289c38bf8b5f'
  - '0xe58b357431dd78f7486ea5d6d034574c83c59f06'
  - '0xb396fca2d58421c550ce24ef4ecc2029233e0b31'
  says: the second Safe has 4 owners
  for:
  - evidence-2
- id: signercode
  code: '0xe6a11840b4f531530d35b252b2db709d0504a6be'
  is: empty
  says: the price-signer address has no code
  for:
  - notes
- id: signernonce
  nonce: '0xe6a11840b4f531530d35b252b2db709d0504a6be'
  is: 0
  says: the price-signer address has sent no transaction
  for:
  - notes
- id: no1271
  selector: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the runtime code has no isValidSignature(bytes32,bytes) selector
  for:
  - notes
- id: zero
  source: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 159
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: ECDSA calls ecrecover with all gas and rejects a zero recovery
  for:
  - notes
- id: lastsale
  tx: '0xe1b4160416df19d5569bd894cdfbcc5c786c56947631d0f08cb6ca6628d00f67'
  to: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  ok: true
  says: the transaction called this contract and succeeded
  for:
  - evidence-3
- id: salelog
  logs: '0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962'
  topic: '0xf29cd3d91b40acb68947fbf2fd0b2f12145fa2039cbed4bb0c4a415738e41fa0'
  from: 20408474
  to: 20408474
  count: 1
  says: one PhunkSoldViaSignature event in block 20,408,474
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-86b525ab, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: title/evidence-2: two Safes hold DEFAULT_ADMIN_ROLE, 0x61f874551c69f0e40c9f55219107b408c989adec
    (3 of 5) and 0x769a9fe72ad5dd35d7a28ca85248f5ffd17916e9 (3 of 4); the card should name both (e.g. ''an admin
    Safe''), fewest keys to rotate is 3 (the card was edited after this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: INFORMATIONAL (PQ-17): PhunkAuctionFlywheel signed sales trust one stored price-signer key; either
    admin Safe can replace it today. Refuter''s one objection (two admin Safes, not one) was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "b67f55b179288a16b6aad745e92b4d4db3987a328f834bc1009e7d8ffca92804"
related: []
---

## What happens

The Flywheel buys a Phunk and pays its seller ETH when one stored price-signer key signs the price with ECDSA. If that account takes real code, signed sales stop; an EIP-7702 delegation keeps working. Signed mode is on, but its weekly allowance and ETH are 0 and no calls came in 90 days: dormant.

## Evidence

- [sellPhunkWithSignature](https://etherscan.io/address/0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962#code) recovers the signer with ECDSA and requires it to equal the stored priceAppraisalSignerAddress.
- [setAddressRegistry](https://etherscan.io/address/0x86b525ab8c5c9b8852f3a1bc79376335bcd2f962#code) lets an admin replace it; two Safes hold the role: 0x61f874551c69f0e40c9f55219107b408c989adec (3 of 5) and 0x769a9fe72ad5dd35d7a28ca85248f5ffd17916e9 (3 of 4).
- A [signed sale](https://etherscan.io/tx/0xe1b4160416df19d5569bd894cdfbcc5c786c56947631d0f08cb6ca6628d00f67) ran in block 20,408,474.

## Reviewer notes

### Mechanism

sellPhunkWithSignature (lines 170-222) needs status SIGNATURE_MODE_ACTIVE (or testing with the tester role), hashes phunkId, price and expiry, recovers the signer with OpenZeppelin ECDSA (line 190) and requires it to equal addressRegistry.priceAppraisalSignerAddress (line 192): one key on the signed path. It then requires the week's allowance to cover the price (line 194), moves the seller's Phunk to addressToSendBoughtPhunksTo and pays the seller ETH from the contract (line 203). setAddressRegistry (lines 431-443, DEFAULT_ADMIN_ROLE) rewrites the whole registry, the signer included. At the block the signer 0xe6a11840b4f531530d35b252b2db709d0504a6be has no code and nonce 0; the treasury Safe 0x61f874551c69f0e40c9f55219107b408c989adec (Safe 1.3.0, 3 of 5) holds the admin role, and an eth_call of setAddressRegistry from it succeeds while an outsider is refused. The two constant admins 0xc2172a6315c1d7f6855768f843c420ebb36eda97 and 0xf9c2ba78ae44ba98888b0e9eb27eb63d576f261b no longer hold it. The ETH paid is deposited by admins (depositEthWithWeeklySpendingLimits, admin-only).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path for a signer with code: the contract has no isValidSignature (selector 0x1626ba7e absent), and sellPhunkWithSignature has no other branch (lines 189-192); nothing reads an isValidSignature answer from here.
- Ruled out: A fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas (ECDSA.sol line 157), so nothing breaks with nobody migrating.
- Ruled out: A signature checked later by another party: the signed price is checked in the same call that pays, so this is not a rechecked signature.
- Ruled out: An unset signer: priceAppraisalSignerAddress is set (registry check), and ECDSA returns InvalidSignature for a zero recovery (line 158).
- Ruled out: Other admin-role holders granted through grantAdminRole are known only from logs; the card names only the Safe, which a call shows holds the role.
- Ruled out: The one other copy of this code is not this card's subject.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
