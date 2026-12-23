---
id: albacodestore-29457895-rotate-signer-before-migrating
format: 2
title: AlbaCodeStore upload signers must rotate their keys before moving to real code
status: confirmed
severity: INFORMATIONAL
justification: Dormant and uninitialized; nothing breaks unless a signer's account takes real code, and its key
  can be replaced first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  name: AlbaCodeStore
  code: verified
  code_url: https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code
  copies: 2
  family: 978753931e7b12c2a0724174d324229e
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Initialize it with a manager you control and replace any upload signer's key with changeSigners before that
  signer takes real code.
evidence_level: source
checks:
- id: impl-code
  code: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  is: contract
  bytes: 17506
  says: this address holds the 17,506-byte AlbaCodeStore implementation code
  for:
  - notes
- id: impl-not-proxy
  storage: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot at this address is zero, so it is not a proxy
  for:
  - notes
- id: impl-slot2
  storage: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  slot: '0x2'
  is: 0
  says: the initializer flag in slot 2 is zero, so initialize has not run here
  for:
  - evidence-2
  - justification
  - what
- id: impl-no-admin
  call: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 0
  says: no account holds the default admin role at this address
  for:
  - notes
- id: impl-no-manager
  call: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  is: 0
  says: no account holds the manager role at this address
  for:
  - notes
- id: impl-signers-empty
  storage: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  slot: '0x3'
  is: 0
  says: the upload signer set array in slot 3 is empty at this address
  for:
  - justification
  - what
- id: impl-contentstore
  call: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  fn: contentStore()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: contentStore is zero, so initialize has not run here
  for:
  - what
- id: impl-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  is: 0
  says: this address holds 0 ETH at the block
  for:
  - notes
- id: impl-init-open
  call: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  data: '0xc0c53b8b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: initialize(address,address,address) succeeds from an arbitrary address at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: proxy-impl
  storage: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  says: the EIP-1967 proxy 0xa596abad907afd1424c83bfb4475e9aa4bce3d24 has this address as its implementation
  for:
  - evidence-3
  - what
- id: proxy-slot2
  storage: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  slot: '0x2'
  is: 1
  says: the proxy's initializer flag is 1, so its state is initialized
  for:
  - evidence-3
- id: proxy-contentstore
  call: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  fn: contentStore()(address)
  is: '0xc6806fd75745bb5f5b32ada19963898155f9db91'
  says: the proxy's contentStore is set
  for:
  - evidence-3
- id: proxy-manager
  call: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x241ecf16d79d0f8dbfb92cbc07fe17840425976cf0667f022fe9877caa831b08'
  - 0
  is: '0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff'
  says: an account holds the manager role in the proxy's state
  for:
  - evidence-3
- id: proxy-init-reverts
  call: '0xa596abad907afd1424c83bfb4475e9aa4bce3d24'
  data: '0xc0c53b8b00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000dead'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: 'Initializable: contract is already initialized'
  says: the same initialize call on the proxy reverts as already initialized
  for:
  - notes
- id: init-grants-roles
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  lines:
  - 66
  - 67
  has: _setupRole(DEFAULT_ADMIN_ROLE, manager); _setupRole(MANAGER_ROLE, manager);
  says: initialize grants the default admin and manager roles to its manager argument
  for:
  - action
  - evidence-2
  - what
- id: change-signers-guard
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  lines:
  - 189
  - 192
  has: external onlyRole(MANAGER_ROLE)
  says: changeSigners is callable only with the manager role
  for:
  - action
  - evidence-1
  - justification
  - what
- id: change-signers-add
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  lines:
  - 193
  - 198
  has: uploadSigners.add(addSigners[idx]);
  says: changeSigners adds addresses to the upload signers set
  for:
  - action
  - evidence-1
  - justification
  - what
- id: upload-path
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  lines:
  - 117
  - 146
  has: validateUploadSignature(uuid, signature);
  says: the public upload functions check the uploader's signature
  for:
  - evidence-1
  - what
- id: validate-sig
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  lines:
  - 148
  - 151
  has: uploadSigners.requireValidSignature(message, signature);
  says: validateUploadSignature checks the uploader's signature against uploadSigners
  for:
  - evidence-1
  - what
- id: upload-writes
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: src/storage/AlbaCodeStore.sol
  lines:
  - 117
  - 146
  has: collectionFileStore.createFile(uuid.toHexString(), checksums);
  says: the upload functions create collection files and record buffer sizes
  for:
  - notes
- id: ecdsa-recover
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: lib/ethier/contracts/crypto/SignatureChecker.sol
  line: 78
  has: return signers.contains(ECDSA.recover(message, signature));
  says: the recovered ECDSA signer must be in the upload signers set
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-revert
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 152
  - 155
  has: if (signer == address(0))
  says: ecrecover returning the zero address is treated as an invalid signature
  for:
  - justification
  - what
- id: ecdsa-throw
  source: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 27
  has: 'revert("ECDSA: invalid signature");'
  says: an invalid signature reverts the call
  for:
  - what
- id: no-1271
  bytecode: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: no-1271-legacy
  bytecode: '0x2945789507265d2b08319b3e4aa87a1c71d96645'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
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
- who: r-29457895-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AlbaCodeStore is a dormant PQ-17 notice: its upload signers are empty at the block, but anyone
    can call initialize and become manager, and changeSigners then sets the signer keys a signature must recover
    to. The study filed the row LOW; a migration notice is INFORMATIONAL. The refuter agreed on every part, confirming
    the implementation is uninitialized while the EIP-1967 proxy 0xa596abad907afd1424c83bfb4475e9aa4bce3d24 is initialized
    and is the address in use with its own row. The card states the dormancy and names the proxy. No correction
    to the draft.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: uploads check ECDSA against the upload signer set, the initializer is open so the path is dormant, and changeSigners replaces the signers."
  claims: "92475d3b29f2903d8b8d49271f0bad860c050fb3c7c6f93312ab839362cf4b6a"
related: []
---

## What happens

The signed upload path is dormant: this uninitialized implementation has no upload signers. Anyone can initialize it, become manager and set upload signers. Uploads need a signer's ECDSA signature; a signer whose account takes real code is refused until replaced; EIP-7702 delegations still work.

## Evidence

- The [verified source](https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code) checks uploads with ECDSA against the upload signers set, and changeSigners replaces the set.
- The initializer slot is 0 and [initialize](https://etherscan.io/address/0x2945789507265d2b08319b3e4aa87a1c71d96645#code) succeeds from any address, granting manager and admin roles.
- The EIP-1967 proxy [0xa596abad907afd1424c83bfb4475e9aa4bce3d24](https://etherscan.io/address/0xa596abad907afd1424c83bfb4475e9aa4bce3d24#code) runs this code and holds the initialized state; it is the address in use.

## Reviewer notes

### Mechanism

AlbaCodeStore inherits AccessControlEnumerable and Initializable. Storage layout: _roles slot 0, _roleMembers slot 1, Initializable flags slot 2, uploadSigners (EnumerableSet.AddressSet) slots 3-4, contentStore slot 5. initialize(address,address,address) (src/storage/AlbaCodeStore.sol lines 61-76, external initializer) grants DEFAULT_ADMIN_ROLE and MANAGER_ROLE to its manager argument and sets contentStore, dependencyStore, collectionFileStore and collectionStore. changeSigners (lines 189-199, external onlyRole(MANAGER_ROLE)) removes delSigners and adds addSigners to uploadSigners. addCollectionScript (lines 117-135) and addCollectionByChunks (lines 137-146) are public and call validateUploadSignature (lines 148-151), which hashes (uuid, msg.sender, block.chainid) and calls uploadSigners.requireValidSignature; SignatureChecker.validSignature (lib/ethier/contracts/crypto/SignatureChecker.sol line 78) returns signers.contains(ECDSA.recover(message, signature)), and OpenZeppelin ECDSA.recover reverts when ecrecover returns address(0) (lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol lines 152-155 and 27). At block 26,438,999 slot 2 is 0, getRoleMemberCount is 0 for both roles, contentStore is zero and uploadSigners is empty; initialize succeeds from any address, so the signed path is dormant, not closed. The EIP-1967 proxy 0xa596abad907afd1424c83bfb4475e9aa4bce3d24 runs this code with its own initialized state and is the address in use with its own row.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for signers with code: validateUploadSignature calls uploadSigners.requireValidSignature, which compares ECDSA.recover with the stored set; neither isValidSignature selector is in the code.
- Ruled out: a closed path: the implementation is uninitialized (slot 2 is 0, no account holds either role, contentStore and the upload signer set are zero), but initialize(address,address,address) succeeds from an arbitrary address at the block and grants the admin and manager roles to its manager argument, who can call changeSigners to add upload signers; the signed path is dormant, not closed.
- Ruled out: this address alone as the live deployment: the EIP-1967 proxy 0xa596abad907afd1424c83bfb4475e9aa4bce3d24 has this address in its implementation slot, holds the initialized state (slot 2 is 1, contentStore 0xc6806fd75745bb5f5b32ada19963898155f9db91, manager role 0x86efa9310e6f91bf2e97d7bdf29b0378eb173dff) and is the address in use with its own row; this address's own state is uninitialized and open to anyone.
- Ruled out: the signed path guarding funds here: the address holds 0 ETH at the block and the header value is $0; the upload functions transfer no value.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
