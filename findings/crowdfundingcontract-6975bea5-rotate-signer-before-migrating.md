---
id: crowdfundingcontract-6975bea5-rotate-signer-before-migrating
format: 2
title: Dormant crowdfunding contract's project owner key must rotate before real code
status: confirmed
severity: INFORMATIONAL
justification: Uninitialized; once set up, a project owner whose account takes real code is refused until its key
  is replaced.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  name: CrowdfundingContract
  code: verified
  code_url: https://etherscan.io/address/0x6975bea5fcb19d108bec5040c36579e34c44c8cf#code
  copies: 1
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call initialize, then replace the project owner key with changeProjectOwner before its account takes real
  code.
evidence_level: source
checks:
- id: code
  code: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  is: contract
  bytes: 17253
  says: the address holds the 17,253-byte verified CrowdfundingContract code
  for:
  - notes
- id: not-proxy
  storage: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is zero: this address is not a proxy'
  for:
  - notes
- id: init-slot
  storage: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  slot: 0
  is: 0
  says: 'the Initializable word at slot 0 is zero: the initializer has never run'
  for:
  - evidence-3
  - what
- id: owner-zero
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: owner() is the zero address at the block
  for:
  - evidence-3
  - what
- id: admin-zero
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: adminAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: adminAddress() is the zero address at the block
  for:
  - evidence-3
  - what
- id: po-zero
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: projectOwnerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: projectOwnerAddress() is the zero address at the block
  for:
  - evidence-3
  - justification
  - what
- id: active-false
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: isActive()(bool)
  is: false
  says: isActive() is false at the block
  for:
  - evidence-3
  - what
- id: canwithdraw-false
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: canWithdraw()(bool)
  is: false
  says: canWithdraw() is false at the block
  for:
  - notes
- id: supply-zero
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: totalSupply()(uint256)
  is: 0
  says: totalSupply() is 0 at the block
  for:
  - notes
- id: minted-zero
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: totalMinted()(uint256)
  is: 0
  says: totalMinted() is 0 at the block
  for:
  - notes
- id: token-zero
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: tokenAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: tokenAddress() is the zero address at the block
  for:
  - notes
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  is: 0
  says: Multicall3 reports no ETH at this address at the block
  for:
  - notes
- id: init-open
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  data: '0xa2e6473700000000000000000000000000000000000000000000000000000000000003e80000000000000000000000000000000000000000000000000000000000000064000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000008697066733a2f2f78000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000009'
  is: 0x
  says: 'initialize succeeds from any caller at the block: the initializer is open'
  for:
  - action
  - evidence-2
  - evidence-3
  - justification
  - what
- id: erc1155
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 15
  has: ERC1155Upgradeable
  says: the contract is an ERC-1155 token and a UUPS contract
  for:
  - what
- id: presale-sig
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 79
  has: require(recoverSigner(_hash, signature) == projectOwnerAddress, "Address is not allowlisted");
  says: presaleMint requires the recovered signer to equal the stored project owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: presale-hash
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 78
  has: require(keccak256(abi.encodePacked(address(_ownerAddress),_customPricePerNft,_numberOfTokens,address(this)))==_hash,"Incorrect
    details passed");
  says: presaleMint binds the signature to the buyer, price, count and this contract
  for:
  - what
- id: presale-mint
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 82
  has: mintInternal(_ownerAddress, _numberOfTokens, _customPricePerNft);
  says: after the signature check presaleMint mints at the signed custom price
  for:
  - what
- id: recover
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  lines:
  - 188
  - 191
  has: return ECDSAUpgradeable.recover(messageDigest, signature);
  says: recoverSigner recovers the signature with OpenZeppelin ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 152
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery calls the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: zero-revert
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 152
  - 154
  has: return (address(0), RecoverError.InvalidSignature);
  says: a recovery that returns zero is treated as an error
  for:
  - action
  - justification
  - what
- id: revert-msg
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: ECDSA.recover reverts when ecrecover returns zero
  for:
  - what
- id: no-1271
  selector: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the final ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the legacy ERC-1271 selector is absent from the runtime code
  for:
  - evidence-1
  - what
- id: setter
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  lines:
  - 179
  - 182
  has: function changeProjectOwner(address _newProjectOwnerAddress) external onlyAdmin{
  says: changeProjectOwner replaces the stored project owner and is admin-only
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 181
  has: projectOwnerAddress = _newProjectOwnerAddress;
  says: changeProjectOwner writes the stored project owner key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-guard
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 180
  has: require(isActive&&(!canWithdraw),"cannot change project owner now");
  says: the change is allowed only while the sale is active and withdrawal is not allowed
  for:
  - action
  - what
- id: only-admin
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  lines:
  - 35
  - 38
  has: require(msg.sender == adminAddress, "Only admin can call this function");
  says: only the stored admin can call an admin-only function
  for:
  - evidence-2
  - what
- id: init-fn
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  lines:
  - 40
  - 60
  has: function initialize(
  says: initialize sets the contract up and is public
  for:
  - action
  - evidence-2
  - what
- id: init-modifier
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 48
  has: ) public initializer {
  says: initialize is guarded by the initializer modifier
  for:
  - action
  - evidence-2
  - what
- id: init-admin
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 54
  has: adminAddress = _adminAddress;
  says: initialize writes the admin address
  for:
  - evidence-2
  - what
- id: init-po
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 55
  has: projectOwnerAddress = _projectOwnerAddress;
  says: initialize writes the project owner key
  for:
  - action
  - evidence-2
  - what
- id: init-active
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 57
  has: isActive = true;
  says: initialize makes the sale active
  for:
  - action
  - what
- id: authorize
  source: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  file: contracts/CrowdfundingContract.sol
  line: 194
  has: function _authorizeUpgrade(address newImplementation) internal override onlyOwner {}
  says: only the owner can upgrade the implementation
  for:
  - notes
- id: setter-reverts
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: changeProjectOwner(address)()
  args:
  - '0x0000000000000000000000000000000000000005'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: Only admin can call this function
  says: 'at the block changeProjectOwner reverts for any caller: the admin is zero'
  for:
  - notes
- id: setter-works
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: changeProjectOwner(address)()
  args:
  - '0x0000000000000000000000000000000000000005'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0x6975bea5fcb19d108bec5040c36579e34c44c8cf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000132': '0x0000000000000000000000000000000000000000000000000000000000000009'
        '0x0000000000000000000000000000000000000000000000000000000000000137': '0x0000000000000000000000000000000000000000000000000000000000000100'
  is: []
  says: with adminAddress set to the caller and isActive true, changeProjectOwner succeeds
  for:
  - action
  - justification
  - what
- id: setter-closed
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: changeProjectOwner(address)()
  args:
  - '0x0000000000000000000000000000000000000005'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0x6975bea5fcb19d108bec5040c36579e34c44c8cf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000132': '0x0000000000000000000000000000000000000000000000000000000000000009'
        '0x0000000000000000000000000000000000000000000000000000000000000137': '0x0000000000000000000000000000000000000000000000000000000000000101'
  reverts_with: cannot change project owner now
  says: with withdrawal allowed, changeProjectOwner reverts even for the admin
  for:
  - notes
- id: presale-unset
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: presaleMint(bytes32,bytes,uint256,uint256,address)()
  args:
  - '0x42e0db7675b80aeb92c5b60315ab5fccad3214acbe73672d2b356f5605997dd5'
  - '0x62f0e7950ec6ea8df71b85da9a1fd665005938a68fcdc6b3a0a8308d42ad7ef1237f91fb187361b0b0f0484885fec1e16257e1858106b9ba9e134c18daf2fd2e1b'
  - 1
  - 100
  - '0x0000000000000000000000000000000000000009'
  from: '0x0000000000000000000000000000000000000009'
  reverts_with: Address is not allowlisted
  says: with no project owner set, presaleMint refuses a valid signature at the block
  for:
  - notes
- id: presale-ok
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: presaleMint(bytes32,bytes,uint256,uint256,address)()
  args:
  - '0x42e0db7675b80aeb92c5b60315ab5fccad3214acbe73672d2b356f5605997dd5'
  - '0x62f0e7950ec6ea8df71b85da9a1fd665005938a68fcdc6b3a0a8308d42ad7ef1237f91fb187361b0b0f0484885fec1e16257e1858106b9ba9e134c18daf2fd2e1b'
  - 1
  - 100
  - '0x0000000000000000000000000000000000000009'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0x6975bea5fcb19d108bec5040c36579e34c44c8cf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000133': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  reverts_with: Cannot Mint
  says: with projectOwnerAddress set to the signer, the signature passes and the mint stops at the inactive-sale
    guard
  for:
  - notes
- id: presale-wrong
  call: '0x6975bea5fcb19d108bec5040c36579e34c44c8cf'
  fn: presaleMint(bytes32,bytes,uint256,uint256,address)()
  args:
  - '0x42e0db7675b80aeb92c5b60315ab5fccad3214acbe73672d2b356f5605997dd5'
  - '0x62f0e7950ec6ea8df71b85da9a1fd665005938a68fcdc6b3a0a8308d42ad7ef1237f91fb187361b0b0f0484885fec1e16257e1858106b9ba9e134c18daf2fd2e1b'
  - 1
  - 100
  - '0x0000000000000000000000000000000000000009'
  from: '0x0000000000000000000000000000000000000009'
  override:
    '0x6975bea5fcb19d108bec5040c36579e34c44c8cf':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000133': '0x0000000000000000000000000000000000000000000000000000000000000008'
  reverts_with: Address is not allowlisted
  says: with projectOwnerAddress set to another address, the signature is refused
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-6975bea5, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Uninitialized CrowdfundingContract UUPS implementation: presaleMint compares an ECDSA-recovered signer
    with projectOwnerAddress, so a project owner account with real code is refused until the key is replaced; INFORMATIONAL
    migration notice, PQ-17, because nothing breaks until a holder moves its own account to code. Fix: call initialize,
    then changeProjectOwner while the sale is active and not successful. No corrections: the author''s draft and
    the refuter''s agreement stand.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 holds: presaleMint compares recoverSigner with stored projectOwnerAddress (line 79), changeProjectOwner (179-182) is onlyAdmin, initialize is open and state read as uninitialized/dormant."
  claims: "2942ed0c482963144d2070a567256b6dbf3631a58033259d0fc6494704194339"
related: []
---

## What happens

presaleMint mints ERC-1155 NFTs on an ECDSA signature from the stored project owner key. Uninitialized: anyone can call initialize; while active and not successful the admin can replace the key with changeProjectOwner. A project owner with real code is refused; an EIP-7702 delegation still works.

## Evidence

- The [verified source](https://etherscan.io/address/0x6975bea5fcb19d108bec5040c36579e34c44c8cf#code) recovers the presale signature with ECDSA and compares it with projectOwnerAddress; no ERC-1271 path.
- [changeProjectOwner](https://etherscan.io/address/0x6975bea5fcb19d108bec5040c36579e34c44c8cf#code) replaces the project owner key and requires the admin; initialize sets both and is open at the block.
- [projectOwnerAddress()](https://etherscan.io/address/0x6975bea5fcb19d108bec5040c36579e34c44c8cf#readContract) returns zero, initialize() succeeds, and owner and admin are zero: the contract is uninitialized.

## Reviewer notes

### Mechanism

CrowdfundingContract is a UUPS implementation (upgradeTo/upgradeToAndCall selectors; _authorizeUpgrade onlyOwner, line 194), not a proxy (EIP-1967 implementation slot zero). Storage is zero at the block: slot 0 (Initializable), owner (51), adminAddress (306), projectOwnerAddress (307), isActive (311), totalSupply, totalMinted and tokenAddress; it holds no ETH (Multicall3). initialize (lines 40-60, public initializer) succeeds from 0x...09: dormant, not closed. presaleMint (lines 70-83) requires the hash of buyer, price, count and this contract (line 78), recoverSigner(_hash, signature) == projectOwnerAddress (line 79), the signature unused (80-81), then mints. recoverSigner (188-191) builds the EIP-191 digest and calls ECDSAUpgradeable.recover, which calls ecrecover (ECDSAUpgradeable.sol line 152) and reverts when it returns zero (lines 153-154, 27). changeProjectOwner (179-182) is onlyAdmin (35-38) and requires isActive && !canWithdraw; it succeeds with adminAddress set to the caller and isActive true (state override) and reverts with canWithdraw true. ERC-1271 selectors absent.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path: both isValidSignature selectors are absent; presaleMint compares recoverSigner with projectOwnerAddress (lines 79, 188-191).
- Ruled out: A fixed gas amount: ecrecover is called from Solidity with no gas operand (ECDSAUpgradeable.sol line 152); no replay.
- Ruled out: A signature rechecked after another party relied on it: the check is in the same call that mints (lines 79, 82).
- Ruled out: Closed for good: no. Uninitialized (slot 0 zero; owner, adminAddress, projectOwnerAddress zero; isActive false), but initialize is public and succeeds from 0x...09, setting admin, project owner and isActive true; changeProjectOwner and upgrade (line 194) can still replace the key.
- Ruled out: A live signer at the block: projectOwnerAddress() is zero; presaleMint with a valid signature and no override reverts 'Address is not allowlisted'.
- Ruled out: Not an unused implementation behind proxies: the EIP-1967 slot is zero; copies and dependents are empty in the dossier.
- Ruled out: A direct call doing the same: mint and assistedMint need no signature but charge pricePerNft; only presaleMint passes the signed custom price (lines 63, 67, 82).
- Ruled out: Setter guards: changeProjectOwner reverts 'Only admin can call this function' at the block and 'cannot change project owner now' with canWithdraw true; it succeeds with adminAddress set to the caller and isActive true.
- Ruled out: An EIP-7702 delegation still recovers under EIP-8151; an account with real code stops recovering (ECDSAUpgradeable.sol lines 152-154 revert on zero).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
