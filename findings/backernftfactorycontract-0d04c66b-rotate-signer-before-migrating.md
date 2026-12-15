---
id: backernftfactorycontract-0d04c66b-rotate-signer-before-migrating
format: 2
title: NFT factory stops creating collections if its verifier key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the verifier key moves to real code, and an admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0d04c66bc5e27063ec735108b34080d86708fb12'
  name: BackerNFTFactoryContract
  code: verified
  code_url: https://etherscan.io/address/0xacf0b0b698e0e54e68fd486e25e49df68b5e1520#code
  proxy_of: '0xacf0b0b698e0e54e68fd486e25e49df68b5e1520'
  copies: 3
  family: 25cf3871c58e19991841bce2e7b6a6f7
  upgradeable: 'yes'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the verifier with setAdminVerifier before moving the verifier key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xacf0b0b698e0e54e68fd486e25e49df68b5e1520'
  file: contracts/BackerNFTFactoryContract.sol
  lines:
  - 134
  - 137
  has: return recover == adminVerifier;
  says: the signature is recovered with ECDSA and compared with the stored verifier
  for:
  - evidence-1
  - justification
  - what
- id: create
  source: '0xacf0b0b698e0e54e68fd486e25e49df68b5e1520'
  file: contracts/BackerNFTFactoryContract.sol
  lines:
  - 67
  - 72
  has: ).checkSignature();
  says: createContract reverts unless the signature matches the verifier
  for:
  - evidence-1
  - what
- id: rotate
  source: '0xacf0b0b698e0e54e68fd486e25e49df68b5e1520'
  file: contracts/BackerNFTFactoryContract.sol
  lines:
  - 50
  - 53
  has: function setAdminVerifier(address _adminVerifier) external onlyAdmin {
  says: an admin can replace the verifier
  for:
  - action
  - evidence-2
  - justification
- id: onlyadmin
  source: '0xacf0b0b698e0e54e68fd486e25e49df68b5e1520'
  file: contracts/common/AccessControllerUpgradeable.sol
  lines:
  - 9
  - 14
  has: if (!hasRole(DEFAULT_ADMIN_ROLE, _msgSender())) {
  says: onlyAdmin requires the default admin role
  for:
  - action
  - evidence-2
- id: upgrade
  source: '0xacf0b0b698e0e54e68fd486e25e49df68b5e1520'
  file: contracts/BackerNFTFactoryContract.sol
  line: 140
  has: function _authorizeUpgrade(address newImplementation) internal override onlyAdmin {}
  says: an admin can upgrade the proxy
  for:
  - notes
- id: verifier
  storage: '0x0d04c66bc5e27063ec735108b34080d86708fb12'
  slot: '0xfc'
  is: '0x0000000000000000000000003c9c16022f210d28a72e9fdf4ee8e2a4281b148a'
  says: the stored verifier (slot 252) is set
  for:
  - what
- id: vcode
  code: '0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a'
  is: empty
  says: the verifier account has no code at the block
  for:
  - notes
- id: adminrole
  call: '0x0d04c66bc5e27063ec735108b34080d86708fb12'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - '0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5'
  is: true
  says: the deployer holds the default admin role at the block
  for:
  - action
  - evidence-2
  - justification
- id: granted
  logs: '0x0d04c66bc5e27063ec735108b34080d86708fb12'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 24977034
  to: 24977034
  count: 1
  has: ef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5
  says: the admin role was granted to 0xef8f… at deployment
  for:
  - evidence-2
- id: adminlive
  nonce: '0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5'
  is: 53
  says: the admin account has sent transactions
  for:
  - notes
- id: count
  call: '0x0d04c66bc5e27063ec735108b34080d86708fb12'
  fn: allDeployedContractLength()(uint256)
  is: 0
  says: no collection has been created
  for:
  - what
- id: impl
  call: '0x0d04c66bc5e27063ec735108b34080d86708fb12'
  fn: nftImplementation()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the NFT template is unset
  for:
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
- who: r-0d04c66b, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-125, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A proxy running BackerNFTFactoryContract: createContract creates a campaign''s collection only
    on an ECDSA signature from the stored verifier (no ERC-1271 path); the admin (the deployer, 53 transactions)
    replaces it with setAdminVerifier. Dormant at the block: no collection exists and the NFT template is unset,
    which the admin can set; the card says so. Re-rated LOW to INFORMATIONAL, PQ-17. admin header left as the tool
    read it (hasRole returns only a bool). Refuter agreed; no corrections.'
- who: "reader-125"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: createContract requires recover == adminVerifier (BackerNFTFactoryContract.sol:134-137), setAdminVerifier is onlyAdmin (50-53), and the deployer holds DEFAULT_ADMIN_ROLE at the block"
  claims: "d9795ca418f0239b0a263f01f6065c7a684d220c68c5e7dc983bd27175b9e6b1"
related: []
---

## What happens

The factory creates a campaign's NFT collection when a stored verifier key has signed the request with ECDSA. If that key's account takes real code, creation stops; an EIP-7702 delegation keeps working. No collection exists yet and the NFT template is unset.

## Evidence

- [createContract](https://etherscan.io/address/0xacf0b0b698e0e54e68fd486e25e49df68b5e1520#code) recovers the signature with ECDSA and reverts unless it matches the stored verifier.
- [setAdminVerifier](https://etherscan.io/address/0xacf0b0b698e0e54e68fd486e25e49df68b5e1520#code) lets an admin replace the verifier; the deploying account holds the admin role.

## Reviewer notes

### Mechanism

createContract (BackerNFTFactoryContract.sol lines 60-85) rejects a used order id, then calls _validateSignature (lines 113-138): it hashes the contract address, chain id and the order fields, wraps it as an eth-signed message, recovers the signer with OpenZeppelin ECDSA and returns recover == adminVerifier; checkSignature (Errors.sol lines 163-169) reverts with InvalidSignature on false. On success it clones nftImplementation and initializes it for msg.sender. adminVerifier is storage slot 252 (Initializable 1 + Context 50 + ERC165 50 + AccessControl 50 + ERC1967Upgrade 50 + UUPS 50 = 251 for deployedContract), read through the proxy as the EOA 0x3c9c16022f210d28a72e9fdf4ee8e2a4281b148a, which has no code and has never sent a transaction (presumed live). setAdminVerifier (lines 50-53) and setNftImplementation (lines 55-58) are onlyAdmin (DEFAULT_ADMIN_ROLE); _authorizeUpgrade (line 140) is onlyAdmin too. The deployer 0xef8f3c90fd65bfa8c6923bf111e29ab6c2c083c5 got DEFAULT_ADMIN_ROLE in the deployment transaction at block 24,977,034 and still holds it at the block; it has sent 53 transactions. At the block allDeployedContractLength() is 0 and nftImplementation() is zero: the signed path has never created a collection, and the admin must set a template before it is useful.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: _validateSignature has none (lines 134-137 compare the ECDSA result only).
- Ruled out: a second creation path without the signature: createContract is the only function that pushes to deployedContract (line 76).
- Ruled out: the key already being a contract or unset: slot 252 holds an EOA with no code.
- Ruled out: the deployed BackerNFT clones: they check no signatures (BackerNFT.sol uses roles by msg.sender only).
- Ruled out: a fixed gas amount: OpenZeppelin ECDSA calls ecrecover with all gas; nothing breaks under the change alone.
- Ruled out: the path being closed for good: the admin is a live EOA that can set the template and the verifier.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
