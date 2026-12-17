---
id: auctionhouse-75557485-rotate-signer-before-migrating
format: 2
title: AuctionHouse stops taking signed bids if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the signer account takes real code; the signer can grant the role to a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x755574858886447761ad924d01767635369e9474'
  name: AuctionHouse
  code: verified
  code_url: https://etherscan.io/address/0x6ddade875f341ed3a1429434c99929f36a624f49#code
  proxy_of: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  copies: 1
  upgradeable: 'no'
  admin: '0xd73ac643b9698c2b173462016b7f2aca5553c530'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Grant DEFAULT_ADMIN_ROLE to a new signer key with grantRole, and revoke the old one, before the signer's
  account takes real code.
evidence_level: source
checks:
- id: clone-code
  code: '0x755574858886447761ad924d01767635369e9474'
  is: contract
  bytes: 45
  says: the address holds 45 bytes of clone code at the block
  for:
  - evidence-3
  - what
- id: clone-target
  bytecode: '0x755574858886447761ad924d01767635369e9474'
  has: 6ddade875f341ed3a1429434c99929f36a624f49
  says: the clone's code embeds the AuctionHouse implementation 0x6ddade875f341ed3a1429434c99929f36a624f49
  for:
  - evidence-3
  - what
- id: impl-code
  code: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  is: contract
  bytes: 9362
  says: the implementation holds 9,362 bytes of verified contract code at the block
  for:
  - what
- id: init-slot
  storage: '0x755574858886447761ad924d01767635369e9474'
  slot: '0x0'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'storage slot 0 holds 1: the clone''s initializers are locked'
  for:
  - evidence-3
- id: init-reverts
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: initialize(address,address,address,uint128,address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  - '0x0000000000000000000000000000000000000002'
  - '0x0000000000000000000000000000000000000003'
  - 1
  - '0x0000000000000000000000000000000000000004'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Initializable: contract is already initialized'
  says: 'initialize reverts: the clone''s initializers are locked'
  for:
  - evidence-3
- id: role-count
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: one account holds DEFAULT_ADMIN_ROLE at the block
  for:
  - evidence-2
- id: role-member
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0xd73ac643b9698c2b173462016b7f2aca5553c530'
  says: the only DEFAULT_ADMIN_ROLE holder is 0xd73ac643b9698c2b173462016b7f2aca5553c530
  for:
  - action
  - admin
  - evidence-2
  - justification
  - what
- id: has-role
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xd73ac643b9698c2b173462016b7f2aca5553c530'
  is: true
  says: the admin account holds DEFAULT_ADMIN_ROLE at the block
  for:
  - action
  - admin
- id: role-admin
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: DEFAULT_ADMIN_ROLE is its own admin role
  for:
  - what
- id: admin-eoa
  code: '0xd73ac643b9698c2b173462016b7f2aca5553c530'
  is: empty
  says: the admin signer account holds no code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-nonce
  nonce: '0xd73ac643b9698c2b173462016b7f2aca5553c530'
  is: 160
  says: the admin signer account has sent 160 transactions at the block
  for:
  - action
  - evidence-2
- id: grant-admin
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: grantRole(bytes32,address)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000001234'
  from: '0xd73ac643b9698c2b173462016b7f2aca5553c530'
  is: 0x
  says: an eth_call from the admin account to grantRole succeeds, so it can replace the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: grant-stranger
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: grantRole(bytes32,address)()
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x0000000000000000000000000000000000001234'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: an account without the role cannot call grantRole
  for:
  - notes
- id: create-admin
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: createAuction(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0xd73ac643b9698c2b173462016b7f2aca5553c530'
  is: 0x
  says: an eth_call from the admin account to createAuction succeeds, so it can open an auction
  for:
  - what
- id: create-stranger
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: createAuction(bytes32)()
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000000000000000000000000000
  says: an account without the role cannot create an auction
  for:
  - notes
- id: verify-zero-revert
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: verify((address,bytes32,uint256),bytes)(bool,address)
  args:
  - - '0x0000000000000000000000000000000000000001'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 1
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: 'ECDSA: invalid signature'
  says: 'a signature that recovers to address zero makes verify revert with ECDSA: invalid signature'
  for:
  - evidence-1
  - what
- id: verify-test
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: verify((address,bytes32,uint256),bytes)(bool,address)
  args:
  - - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
    - '0x2222222222222222222222222222222222222222222222222222222222222222'
    - 1000000000000000
  - '0x4193b268abb5e8298b1b440297bfbac09d093a4d94f29454ce9f9ef22ba11c493ff9f2fd7322ab66a11a7216cdbf85066be70d7fa3acf44de99ff4ac7fd1303d1c'
  is:
  - false
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: a valid ECDSA signature from an account without the role returns false and the recovered signer
  for:
  - what
- id: verify-holder
  call: '0x755574858886447761ad924d01767635369e9474'
  fn: verify((address,bytes32,uint256),bytes)(bool,address)
  args:
  - - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
    - '0x2222222222222222222222222222222222222222222222222222222222222222'
    - 1000000000000000
  - '0x4193b268abb5e8298b1b440297bfbac09d093a4d94f29454ce9f9ef22ba11c493ff9f2fd7322ab66a11a7216cdbf85066be70d7fa3acf44de99ff4ac7fd1303d1c'
  is:
  - true
  - '0x70997970c51812dc3a010c7d01b50e0d17dc79c8'
  override:
    '0x755574858886447761ad924d01767635369e9474':
      stateDiff:
        '0x5a2470a31d7d9dc680659965ab3ebefb445ef52f4f9004a84957bdba60132988': '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: with the role slot stubbed to grant the signer the role, the same signature returns true
  for:
  - what
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x755574858886447761ad924d01767635369e9474'
  is: 0
  says: the clone holds 0 wei at the block
  for:
  - evidence-3
- id: nft-slot
  storage: '0x755574858886447761ad924d01767635369e9474'
  slot: '0x101'
  is: '0x000000000000000000000000078776ae57b2632ca6f454cf86c3981fa6ba490b'
  says: storage slot 257 holds the collection address 0x078776ae57b2632ca6f454cf86c3981fa6ba490b
  for:
  - evidence-3
  - what
- id: nft-name
  call: '0x078776ae57b2632ca6f454cf86c3981fa6ba490b'
  fn: name()(string)
  is: Bauhaus
  says: the collection's name is Bauhaus
  for:
  - evidence-3
  - what
- id: nft-supply
  call: '0x078776ae57b2632ca6f454cf86c3981fa6ba490b'
  fn: totalSupply()(uint256)
  is: 3
  says: the collection has 3 tokens at the block
  for:
  - notes
- id: nft-owner
  call: '0x078776ae57b2632ca6f454cf86c3981fa6ba490b'
  fn: owner()(address)
  is: '0xd73ac643b9698c2b173462016b7f2aca5553c530'
  says: the collection's owner is the same admin account
  for:
  - notes
- id: no-1271-32
  selector: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation has no ERC-1271 bytes32 signature selector
  for:
  - notes
- id: no-1271-b
  selector: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the implementation has no legacy ERC-1271 signature selector
  for:
  - notes
- id: src-verify
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: contracts/auctions/AuctionHouse.sol
  line: 124
  has: return (hasRole(DEFAULT_ADMIN_ROLE, signer), signer);
  says: verify requires the recovered signer to hold DEFAULT_ADMIN_ROLE
  for:
  - evidence-1
  - what
- id: src-recover
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: contracts/auctions/AuctionHouse.sol
  line: 245
  has: return _hashTypedDataV4(keccak256(_encodeRequest(_req))).recover(_signature);
  says: recoverAddress recovers the bid request signer with ECDSA
  for:
  - evidence-1
  - what
- id: src-placebid
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: contracts/auctions/AuctionHouse.sol
  lines:
  - 133
  - 135
  has: if (!success) { revert InvalidSignature(signer); }
  says: placeBid reverts when verify returns false
  for:
  - evidence-1
  - what
- id: src-ecdsa
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 157
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: src-zero
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 158
  - 159
  has: if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: a recovery to address zero is an InvalidSignature error
  for:
  - justification
  - what
- id: src-throw
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: 'InvalidSignature reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: src-grant
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 150
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: grantRole is restricted to the role's admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: src-revoke
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 165
  - 167
  has: function revokeRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
    _revokeRole(role, account); }
  says: revokeRole is restricted to the role's admin and removes an account from the role
  for:
  - what
- id: src-roleadmin
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  lines:
  - 134
  - 136
  has: function getRoleAdmin(bytes32 role) public view virtual override returns (bytes32) { return _roles[role].adminRole;
    }
  says: a role's admin is its stored adminRole, and DEFAULT_ADMIN_ROLE is its own
  for:
  - action
  - justification
  - what
- id: src-defaultrole
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: '@openzeppelin/contracts-upgradeable/access/AccessControlUpgradeable.sol'
  line: 63
  has: bytes32 public constant DEFAULT_ADMIN_ROLE = 0x00;
  says: DEFAULT_ADMIN_ROLE is the zero role id
  for:
  - action
- id: src-init
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: '@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol'
  lines:
  - 80
  - 83
  has: '(isTopLevelCall && _initialized < 1) || (!AddressUpgradeable.isContract(address(this)) && _initialized ==
    1), "Initializable: contract is already initialized"'
  says: the initializer modifier refuses a second call once initialized
  for:
  - notes
- id: src-init-admin
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: contracts/auctions/AuctionHouse.sol
  line: 81
  has: _setupRole(DEFAULT_ADMIN_ROLE, _defaultAdmin);
  says: initialize grants DEFAULT_ADMIN_ROLE to its default admin
  for:
  - notes
- id: src-create
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: contracts/auctions/AuctionHouse.sol
  lines:
  - 160
  - 162
  has: function createAuction(bytes32 auctionId) external onlyRole(DEFAULT_ADMIN_ROLE) AuctionDoesntExists(auctionId)
    {
  says: createAuction is restricted to DEFAULT_ADMIN_ROLE
  for:
  - what
- id: src-fiat
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: contracts/auctions/AuctionHouse.sol
  lines:
  - 169
  - 172
  has: function placeFiatBid(BidRequest calldata _req) external onlyRole(DEFAULT_ADMIN_ROLE) AuctionExists(_req.auctionId)
    BidIsValid(_req.auctionId, _req.amount) {
  says: placeFiatBid is restricted to DEFAULT_ADMIN_ROLE and takes no signature
  for:
  - notes
- id: src-end
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: contracts/auctions/AuctionHouse.sol
  lines:
  - 187
  - 189
  has: function endAuction(bytes32 auctionId, address winningAccount, string calldata uri) external onlyRole(DEFAULT_ADMIN_ROLE)
    AuctionExists(auctionId) {
  says: endAuction is restricted to DEFAULT_ADMIN_ROLE
  for:
  - what
- id: src-msgvalue
  source: '0x6ddade875f341ed3a1429434c99929f36a624f49'
  file: contracts/auctions/AuctionHouse.sol
  lines:
  - 136
  - 141
  has: if (msg.sender != _req.account) { revert AccountMismatch(msg.sender, _req.account); } if (msg.value != _req.amount)
    { revert ETHMismatch(msg.value, _req.amount); }
  says: placeBid requires the bidder to send the bid amount and be the request's account
  for:
  - what
- id: ref-7702
  ref: https://github.com/ethereum/pq-chain-analysis/blob/5ac2d6a3921dbedaec2ffeeaaeebca35523c803e/studies/eip-8151-impact/README.md
  says: 'the study''s published change: ecrecover returns the address only for empty code or a 7702 delegation'
  for:
  - evidence-1
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-75557485, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the AuctionHouse clone 0x755574858886447761ad924d01767635369e9474 runs
    implementation 0x6ddade875f341ed3a1429434c99929f36a624f49; placeBid calls verify, which recovers the bid signer
    with ECDSA and requires DEFAULT_ADMIN_ROLE (AuctionHouse.sol 124, 245). The sole role holder is 0xd73ac643b9698c2b173462016b7f2aca5553c530
    (no code, nonce 160), which can grant and revoke the role; an EIP-7702 delegation still recovers. The clone
    holds no ETH at the block and its collection is Bauhaus (0x078776ae57b2632ca6f454cf86c3981fa6ba490b). Refuter
    agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBid's verify recovers the bid signer with ecrecover and requires DEFAULT_ADMIN_ROLE (AuctionHouse.sol:124,245); the sole role holder is an EOA that can grantRole, so PQ-17 holds."
  claims: "b277a0b9a65e438d685a6090d5347bcadf01e7224f3b0fa3a134cc6ed6fc947b"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: placeBid's verify recovers the bid signer with ecrecover and requires DEFAULT_ADMIN_ROLE (AuctionHouse.sol:124,245); the sole role holder is an EOA that can grantRole, so PQ-17 holds."
  claims: "b277a0b9a65e438d685a6090d5347bcadf01e7224f3b0fa3a134cc6ed6fc947b"
related: []
---

## What happens

This clone runs an auction house for the Bauhaus collection. An admin opens an auction with createAuction; a bid through placeBid needs an ECDSA signature from an account holding the admin role. If that account takes real code, every signed bid reverts until the key is replaced.

## Evidence

- The [verified source](https://etherscan.io/address/0x6ddade875f341ed3a1429434c99929f36a624f49#code) shows placeBid calls verify, which recovers the bid request's signer with ECDSA and requires DEFAULT_ADMIN_ROLE; an EIP-7702 delegation still recovers.
- The [verified source](https://etherscan.io/address/0x6ddade875f341ed3a1429434c99929f36a624f49#code) shows grantRole lets a role's admin grant it to a new key; 0xd73ac643b9698c2b173462016b7f2aca5553c530 holds the role alone and has no code.
- The [clone](https://etherscan.io/address/0x755574858886447761ad924d01767635369e9474) holds no ETH at the block, its initializers are locked, and its collection is Bauhaus.

## Reviewer notes

### Mechanism

This is an EIP-1167 clone of AuctionHouse 0x6ddade875f341ed3a1429434c99929f36a624f49; slot 0 is 1 (initializers locked) and its state is its own. placeBid (AuctionHouse.sol lines 128-155) needs an existing auction, calls verify (lines 122-125) and reverts InvalidSignature when false (lines 133-135). verify calls recoverAddress (lines 244-246), which hashes the BidRequest and calls ECDSAUpgradeable.recover(_signature); tryRecover calls ecrecover (ECDSAUpgradeable.sol line 157), and when it returns zero, _throwError reverts 'ECDSA: invalid signature' (lines 27, 158-159). Under EIP-8151 ecrecover returns nothing for an account with real code, so placeBid reverts for every bid. Otherwise verify returns hasRole(DEFAULT_ADMIN_ROLE, signer) (line 124). The role is held by 0xd73ac643b9698c2b173462016b7f2aca5553c530 alone (sole member, an EOA with nonce 160). grantRole and revokeRole (AccessControlUpgradeable.sol lines 150-167) are onlyRole(getRoleAdmin(role)); getRoleAdmin(DEFAULT_ADMIN_ROLE) is 0 (lines 134-136), so the holder can grant the role to a new key; an eth_call from it to grantRole succeeds. createAuction, placeFiatBid and endAuction are onlyRole(DEFAULT_ADMIN_ROLE) and check msg.sender, so the admin can still call them after migrating.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: No ERC-1271 path: neither isValidSignature selector is in the implementation; verify only calls recover and hasRole.
- Ruled out: No second signed path: verify is called only from placeBid; createAuction, placeFiatBid and endAuction are onlyRole(DEFAULT_ADMIN_ROLE) on msg.sender.
- Ruled out: placeFiatBid is admin-only and records a fiat bid with no ETH, so bidders have no unsigned ETH bid path.
- Ruled out: Initializers locked: slot 0 is 1 and initialize reverts.
- Ruled out: The signer account 0xd73ac643b9698c2b173462016b7f2aca5553c530 has no code and nonce 160; its role is its own admin and an eth_call from it to grantRole succeeds.
- Ruled out: The signed path is not closed: an eth_call from the admin to createAuction (onlyRole(DEFAULT_ADMIN_ROLE)) succeeds.
- Ruled out: The clone holds 0 wei; the admin can still call endAuction directly after migrating, so no funds are locked.
- Ruled out: The Bauhaus collection 0x078776ae57b2632ca6f454cf86c3981fa6ba490b is the clone's nft (slot 257), owned by the same admin; it is not a signature checker.
- Ruled out: An EIP-7702 delegation still recovers; only real code at the signer breaks the recovery.
- Ruled out: This is the initialized clone in use; the implementation and the five other clones are separate addresses.
- Ruled out: No fixed gas amount goes to the precompile, so nothing fails under EIP-8151 with nobody migrating.
- Ruled out: The study's tables have no leads for this row; the finding rests on source and state checks.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
