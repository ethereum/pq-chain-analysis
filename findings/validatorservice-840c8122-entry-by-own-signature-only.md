---
id: validatorservice-840c8122-entry-by-own-signature-only
format: 2
title: SKALE node addresses cannot be linked once their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: 'A migration notice: a node address joins only by its own ECDSA signature, so link it before it takes
  real code.'
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x840c8122433a5aa7ad60c1bcdc36ab9dccf761a5'
  name: ValidatorService
  project: skale
  code: verified
  code_url: https://etherscan.io/address/0x7eaf3c936c0109364e63a325652eb3568fa6c29d#code
  proxy_of: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  copies: 1
  upgradeable: 'yes'
  admin: '0xf3f8b7594bf20a0e9502b3191cd4c2b90a1ab4f7'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell node operators to link their node addresses before those accounts take real code; linking after that
  reverts.
evidence_level: source
checks:
- id: link
  source: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  file: contracts/delegation/ValidatorService.sol
  lines:
  - 295
  - 301
  has: recover(sig) != nodeAddress
  says: linkNodeAddress accepts the node address only if ECDSA recovers it from the validator's id
  for:
  - action
  - evidence-1
  - justification
  - what
- id: caller
  source: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  file: contracts/delegation/ValidatorService.sol
  lines:
  - 293
  - 294
  has: uint256 validatorId = getValidatorId(msg.sender);
  says: the caller must be a registered validator
  for:
  - what
- id: addcall
  source: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  file: contracts/delegation/ValidatorService.sol
  line: 309
  has: _addNodeAddress(validatorId, nodeAddress);
  says: after the signature check the node address is added
  for:
  - what
- id: addnode
  source: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  file: contracts/delegation/ValidatorService.sol
  lines:
  - 654
  - 663
  has: _nodeAddresses[validatorId].push(nodeAddress);
  says: the node list grows here, from the stored address
  for:
  - what
- id: ecdsa
  source: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: recovery is the ecrecover precompile
  for:
  - action
  - evidence-1
  - justification
  - what
- id: empty
  source: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 139
  - 141
  has: return (address(0), RecoverError.InvalidSignature);
  says: an empty recovery becomes InvalidSignature
  for:
  - action
  - evidence-1
  - what
- id: revert
  source: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  lines:
  - 26
  - 27
  has: 'revert("ECDSA: invalid signature");'
  says: recover reverts on that error
  for:
  - action
  - evidence-1
  - what
- id: register
  source: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  file: contracts/delegation/ValidatorService.sol
  lines:
  - 133
  - 138
  has: function registerValidator(
  says: a validator registers by a direct call with no signature
  for:
  - justification
  - what
- id: setnode
  source: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  file: contracts/delegation/ValidatorService.sol
  line: 642
  has: _nodeAddressToValidatorId[validatorAddress] = validatorId;
  says: the validator's own address is recorded as a node address without a signature
  for:
  - what
- id: selfnode
  call: '0x840c8122433a5aa7ad60c1bcdc36ab9dccf761a5'
  fn: getValidatorIdByNodeAddress(address)(uint256)
  args:
  - '0xd57ec37128ca6b52f226574e396f43a01d831b65'
  is: '1'
  says: validator 1's own address answers as a node address of validator 1
  for:
  - what
- id: validators
  call: '0x840c8122433a5aa7ad60c1bcdc36ab9dccf761a5'
  fn: numberOfValidators()(uint256)
  is: '69'
  says: 69 validators are registered at the block
  for:
  - evidence-2
- id: nodes
  call: '0x840c8122433a5aa7ad60c1bcdc36ab9dccf761a5'
  fn: getNodeAddresses(uint256)(address[])
  args:
  - 1
  is:
  - '0x6c04a57cacc8b91531082d3f7ccd5acb0397fd11'
  - '0x9cf924b074a9287fa84b13d656771ff3b45160ca'
  - '0xa271c1849f2db1b1bb1f087a8322c24c4280271f'
  - '0x208707ab38c09b9a134ef740242b48ba61eb6534'
  - '0xa9b44bcb12ed15fe87b977a54ba3a2f660fb79e5'
  - '0x2f6b3d1c6f2643e775265da7c78b316ce716ae74'
  - '0x3a1cd9d198f621f1eedc227453dc182bd1dd4644'
  - '0xf3736990d07663dd8d3389777ac7468235670709'
  - '0x140cd9211b7974a5e8fb161630874ce725eaff5a'
  - '0xa0449bdc22d52c72e5357a1f6505768f3ef4b5e3'
  - '0x6d4e8ef24b02f5512a1f908c9c6c1b9cc157e8df'
  - '0xc5b2140346e214bdca66075abff75cf6184ac005'
  - '0x9be5dc31637c67454cf80453b33dbe67bac29dff'
  - '0x3658a84e8bcdd49dea534972eb7ac603b2775bd9'
  - '0x2a6ffb6d485cc0e766e1724337532da2f85a0922'
  - '0x41b4660df10b6371aa0210d3681bcd40926822d6'
  - '0xe58c16ce170682235caf4b0d57fc3adbeaa9324e'
  says: validator 1 has 17 node addresses in its list
  for:
  - evidence-2
- id: manager
  call: '0xc04a10fd5e6513242558f47331568abd6185a310'
  fn: getContract(string)(address)
  args:
  - ValidatorService
  is: '0x840c8122433a5aa7ad60c1bcdc36ab9dccf761a5'
  says: SKALE's ContractManager returns this proxy as its ValidatorService
  for:
  - evidence-2
- id: impl
  storage: '0x840c8122433a5aa7ad60c1bcdc36ab9dccf761a5'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  says: the proxy's EIP-1967 implementation slot names the verified ValidatorService code
  for:
  - notes
- id: team
  source: '0x7eaf3c936c0109364e63a325652eb3568fa6c29d'
  file: contracts/delegation/ValidatorService.sol
  line: 5
  has: Copyright (C) 2019-Present SKALE Labs
  says: the verified source names SKALE Labs as the team
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-840c8122, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ValidatorService, a proxy at 0x840c8122 of 0x7eaf3c93 with verified source: linkNodeAddress links
    a node address only when ECDSA.recover over keccak256(abi.encodePacked(validatorId)) returns it, and no ERC-1271
    selector is in the running code, so a node address whose account takes real code cannot be linked; a validator''s
    own registerValidator call succeeds without a signature and records its address as a node address, the exception
    the card states, and its own address joins via _setValidatorAddress (line 642). The proxy is the live ValidatorService:
    SKALE''s ContractManager returns it, 69 validators exist, validator 1 has 17 node addresses, and the last registration
    was 2025-08-15. In use rests on state and the ContractManager, not on calls, so activity stays unestablished,
    and a node address must itself sign ECDSA, so a 7702 delegation is the only way it takes code. project skale
    is from the source header (Copyright (C) 2019-Present SKALE Labs). The refuter agreed; its suggestion to add
    registerValidator and getValidatorId checks is noted for a later strengthening, not an objection. INFORMATIONAL,
    liveness.'
- who: "reader-62"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: linkNodeAddress links a node address only when ECDSA recovers it from the validator's id, no ERC-1271 selector exists, and the proxy is the live ValidatorService with 69 validators."
  claims: "5927f9776b3d2ec6dd63a52af6942da233d3710f13094949f52ef7d6b63ff734"
related: []
---

## What happens

Validators link node addresses to themselves, and a link needs that node address's own ECDSA signature. If the node's account takes real code, the link reverts; an EIP-7702 delegation still works. A validator itself registers by a direct call, and its own address counts as a node address.

## Evidence

- [linkNodeAddress](https://etherscan.io/address/0x7eaf3c936c0109364e63a325652eb3568fa6c29d#code) links a node address only when ECDSA recovers it from the validator's id; an empty recovery reverts.
- [This proxy](https://etherscan.io/address/0x840c8122433a5aa7ad60c1bcdc36ab9dccf761a5#code) is the ValidatorService the SKALE ContractManager returns; it has 69 validators, and validator 1 has 17 node addresses.

## Reviewer notes

### Mechanism

The address 0x840c8122433a5aa7ad60c1bcdc36ab9dccf761a5 is an EIP-1967 proxy whose implementation slot names 0x7eaf3c936c0109364e63a325652eb3568fa6c29d; the verified ValidatorService code runs behind it. linkNodeAddress (ValidatorService.sol 289-311) takes the validator id from the caller's own registration (294), recovers keccak256(abi.encodePacked(validatorId)) with the eth-signed prefix through OpenZeppelin ECDSAUpgradeable (296-298) and requires the recovered address to equal the nodeAddress argument (298-300); it then rejects an address that is a validator (302-307) and calls _addNodeAddress (309), which stores _nodeAddressToValidatorId and pushes into _nodeAddresses (654-663), the only place that list grows. There is no ERC-1271 branch. ECDSAUpgradeable.tryRecover (139-141) turns an empty ecrecover result into InvalidSignature, and recover reverts with "ECDSA: invalid signature" (26-27). registerValidator (133-164) and confirmNewAddress (257-278) need no signature, and _setValidatorAddress records the validator's own address in _nodeAddressToValidatorId (642), so a validator is a node address of itself without signing (getValidatorIdByNodeAddress of validator 1's address returns 1), while another address joins only through linkNodeAddress. At the block the ContractManager 0xC04A10Fd5e6513242558f47331568aBD6185a310 returns this proxy for "ValidatorService", numberOfValidators is 69 and validator 1 has 17 node addresses.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a node address with code: linkNodeAddress recovers with ECDSA and compares with nodeAddress; nothing asks the address itself (lines 289-311).
- Ruled out: a direct call that links another address: registerValidator and confirmNewAddress (133-164, 257-278) record the caller's own address as a node address (_setValidatorAddress, 642), so a validator can be its own node, but _addNodeAddress has one caller, linkNodeAddress (309), and the node list grows only there (662).
- Ruled out: a rated issue: the recovery is a plain ecrecover with all gas (ECDSAUpgradeable 139) and the signature is checked in the call that uses it, so nothing fails with nobody migrating and no other party holds a signature to re-check.
- Ruled out: a closed path: linkNodeAddress has no flag, window, cap or pause, and 69 validators are registered at the block.
- Ruled out: the address not in use: it is the proxy the ContractManager returns for ValidatorService and its implementation slot names 0x7eaf3c93; the implementation alone is a separate row.
- Ruled out: an EIP-7702 delegation: EIP-8151 still returns an address that holds one, so only real code breaks the link.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
