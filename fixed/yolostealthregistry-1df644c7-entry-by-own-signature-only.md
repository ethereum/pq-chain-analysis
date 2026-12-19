---
id: yolostealthregistry-1df644c7-entry-by-own-signature-only
format: 2
title: Stealth registration refuses spending keys whose accounts have real code
status: confirmed
severity: INFORMATIONAL
justification: Works until a spending key's account moves to real code; that key can then no longer be registered.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  name: YOLOStealthRegistry
  code: verified
  code_url: https://etherscan.io/address/0x1df644c732cffd6cc9f8735315eaae3f9d222ae6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9fbf3fde1669de4dfa529fbef979552edad7d26b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell users to register a spending key before its account takes real code; a key whose account has none or
  a 7702 delegation still works.
evidence_level: source
checks:
- id: hash
  source: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 149
  - 158
  has: address signer = ethSignedHash.recover(signature);
  says: the message binds the caller, keys, chain and registry, and recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: cmp
  source: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  file: contracts/YOLOStealthRegistry.sol
  line: 161
  has: require(signer == expectedSigner, "Invalid proof-of-possession signature");
  says: the recovered signer must equal the address of the spending public key in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: addr
  source: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 195
  - 198
  has: addr = address(uint160(uint256(hash)));
  says: the expected signer is the last 20 bytes of keccak256 of the spending public key
  for:
  - evidence-1
  - what
- id: store
  source: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 182
  - 187
  has: _registrantByKeyHash[keyHash] = msg.sender;
  says: only after the check is the meta-address stored under the caller and indexed by the key hash
  for:
  - what
- id: rec
  source: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, which EIP-8151 changes; a zero result is invalid
  for:
  - action
  - evidence-2
  - justification
  - what
- id: throw
  source: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: an empty recovery reverts with ECDSAInvalidSignature
  for:
  - evidence-2
  - what
- id: sel
  selector: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  fn: registerStealthMetaAddress(bytes,bytes,bytes)
  says: the deployed code has the registration function
  for:
  - what
- id: ok
  call: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: registerStealthMetaAddress(bytes,bytes,bytes)(bytes32)
  args:
  - '0x012ffca18d5207ca42e76e196562713ce0f1b0154246a5a0034459e9751212b02da5004570356dce2fbc55ea3fc99e7977a8896952d6df07f336b535fdfca1cf'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8'
  - '0x6a739e9b3943a9969a8b91720ec91070ad6bf808b3637bf43b115e29e8853c864a7e45e435c9f14789eedb272503f9046db6293687baae6c48f47860ea039a901c'
  is: '0xb7182f57cf3c5eab272b93c47e57997b2af57e470f3a8cfacd9c0921de02f983'
  says: a registration signed by the spending key is accepted from an unrelated caller and returns the key hash
  for:
  - action
  - evidence-3
  - what
- id: wrong
  call: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: registerStealthMetaAddress(bytes,bytes,bytes)(bytes32)
  args:
  - '0x012ffca18d5207ca42e76e196562713ce0f1b0154246a5a0034459e9751212b02da5004570356dce2fbc55ea3fc99e7977a8896952d6df07f336b535fdfca1cf'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8'
  - '0xbeeb826ba2a14131cd1b4f48eae9768c48dfb04f55d3c22e9a7b56c27cd96b0c426731417b35a6a47697aba74ce1f38277769c946bd6ec3d0544e25328dd7c051b'
  reverts_with: Invalid proof-of-possession signature
  says: the same registration signed by another key is refused
  for:
  - evidence-3
- id: zero
  call: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: registerStealthMetaAddress(bytes,bytes,bytes)(bytes32)
  args:
  - '0x012ffca18d5207ca42e76e196562713ce0f1b0154246a5a0034459e9751212b02da5004570356dce2fbc55ea3fc99e7977a8896952d6df07f336b535fdfca1cf'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8'
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: '0xf645eedf'
  says: an empty recovery, as EIP-8151 gives for a key with real code, makes registration revert
  for:
  - action
  - evidence-2
  - justification
  - what
- id: stub
  call: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: registerStealthMetaAddress(bytes,bytes,bytes)(bytes32)
  args:
  - '0x012ffca18d5207ca42e76e196562713ce0f1b0154246a5a0034459e9751212b02da5004570356dce2fbc55ea3fc99e7977a8896952d6df07f336b535fdfca1cf'
  - '0x79be667ef9dcbbac55a06295ce870b07029bfcdb2dce28d959f2815b16f81798483ada7726a3c4655da4fbfc0e1108a8fd17b448a68554199c47d08ffb10d4b8'
  - '0xbeeb826ba2a14131cd1b4f48eae9768c48dfb04f55d3c22e9a7b56c27cd96b0c426731417b35a6a47697aba74ce1f38277769c946bd6ec3d0544e25328dd7c051b'
  override:
    '0x7e57997b2af57e470f3a8cfacd9c0921de02f983':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Invalid proof-of-possession signature
  says: with ERC-1271 code at the spending key's address, another key's signature is still refused
  for:
  - what
- id: fresh
  call: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  fn: isKeyHashRegistered(bytes32)(bool)
  args:
  - '0xb7182f57cf3c5eab272b93c47e57997b2af57e470f3a8cfacd9c0921de02f983'
  is: false
  says: the test spending key is not registered at the block
  for:
  - what
- id: testkeycode
  code: '0x7e57997b2af57e470f3a8cfacd9c0921de02f983'
  is: empty
  says: the test spending key's account has no code at the block
  for:
  - action
- id: own
  call: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  fn: owner()(address)
  is: '0x9fbf3fde1669de4dfa529fbef979552edad7d26b'
  says: owner at the block; its functions only set emitters and ownership (lines 104-124)
  for:
  - notes
- id: ownerfns
  source: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 104
  - 124
  has: function setAuthorizedEmitter(address emitter, bool authorized) external onlyOwner {
  says: the owner-only functions set emitters, transfer ownership or renounce it; none registers a key
  for:
  - notes
- id: mockens
  source: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 319
  - 331
  has: require(_registrantByKeyHash[keyHash] == msg.sender, "Not the registrant");
  says: 'setting a label needs an existing registration: no unsigned way to register'
  for:
  - notes
- id: implslot
  storage: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the EIP-1967 implementation slot is empty: this address runs its own code'
  for:
  - notes
- id: owncode
  code: '0x1df644c732cffd6cc9f8735315eaae3f9d222ae6'
  is: contract
  bytes: 5993
  says: this address runs 5,993 bytes of its own code
  for:
  - notes
- id: othercode
  code: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  is: contract
  bytes: 6824
  says: the other YOLOStealthRegistry deployment runs a different code version
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-1df644c7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-134, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: YOLOStealthRegistry at 0x1df644c732cffd6cc9f8735315eaae3f9d222ae6: the old note matched template
    0b1d1165 (withdrawAllWithSig) wrongly; this is a stealth meta-address registry, not a token withdrawal. registerStealthMetaAddress
    requires an ECDSA signature by the spending key, compared with keccak256(spendingPubKey)''s address (YOLOStealthRegistry.sol
    lines 149-161); under EIP-8151 a key whose account takes real code cannot be registered, while an EIP-7702 delegation
    still recovers. No direct unsigned registration exists, so the row moves from signed-shortcut-lost to entry-by-own-signature-only,
    PQ-21, INFORMATIONAL, liveness. The refuter agreed with no objection; no corrections.'
- who: "reader-134"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: YOLOStealthRegistry registerStealthMetaAddress recovers the signer with ECDSA and requires it to equal the spending key's derived address (lines 149-161), with no ERC-1271 or unsigned path; the PQ-21 notice holds."
  claims: "3f9d437bf5e513fee47a2583ba7bb1493752482fa2e0e2283af254954874373f"
related: []
---

## What happens

The registry stores a stealth meta-address for the caller only when the call carries an ECDSA signature by the spending key, matched to its address. If that key's account takes real code, the signature stops recovering and the key cannot be registered; an EIP-7702 delegation keeps working.

## Evidence

- [registerStealthMetaAddress](https://etherscan.io/address/0x1df644c732cffd6cc9f8735315eaae3f9d222ae6#code) requires the recovered signer to equal the address of the spending public key in the call.
- [ECDSA.recover](https://etherscan.io/address/0x1df644c732cffd6cc9f8735315eaae3f9d222ae6#code) reverts when the recovery returns no address, so the registration fails.
- [A test registration](https://etherscan.io/address/0x1df644c732cffd6cc9f8735315eaae3f9d222ae6#code) by the spending key is accepted from an unrelated caller; another key's signature is refused.

## Reviewer notes

### Mechanism

registerStealthMetaAddress (lines 131-190) takes a 64-byte spending public key, a 64-byte viewing public key and a signature. It hashes 'YOLO Stealth Registration' with msg.sender, both keys, the chain id and this registry (lines 149-156), applies the Ethereum signed-message prefix and recovers the signer with OpenZeppelin ECDSA.recover (lines 157-158), which calls ecrecover and reverts with ECDSAInvalidSignature on a zero result (ECDSA.sol lines 148, 173). The recovered address must equal _pubKeyToAddress(spendingPubKey) (lines 160-161), the last 20 bytes of keccak256(spendingPubKey) (lines 195-198). Only then are the meta-address and registrant stored (lines 182-187). msg.sender is free; the key that must sign is the spending key. Under EIP-8151 ecrecover returns nothing when the spending key's account has real code, so that key cannot be registered; entries already stored stay readable, and an EIP-7702 delegation still recovers. There is no ERC-1271 branch: with ERC-1271 code placed at the key's address, another key's signature is still refused. The owner only sets authorized emitters and transfers or renounces ownership (lines 104-124); setMockENSLabel (lines 319-331) needs an existing registration.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old note (a template's withdrawAllWithSig, a token holder's signature): this address runs YOLOStealthRegistry, a stealth meta-address registry with no withdrawal or token path (source lines 13, 131-190).
- Ruled out: a signed shortcut beside a direct call (the row's old root issue): no function registers a spending key without its signature; setMockENSLabel (lines 319-331) requires an existing registration, and the owner functions (lines 104-124) only set emitters and ownership.
- Ruled out: an ERC-1271 path for a spending key with code: the source has none, and the stub call stays refused with ERC-1271 code at the key's address.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 148); nothing breaks with nobody migrating.
- Ruled out: a proxy or implementation-only address: the contract has a constructor, an immutable poseidon2 and no delegatecall; its EIP-1967 implementation slot is empty at the block, and the constructor set the owner.
- Ruled out: another deployment named YOLOStealthRegistry (0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7) runs a different version (6,824 bytes against 5,993 here) and is its own row; this card's checks are on this address's code.
- Ruled out: a replay: the study lists none for this code; the card rests on the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
