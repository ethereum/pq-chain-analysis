---
id: satoshiflowers-3cc84c60-fixed-signer
format: 2
title: Whitelist minters lose the private mint if the approver key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Only breaks if the approver key's account takes real code; minters submit its signatures and cannot
  vouch for it.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  name: SatoshiFlowers
  code: verified
  code_url: https://etherscan.io/address/0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9eb3a30117810d5a36568714eb5350480942f644'
value:
  usd: 135
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new mint with a replaceable approver key, or keep the approver key's account without real code,
  before it migrates.
evidence_level: source
checks:
- id: is-approved
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiConfig.sol
  lines:
  - 83
  - 92
  has: ECDSALibrary.recover(abi.encodePacked(msg.sender), signature)
  says: the approval modifier recovers the signer of the caller's address and requires it to hold the role
  for:
  - evidence-1
  - justification
  - what
- id: roles
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiConfig.sol
  lines:
  - 24
  - 25
  has: bytes32 internal constant PRIVATEMINT_APPROVER = keccak256("PRIVATE");
  says: the private mint approver role is keccak256 of PRIVATE
  for:
  - evidence-1
  - what
- id: ctor
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiConfig.sol
  lines:
  - 106
  - 109
  has: _grantRole(PRIVATEMINT_APPROVER, 0xaA76a7825801148B406A9b41E4bB846c8aCb4B30);
  says: the constructor grants the private approver role once to the fixed key 0xaA76…4B30
  for:
  - action
  - evidence-1
  - justification
  - what
- id: private-mint
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiFlowers.sol
  lines:
  - 38
  - 52
  has: isApproved(signature, PRIVATEMINT_APPROVER)
  says: privateMint requires the approval check with the private approver role
  for:
  - evidence-1
  - what
- id: free-mint
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiFlowers.sol
  lines:
  - 19
  - 33
  has: isApproved(signature, FREEMINT_APPROVER)
  says: freeMint requires the approval check with the free mint role
  for:
  - notes
- id: free-closed-src
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiConfig.sol
  lines:
  - 111
  - 114
  has: return block.number > FREEMINT_END_BLOCK;
  says: the free mint closes once the block passes the constant end block
  for:
  - what
- id: free-closed-req
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiFlowers.sol
  line: 26
  has: require(!freemintClosed(), "Free Mint is over");
  says: freeMint reverts once freemintClosed() is true
  for:
  - what
- id: free-closed
  call: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: freemintClosed()(bool)
  is: true
  says: freemintClosed() is true at the block
  for:
  - what
- id: recover-hash
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: libraries/ECDSALibrary.sol
  lines:
  - 112
  - 115
  has: bytes32 hash = keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n32", keccak256(data)));
  says: the signature is over the caller's address with the Ethereum signed message prefix
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: libraries/ECDSALibrary.sol
  line: 182
  has: address signer = ecrecover(hash, v, r, s);
  says: the signer comes from the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: ecdsa-zero
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: libraries/ECDSALibrary.sol
  lines:
  - 182
  - 185
  has: if (signer == address(0)) {
  says: an empty recovery returns the InvalidSignature error
  for:
  - justification
  - what
- id: throw
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: libraries/ECDSALibrary.sol
  lines:
  - 25
  - 26
  has: 'revert("ECDSA: invalid signature");'
  says: an empty recovery makes the library revert with this error
  for:
  - justification
  - what
- id: zero-recovery
  call: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x92eca5b40000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: 'ECDSA: invalid signature'
  says: a signature that recovers nothing reverts the private mint with the ECDSA error
  for:
  - evidence-3
  - what
- id: unapproved
  call: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  from: '0x00000000000000000000000000000000000000aa'
  data: '0x92eca5b400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000004121715abcb341cb8d098c424c9746a037a9a679d3bdc56997207cba7079df5bb9447405051c0d5e08f304d4597bb531370c9c409c044df3f41460f7d2379765241c00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: You have not been approved for that type of mint
  says: a valid signature from a key without the role is refused with the approval error
  for:
  - evidence-3
- id: role-override
  call: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  from: '0x9eb3a30117810d5a36568714eb5350480942f644'
  data: '0x92eca5b4000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041eaeb3d240c4baad9e4c5dc979e790ed7c805abc5d60d699aa52f47f4b4555ea346038177460e167802e44df40100baf45d89d6dd19df6fb302267dabb86a83f91b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6':
      stateDiff:
        '0x930491e9139837a3aaee743b89450c338e82f8febf589abc08a6b8c23bb06241': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: You must send the right amount
  says: with the signer's role slot set, the call passes the signature check and reaches the price check
  for:
  - evidence-3
- id: private-role-held
  call: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0xf00e4b518efc87d303e5c61b61e77bf6be54166541794bb4ef7d5eb34b79c605'
  - '0xaa76a7825801148b406a9b41e4bb846c8acb4b30'
  is: true
  says: the fixed key 0xaA76…4B30 holds the private approver role at the block
  for:
  - evidence-3
  - what
- id: free-role-held
  call: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x4d5814656ab8bb75753e7152c3f06382e112c82b3a83bb5cffd5c8b7bd8dc44d'
  - '0xbf29eb12a73f7fcae5adc5dfa48859cce4ba3908'
  is: true
  says: the fixed key 0xbf29…3908 holds the free mint role at the block
  for:
  - notes
- id: key-code
  code: '0xaa76a7825801148b406a9b41e4bb846c8acb4b30'
  is: empty
  says: the private approver key's account has no code at the block
  for:
  - action
  - evidence-3
  - justification
- id: key-nonce
  nonce: '0xaa76a7825801148b406a9b41e4bb846c8acb4b30'
  is: 0
  says: the private approver key has never sent a transaction
  for:
  - notes
- id: grant-admin
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: '@openzeppelin/contracts/access/AccessControl.sol'
  lines:
  - 130
  - 132
  has: function grantRole(bytes32 role, address account) public virtual override onlyRole(getRoleAdmin(role)) {
  says: granting a role requires the caller to hold the role's admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-admin
  call: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: getRoleAdmin(bytes32)(bytes32)
  args:
  - '0xf00e4b518efc87d303e5c61b61e77bf6be54166541794bb4ef7d5eb34b79c605'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the private role's admin role is the default admin role
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-grant-logs
  logs: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  topics:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  from: 14571230
  to: 14571230
  count: 0
  says: no default admin role was granted in the deployment block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: role-grant-logs
  logs: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 14571230
  to: 14571230
  count: 2
  has: f00e4b518efc87d303e5c61b61e77bf6be54166541794bb4ef7d5eb34b79c605
  says: the deployment block emitted two role grants, including the private role
  for:
  - evidence-2
- id: deploy-tx
  tx: '0xf520c332c122e1e89e50a558324dd4515222d36b22795e993726b6368ec55d93'
  to: null
  ok: true
  says: the deployment transaction created this contract and succeeded
  for:
  - evidence-2
- id: admin-owner
  call: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0x9eb3a30117810d5a36568714eb5350480942f644'
  is: false
  says: the owner does not hold the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-key
  call: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xaa76a7825801148b406a9b41e4bb846c8acb4b30'
  is: false
  says: the private approver key does not hold the default admin role
  for:
  - what
- id: impl-slot
  storage: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is empty
  for:
  - action
  - upgradeable
  - what
- id: upgrade-to
  selector: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - action
  - upgradeable
  - what
- id: upgrade-to-call
  selector: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: the code has no upgradeToAndCall function
  for:
  - action
  - upgradeable
  - what
- id: no-1271
  selector: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 signature check
  for:
  - notes
- id: no-1271-legacy
  selector: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - notes
- id: public-mint
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiFlowers.sol
  lines:
  - 56
  - 68
  has: function publicMint(uint256 quantity)
  says: publicMint mints without a signature check
  for:
  - notes
- id: prices
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiConfig.sol
  lines:
  - 30
  - 34
  has: uint256 public constant PUBLIC_PRICE = 0.03 ether;
  says: the public mint price is 0.03 ETH and the private mint's is 0.025 ETH
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  is: '75000000000000000'
  says: the contract holds 0.075 ETH at the block
  for:
  - whose
- id: transfer-funds
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiConfig.sol
  lines:
  - 117
  - 119
  has: payable(BANK).transfer(address(this).balance);
  says: the contract sends its balance to the project wallet BANK
  for:
  - whose
- id: mint-pays
  source: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  file: contracts/SatoshiFlowers.sol
  line: 45
  has: hasTheRightAmount(PRESALE_PRICE * quantity)
  says: the private mint charges the caller the price of the NFTs
  for:
  - whose
- id: total-supply
  call: '0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6'
  fn: totalSupply()(uint256)
  is: 3
  says: three tokens exist at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3cc84c60, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SatoshiFlowers 0x3cc84c60: privateMint calls isApproved(signature, PRIVATEMINT_APPROVER) (SatoshiConfig.sol
    83-92), which recovers the signer of msg.sender with ECDSA and requires hasRole(PRIVATEMINT_APPROVER, signer);
    the constructor granted that role once to 0xaA76...4B30 and freeMint''s role to 0xbf29...3908 (SatoshiConfig.sol
    106-109). No account holds DEFAULT_ADMIN_ROLE: the deployment block emitted only the two role grants and getRoleAdmin(PRIVATE)
    is DEFAULT_ADMIN_ROLE, so grantRole cannot be called; the contract is not a proxy and has no setter. The free
    mint is closed at the block (freemintClosed true) while privateMint is open: an unapproved signature reverts,
    and with the role slot set the same call passes the signature check and reaches the price check. INFORMATIONAL
    PQ-17 migration notice, unfixed third-party: minters submit the approver key''s voucher and cannot make it vouch
    if the key''s account takes real code. The team deploys a new mint with a replaceable approver key or keeps
    the key''s account without real code. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateMint requires an ECDSA recovery of msg.sender to hold a role granted once in the constructor; no admin role and no upgrade exist, so minters submitting the key's voucher lose the private mint if the key takes real code (third-party)."
  claims: "66b6b2aa9e71d04dd07778c7e6c4637fb747e606c560ee61572470cc8dcab453"
related: []
---

## What happens

The private mint recovers the signer of the caller's address with ECDSA and requires the key granted the approver role in the constructor. The free mint is closed; if the approver key's account takes real code, recovery returns nothing, minters' private mints revert, and the key cannot be replaced.

## Evidence

- [The source](https://etherscan.io/address/0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6#code) recovers the caller's address from the mint signature with ECDSA and requires the fixed key granted the role.
- [The deployment transaction](https://etherscan.io/tx/0xf520c332c122e1e89e50a558324dd4515222d36b22795e993726b6368ec55d93) emitted only two role grants to fixed keys; no account holds the admin role.
- [At the block](https://etherscan.io/address/0x3cc84c6080b2f231dbd7b5f5e6d8e098ab43f4e6) the private mint is open; an unapproved signature is refused, and with the role it passes the check.

## Reviewer notes

### Mechanism

isApproved (SatoshiConfig.sol lines 83-92) calls ECDSALibrary.recover(abi.encodePacked(msg.sender), signature) and requires hasRole(role, recovered). The library hashes the caller's address with the Ethereum Signed Message prefix and tryRecover calls ecrecover (ECDSALibrary.sol line 182); a zero result returns InvalidSignature and _throwError reverts 'ECDSA: invalid signature' (lines 183-185, 25-26). privateMint (SatoshiFlowers.sol lines 38-52) checks PRIVATEMINT_APPROVER (keccak256('PRIVATE')); freeMint checks the FREE role and is closed for good because block.number > FREEMINT_END_BLOCK (lines 26, 111-114). The constructor grants FREE to 0xbf29...3908 and PRIVATE to 0xaA76...4B30 once (SatoshiConfig.sol lines 106-109). AccessControl here has no constructor granting the default admin role; grantRole needs onlyRole(getRoleAdmin(role)) (AccessControl.sol lines 130-132), getRoleAdmin(PRIVATE) is 0x00, the deployment block emitted only those two RoleGranted logs, and hasRole(0x00, owner) is false, so no account holds the admin role and the key cannot be replaced. The EIP-1967 slot is empty and there is no upgrade function. Under EIP-8151 an approver account with real code makes ecrecover return nothing, so privateMint reverts; the minter sends the transaction and the approver's code does not run there to vouch, so warming does not help; an EIP-7702 delegation on the key keeps working.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for the approver key: neither isValidSignature selector is in the runtime code (no-1271, no-1271-legacy).
- Ruled out: a fixed gas amount: the recover call in isApproved names no gas, and the library call forwards all remaining gas (is-approved, ecrecover).
- Ruled out: the recovery in another contract: ECDSALibrary is called by DELEGATECALL from isApproved and its verified source is in the same verification (is-approved, ecrecover).
- Ruled out: the key missing or already a contract: hasRole(PRIVATE, 0xaA76…) is true and its account has no code at the block (private-role-held, key-code).
- Ruled out: a closed path: with the signer's role slot set, privateMint passes the signature check and reaches the price check at the block (role-override), so the private mint is open.
- Ruled out: a direct call doing the same act: publicMint needs no signature but sells at 0.03 ETH instead of the private mint's 0.025 ETH (public-mint, prices).
- Ruled out: an upgrade path: not a proxy (EIP-1967 slot empty) and no upgrade selector (impl-slot, upgrade-to, upgrade-to-call).
- Ruled out: an EIP-7702 delegation on the key: it keeps working under EIP-8151; only an account that takes real code loses the signature.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
