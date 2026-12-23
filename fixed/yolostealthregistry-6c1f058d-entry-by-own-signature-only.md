---
id: yolostealthregistry-6c1f058d-entry-by-own-signature-only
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
  address: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  name: YOLOStealthRegistry
  code: verified
  code_url: https://etherscan.io/address/0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7#code
  copies: 1
  upgradeable: 'no'
  admin: '0x9fbf3fde1669de4dfa529fbef979552edad7d26b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Register a spending key before its account takes real code, or use a key whose account has none; a delegation
  still works.
evidence_level: source
checks:
- id: msg
  source: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 160
  - 172
  has: address signer = ethSignedHash.recover(signature);
  says: the registration message, bound to msg.sender, the chain and this registry, is recovered with ECDSA
  for:
  - what
- id: cmp
  source: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 174
  - 175
  has: require(signer == expectedSigner, "Invalid proof-of-possession signature");
  says: the recovered signer must equal the address of the spending public key passed in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: store
  source: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  file: contracts/YOLOStealthRegistry.sol
  lines:
  - 196
  - 204
  has: _registrantByKeyHash[keyHash] = msg.sender;
  says: only after the check is the entry stored under the caller and indexed by the key hash
  for:
  - what
- id: rec
  source: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 149
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile, and a zero result is an invalid signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: throw
  source: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature reverts
  for:
  - notes
- id: sel
  selector: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  fn: registerStealthMetaAddress(bytes,bytes,address,uint256,uint256,bytes)
  says: the deployed code has the registration function
  for:
  - evidence-1
- id: ok
  call: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: registerStealthMetaAddress(bytes,bytes,address,uint256,uint256,bytes)(bytes32)
  args:
  - '0x24d7d48678037bb98a0c03fa85fefa4daf3c2cc889ffcd59fcd26b03af0f585336ec6aa7aa2e25cd85663289573cbbbf2fe3464371707f1300df571c9869ce69'
  - '0xc7c7ef4e5e5a52eec6453338dfacac1efe343ed977effccd95adf69b7b36b3c55055a750ea9307ea38c8035f3c34d50c1ac7d37f9fd52fafc3a84434d49cddf7'
  - '0x000000000000000000000000000000000000b0b0'
  - '1'
  - '2'
  - '0x471e1c05251a33b2b3cdf67f7ad199e776f6b05e719e30410cbebbe74eab2a161b964ddbd98d2e70a2bd63b90cc52adaff5a95e15ffa1218deef9e36a02879e21b'
  is: '0xbf2e323442839647319b8279c834fa0558e6b6828dbb8e754f34d58b54cd28e3'
  says: a registration signed by the spending key itself is accepted from an unrelated caller and returns the key
    hash
  for:
  - action
  - what
- id: wrong
  call: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: registerStealthMetaAddress(bytes,bytes,address,uint256,uint256,bytes)(bytes32)
  args:
  - '0x24d7d48678037bb98a0c03fa85fefa4daf3c2cc889ffcd59fcd26b03af0f585336ec6aa7aa2e25cd85663289573cbbbf2fe3464371707f1300df571c9869ce69'
  - '0xc7c7ef4e5e5a52eec6453338dfacac1efe343ed977effccd95adf69b7b36b3c55055a750ea9307ea38c8035f3c34d50c1ac7d37f9fd52fafc3a84434d49cddf7'
  - '0x000000000000000000000000000000000000b0b0'
  - '1'
  - '2'
  - '0x75bf1660c4d612dc20ed3bf24c052203570df8fd496f56c1452399997cd5c6c5376a441addd258b76557364c576b3f6a4a8b7192ce6562a1505eed24b5fd466b1b'
  reverts_with: Invalid proof-of-possession signature
  says: the same registration signed by another key is refused
  for:
  - evidence-1
  - what
- id: zero
  call: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: registerStealthMetaAddress(bytes,bytes,address,uint256,uint256,bytes)(bytes32)
  args:
  - '0x24d7d48678037bb98a0c03fa85fefa4daf3c2cc889ffcd59fcd26b03af0f585336ec6aa7aa2e25cd85663289573cbbbf2fe3464371707f1300df571c9869ce69'
  - '0xc7c7ef4e5e5a52eec6453338dfacac1efe343ed977effccd95adf69b7b36b3c55055a750ea9307ea38c8035f3c34d50c1ac7d37f9fd52fafc3a84434d49cddf7'
  - '0x000000000000000000000000000000000000b0b0'
  - '1'
  - '2'
  - '0x000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
  reverts_with: '0xf645eedf'
  says: an empty recovery, as EIP-8151 gives for a key with real code, makes registration revert with ECDSAInvalidSignature
  for:
  - evidence-2
  - justification
  - what
- id: stub
  call: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  from: '0x00000000000000000000000000000000000a11ce'
  fn: registerStealthMetaAddress(bytes,bytes,address,uint256,uint256,bytes)(bytes32)
  args:
  - '0x24d7d48678037bb98a0c03fa85fefa4daf3c2cc889ffcd59fcd26b03af0f585336ec6aa7aa2e25cd85663289573cbbbf2fe3464371707f1300df571c9869ce69'
  - '0xc7c7ef4e5e5a52eec6453338dfacac1efe343ed977effccd95adf69b7b36b3c55055a750ea9307ea38c8035f3c34d50c1ac7d37f9fd52fafc3a84434d49cddf7'
  - '0x000000000000000000000000000000000000b0b0'
  - '1'
  - '2'
  - '0x75bf1660c4d612dc20ed3bf24c052203570df8fd496f56c1452399997cd5c6c5376a441addd258b76557364c576b3f6a4a8b7192ce6562a1505eed24b5fd466b1b'
  override:
    '0xc834fa0558e6b6828dbb8e754f34d58b54cd28e3':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  reverts_with: Invalid proof-of-possession signature
  says: 'with ERC-1271 code at the spending key''s address, another key''s signature is still refused: no ERC-1271
    path'
  for:
  - notes
- id: fresh
  call: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  fn: isKeyHashRegistered(bytes32)(bool)
  args:
  - '0xbf2e323442839647319b8279c834fa0558e6b6828dbb8e754f34d58b54cd28e3'
  is: false
  says: the test spending key is not registered at the block, so the ok call is not refused for an existing entry
  for:
  - what
- id: own
  call: '0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7'
  fn: owner()(address)
  is: '0x9fbf3fde1669de4dfa529fbef979552edad7d26b'
  says: owner at the block; its functions only set emitters and ownership (lines 104-124), none registers a key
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
- who: r-6c1f058d-2, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-120, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved from PQ-19 to PQ-21 INFORMATIONAL entry-by-own-signature-only: YOLOStealthRegistry registers
    a stealth key only with that key''s own ECDSA signature, with no ERC-1271 path and no unsigned way to register;
    a key whose account takes real code can no longer be registered. Two refuters agreed; Card check ran on the
    final text.'
- who: "reader-120"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: registerStealthMetaAddress (YOLOStealthRegistry.sol:160-175) needs the spending key's own ECDSA signature via ECDSA.recover; no ERC-1271 or unsigned path; ok/wrong/zero/stub calls match"
  claims: "204326bb2a70b6c274fdb7471b2530326c79d3c3929f8d146ac8db246abb37ca"
related: []
---

## What happens

The registry links a caller to a stealth spending key only with an ECDSA signature by that key, compared with the key's address. If that key's account takes real code, the signature stops recovering and the key cannot be registered; an EIP-7702 delegation keeps working.

## Evidence

- [registerStealthMetaAddress](https://etherscan.io/address/0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7#code) requires the recovered signer to equal the address of the spending key in the call.
- [ECDSA.recover](https://etherscan.io/address/0x6c1f058d6a5b9dbeea8c2de7a9e69c14b5593bd7#code) reverts when the recovery returns no address, so the registration fails.

## Reviewer notes

### Mechanism

registerStealthMetaAddress (lines 134-207) takes a 64-byte spending public key, a viewing key, a burn address, two field values and a signature. It hashes those with msg.sender, the chain id and the registry's address (lines 160-170), applies the Ethereum signed-message prefix and recovers the signer with OpenZeppelin ECDSA.recover (lines 171-172), which calls ecrecover with all gas and reverts with ECDSAInvalidSignature when it returns zero (ECDSA.sol lines 148-149, 173). The recovered address must equal keccak256(spendingPubKey) truncated to 20 bytes (lines 174-175, 212-215). Only then is the entry stored under msg.sender and indexed by keyHash = keccak256(spendingPubKey) (lines 196-204). msg.sender is free; the key that must sign is the spending key. Under EIP-8151 ecrecover returns nothing when the spending key's account has real code, so that key cannot be registered or its entry rewritten with the same key; entries already stored stay readable. An EIP-7702 delegation at the key's account still recovers. There is no ERC-1271 branch: the stub check places code that answers the ERC-1271 magic value at the spending key's address and a signature by another key is still refused. The owner only sets authorized emitters and transfers or renounces ownership (lines 104-124); no owner function writes a registration.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: the row's old note (a template's withdrawAllWithSig, a token holder's signature): this address runs YOLOStealthRegistry, a stealth meta-address registry with no withdrawal or token path (source lines 13, 134-207).
- Ruled out: a signed shortcut beside a direct call (the row's old root issue): no function registers a spending key without its signature; setMockENSLabel (lines 336-348) requires an existing registration.
- Ruled out: an ERC-1271 path for a spending key with code: the source has none, and the stub call stays refused with ERC-1271 code at the key's address.
- Ruled out: a fixed gas amount on the recovery: ECDSA.recover uses the ecrecover builtin, which forwards all gas (ECDSA.sol line 148); nothing breaks with nobody migrating.
- Ruled out: a proxy: the contract has a constructor, an immutable poseidon2 and no delegatecall; it runs its own code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
