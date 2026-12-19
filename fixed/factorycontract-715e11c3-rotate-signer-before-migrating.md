---
id: factorycontract-715e11c3-rotate-signer-before-migrating
format: 2
title: Factory stops creating collections if its verifier account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the verifier account takes real code; the admin can replace the key with setAdminVerifier
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x715e11c33823a65a8d37b158e82dd33e356f377d'
  name: FactoryContract
  code: verified
  code_url: https://etherscan.io/address/0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17#code
  proxy_of: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  copies: 3
  family: 50ac852ed365284532e250cc5d95c156
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifier key with setAdminVerifier before the verifier's account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: contracts/FactoryContract.sol
  lines:
  - 133
  - 136
  has: address recover = hashValue.toEthSignedMessageHash().recover( _signature ); return recover == adminVerifier;
  says: the order signature is recovered with ECDSA and must equal adminVerifier
  for:
  - evidence-1
  - justification
  - what
- id: create
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: contracts/FactoryContract.sol
  lines:
  - 67
  - 72
  has: _validateSignature( _signature, _orderId, msg.sender, _backer1155Constructor ).checkSignature();
  says: createContract calls _validateSignature and then checkSignature
  for:
  - evidence-1
  - what
- id: clone
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: contracts/FactoryContract.sol
  lines:
  - 75
  - 76
  has: address clone = _deploy1155Clone(_backer1155Constructor); deployedContract.push(clone);
  says: createContract deploys a clone and records it in deployedContract
  for:
  - what
- id: revert
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: contracts/common/Errors.sol
  line: 167
  has: revert InvalidSignature();
  says: a false signature check reverts the call with InvalidSignature
  for:
  - what
- id: ecdsa-zero
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
    }
  says: an empty ecrecover result is treated as an invalid signature
  for:
  - what
- id: ecdsa-revert
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 28
  has: 'else if (error == RecoverError.InvalidSignature) { revert("ECDSA: invalid signature"); }'
  says: ECDSA.recover reverts when the signature is invalid
  for:
  - what
- id: setter
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: contracts/FactoryContract.sol
  lines:
  - 50
  - 53
  has: function setAdminVerifier(address _adminVerifier) external onlyAdmin { _adminVerifier.requireNotAddressZero();
    adminVerifier = _adminVerifier; }
  says: setAdminVerifier replaces the stored verifier key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: contracts/common/AccessControllerUpgradeable.sol
  lines:
  - 12
  - 17
  has: modifier onlyAdmin() { if (!hasRole(DEFAULT_ADMIN_ROLE, _msgSender())) { revert Errors.UnauthorizedCallerNotAdmin();
    } _; }
  says: onlyAdmin requires the caller to hold DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-role
  call: '0x715e11c33823a65a8d37b158e82dd33e356f377d'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5'
  is: true
  says: the account 0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5 holds DEFAULT_ADMIN_ROLE
  for:
  - action
  - evidence-2
  - justification
  - what
- id: admin-live
  nonce: '0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5'
  is: 53
  says: the admin account has sent 53 transactions by the block
  for:
  - action
  - justification
- id: verifier
  storage: '0x715e11c33823a65a8d37b158e82dd33e356f377d'
  slot: 252
  is: '0x0000000000000000000000003c9c16022f210d28a72e9fdf4ee8e2a4281b148a'
  says: storage slot 252 holds 0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a
  for:
  - evidence-3
  - what
- id: deployed
  call: '0x715e11c33823a65a8d37b158e82dd33e356f377d'
  fn: allDeployedContractLength()(uint256)
  is: 0
  says: 'allDeployedContractLength returns 0: no collection has been created'
  for:
  - evidence-3
  - what
- id: spec
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: EIP-8151 still recovers a 7702 delegation but not an account with real code
  for:
  - evidence-1
  - justification
  - what
- id: initialized
  storage: '0x715e11c33823a65a8d37b158e82dd33e356f377d'
  slot: 0
  is: 1
  says: the proxy's initializer version is 1 at the block
  for:
  - notes
- id: impl-init
  storage: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  slot: 0
  is: 255
  says: the implementation's initializer version is 255 at the block
  for:
  - notes
- id: clone-impl
  call: '0x715e11c33823a65a8d37b158e82dd33e356f377d'
  fn: nft1155Implementation()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: nft1155Implementation returns 0x0000000000000000000000000000000000000000
  for:
  - evidence-3
- id: set-impl
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: contracts/FactoryContract.sol
  lines:
  - 55
  - 58
  has: function setNft1155Implementation(address _nft1155Implementation) external onlyAdmin { _nft1155Implementation.requireNotAddressZero();
    nft1155Implementation = _nft1155Implementation; }
  says: setNft1155Implementation sets the clone implementation and requires onlyAdmin
  for:
  - notes
- id: initialize
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: contracts/FactoryContract.sol
  lines:
  - 42
  - 48
  has: function initialize(address _adminVerifier) public initializer { _adminVerifier.requireNotAddressZero();
    __AccessControl_init(); __UUPSUpgradeable_init(); adminVerifier = _adminVerifier; _grantRole(DEFAULT_ADMIN_ROLE,
    _msgSender()); }
  says: initialize sets adminVerifier and grants DEFAULT_ADMIN_ROLE to the caller
  for:
  - notes
- id: upgrade
  source: '0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17'
  file: contracts/FactoryContract.sol
  line: 139
  has: _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}
  says: the upgrade hook requires onlyAdmin
  for:
  - notes
- id: verifier-code
  code: '0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a'
  is: empty
  says: the verifier account has no code at the block
  for:
  - notes
- id: admin-code
  code: '0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5'
  is: empty
  says: the admin account has no code at the block
  for:
  - notes
- id: signed-path
  call: '0x715e11c33823a65a8d37b158e82dd33e356f377d'
  fn: createContract((string,string,address,address,bool),bytes,string,string)(address)
  args:
  - - https://example.invalid/
    - Test
    - '0x00000000000000000000000000000000000000aa'
    - '0x00000000000000000000000000000000000000bb'
    - true
  - '0xdf9978fa56116f057f99254b1fc913a2791f9b211d5254c4c64f9f2e15c56ce11521cc6ae9baa42d1e2ad029c71ee2fe8a311e2cf694be579bc0c2a5b26cda781c'
  - order-1
  - id-1
  from: '0x7e5f4552091a69125d5dfcb7b8c2659029395bdf'
  override:
    '0x715e11c33823a65a8d37b158e82dd33e356f377d':
      stateDiff:
        '0x00000000000000000000000000000000000000000000000000000000000000fc': '0x0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf'
  is: '0xc419d2c63c4792883d1a5ffc168c02ac4d57b7f7'
  says: with slot 252 replaced by a test key, a signed order creates a clone
  for:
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
- who: r-715e11c3, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-145, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept INFORMATIONAL PQ-17: the proxy 0x715e11c33823a65a8d37b158e82dd33e356f377d delegatecalls to FactoryContract
    0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17; createContract validates orders with ECDSA recovery against adminVerifier
    in slot 252 (0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a, an account with no code at the block) and checkSignature
    reverts InvalidSignature when it does not match; setAdminVerifier is onlyAdmin and DEFAULT_ADMIN_ROLE is held
    at the block by 0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5 (a live EOA, nonce 53). No collection has been created
    through the factory and the clone implementation address reads 0x0 at the block; the admin can set it. Refuter
    agreed.'
- who: "reader-145"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: _validateSignature compares ECDSA recover with stored adminVerifier (FactoryContract.sol:133-136); setAdminVerifier is onlyAdmin, role held at block; replay creates a clone."
  claims: "9354230bc2557c1c951f86eb9c82e260a5c66ac957425de7e018ca2a3df2a9ff"
- who: "reader-145, Qwen"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: PQ-17 fits: _validateSignature compares ECDSA recover with stored adminVerifier (FactoryContract.sol:133-136); setAdminVerifier is onlyAdmin, role held at block; replay creates a clone."
  claims: "9354230bc2557c1c951f86eb9c82e260a5c66ac957425de7e018ca2a3df2a9ff"
related: []
---

## What happens

The factory is built to deploy ERC-1155 collection clones for orders signed by its stored verifier key with ECDSA. If that account takes real code, createContract rejects every order until the admin replaces the key with setAdminVerifier. No collection has been created through this factory.

## Evidence

- The [verified source](https://etherscan.io/address/0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17#code) recovers the order signature with ECDSA, requires it to equal adminVerifier, and an EIP-7702 delegation still recovers.
- The [verified source](https://etherscan.io/address/0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17#code) shows setAdminVerifier replaces the stored verifier and is restricted to the admin role, held by 0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5 at the block.
- The stored verifier is 0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a, no collection has been created, and the clone implementation address is 0x0; see the [proxy page](https://etherscan.io/address/0x715e11c33823a65a8d37b158e82dd33e356f377d).

## Reviewer notes

### Mechanism

The proxy 0x715e11c33823a65a8d37b158e82dd33e356f377d delegatecalls to FactoryContract 0xe5ba854b91b6c607eb43d8d9c129566cdb4ffc17. createContract hashes the order (this address, chain id, order id, caller, and the collection fields), calls _validateSignature, which recovers the signature with OpenZeppelin ECDSA (toEthSignedMessageHash().recover) and returns recover == adminVerifier, and checkSignature reverts InvalidSignature when it is false. adminVerifier is a storage address (slot 252) set in initialize and replaced by setAdminVerifier, which is onlyAdmin (hasRole(DEFAULT_ADMIN_ROLE, _msgSender())). At block 26,438,999 the proxy's initializer version is 1 (initializers locked), slot 252 holds 0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a, 0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5 holds DEFAULT_ADMIN_ROLE, and allDeployedContractLength() returns 0. Under EIP-8151, ecrecover returns empty output for an account with real code, so ECDSA.tryRecover sees address(0) and recover reverts.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No ERC-1271 path: _validateSignature only calls ECDSA.recover and compares the result with adminVerifier.
- Ruled out: No other function creates collections: _deploy1155Clone is private and called only from createContract; setNft1155Implementation and _authorizeUpgrade are onlyAdmin and do not accept orders.
- Ruled out: Initializers locked: the proxy's initializer version is 1 and the implementation's own initializer version is 255, so initialize cannot run again on either.
- Ruled out: The verifier account 0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a has no code at the block; the admin account 0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5 has no code and nonce 53 at the block.
- Ruled out: The stored clone implementation address is 0x0000000000000000000000000000000000000000 at the block and no collection has been created; the admin can set it with setNft1155Implementation, and a signed order with the verifier slot replaced by a test key creates a clone, so the signed path is live at the block.
- Ruled out: The row lists 3 addresses running this code; the header facts and checks here are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
