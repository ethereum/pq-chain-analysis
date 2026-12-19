---
id: niftykitv3-b2019531-rotate-signer-before-migrating
format: 2
title: 'NiftyKitV3: replace the collection signer before it moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer moves its account to real code, and the owner can replace the signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb2019531de3bfda451668acfe40fb3aee59975b5'
  name: NiftyKitV3
  code: verified
  code_url: https://etherscan.io/address/0x4692501c9c6ac70a399c4847e5b4b9ea865187a1#code
  proxy_of: '0x4692501c9c6ac70a399c4847e5b4b9ea865187a1'
  copies: 1
  upgradeable: 'yes'
  admin: '0x810e469a8041f091e90dcec6aac33e267e847d94'
value:
  usd: 714
  whose: operator
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x4692501c9c6ac70a399c4847e5b4b9ea865187a1'
  file: contracts/NiftyKitV3.sol
  lines:
  - 233
  - 240
  has: .recover(signature_) == _signer,
  says: createDiamond requires a set signer and compares the ECDSA-recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: recover2
  source: '0x4692501c9c6ac70a399c4847e5b4b9ea865187a1'
  file: contracts/NiftyKitV3.sol
  lines:
  - 267
  - 280
  has: ).toEthSignedMessageHash().recover(args.signature) == _signer,
  says: createDiamondWithAdmin compares the ECDSA-recovered address with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: notset
  source: '0x4692501c9c6ac70a399c4847e5b4b9ea865187a1'
  file: contracts/NiftyKitV3.sol
  lines:
  - 242
  - 244
  has: DiamondCollection collection = new DiamondCollection(
  says: after the signature check createDiamond deploys a new collection
  for:
  - what
- id: ecrecover
  source: '0x4692501c9c6ac70a399c4847e5b4b9ea865187a1'
  file: '@openzeppelin/contracts-upgradeable/utils/cryptography/ECDSAUpgradeable.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile
  for:
  - what
- id: no-1271
  bytecode: '0x4692501c9c6ac70a399c4847e5b4b9ea865187a1'
  has: 1626ba7e
  absent: true
  says: the implementation's code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x4692501c9c6ac70a399c4847e5b4b9ea865187a1'
  has: 20c13b0b
  absent: true
  says: the implementation's code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: signer
  storage: '0xb2019531de3bfda451668acfe40fb3aee59975b5'
  slot: 101
  is: '0x9793fc1238ffb31126aaf0877966a262a17372c1'
  says: the stored signer (slot 101) is 0x9793fc12 at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x9793fc1238ffb31126aaf0877966a262a17372c1'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter
  source: '0x4692501c9c6ac70a399c4847e5b4b9ea865187a1'
  file: contracts/NiftyKitV3.sol
  lines:
  - 160
  - 162
  has: function setSigner(address signer) external onlyOwner {
  says: setSigner replaces the signer; only the owner can call it
  for:
  - action
  - justification
  - what
- id: owner
  call: '0xb2019531de3bfda451668acfe40fb3aee59975b5'
  fn: owner()(address)
  is: '0x2475dD9EB982F8969F7939aD69f59dC4696a14ff'
  says: the owner is 0x2475dd9e at the block
  for:
  - action
  - justification
  - what
  - whose
- id: owner-code
  nonce: '0x2475dd9eb982f8969f7939ad69f59dc4696a14ff'
  is: 7
  says: the owner is a live account that has sent transactions
  for:
  - action
  - justification
  - what
- id: withdraw
  source: '0x4692501c9c6ac70a399c4847e5b4b9ea865187a1'
  file: contracts/NiftyKitV3.sol
  lines:
  - 149
  - 154
  has: AddressUpgradeable.sendValue(payable(_treasury), balance);
  says: only the owner withdraws the ETH, all of it, to the treasury, forwarding all gas
  for:
  - whose
- id: treasury
  call: '0xb2019531de3bfda451668acfe40fb3aee59975b5'
  fn: treasury()(address)
  is: '0x6AB902950AFD61176f1D0589AC0e823081B9a4b3'
  says: the treasury that receives the ETH is 0x6ab90295 at the block
  for:
  - whose
- id: lasttx
  tx: '0x722f5deba1d3faaee88b8d6142dcc22d62bd7a7d8a5c9643f1f65dfab2eb81b7'
  to: '0xb2019531de3bfda451668acfe40fb3aee59975b5'
  ok: true
  says: a createDiamond call to this proxy succeeded in block 21,536,858
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-b2019531, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-34, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NiftyKitV3 (a proxy): createDiamond and createDiamondWithAdmin recover an ECDSA signature that
    must equal the stored signer (no code, no ERC-1271); the live owner replaces it with setSigner. A migration
    notice (PQ-17), INFORMATIONAL. Its ETH exit forwards all gas. The refuter agreed. Its implementation 0x4692501c
    was removed as never used alone.'
- who: "reader-34"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Only createDiamond/createDiamondWithAdmin deploy collections, both ecrecover-compare to _signer (NiftyKitV3.sol:233-240, 267-280); setSigner (160) is onlyOwner; no 1271 selector."
  claims: "eca63da220d875d1124e6f0cda5c0f4983125915f9127dcca872db52d8e8cb66"
related: []
---

## What happens

NiftyKitV3 creates a new NFT collection only with an ECDSA signature of the signer it keeps in storage. If that account takes real code its signatures are refused and no collection can be created; an EIP-7702 delegation keeps working. The owner can replace the signer with setSigner.

## Evidence

- [createDiamond and createDiamondWithAdmin](https://etherscan.io/address/0x4692501c9c6ac70a399c4847e5b4b9ea865187a1#code) recover the signature with ECDSA and accept only the stored signer.
- The signer at the block is [0x9793…72c1](https://etherscan.io/address/0x9793fc1238ffb31126aaf0877966a262a17372c1), an account without code.
- Its latest known collection creation is [this transaction](https://etherscan.io/tx/0x722f5deba1d3faaee88b8d6142dcc22d62bd7a7d8a5c9643f1f65dfab2eb81b7).

## Reviewer notes

### Mechanism

The proxy runs NiftyKitV3 (EIP-1967 implementation 0x4692501c). createDiamond (NiftyKitV3.sol, lines 222-264) and createDiamondWithAdmin (lines 266-304) require a set signer, then recover the signature over the collection id, fee rate (and owner and admin) and chain id with OpenZeppelin's ECDSA, which calls ecrecover (ECDSAUpgradeable.sol, line 139), and compare the result with _signer (storage slot 101, 0x9793fc12, an account without code). Neither isValidSignature selector is in the implementation's code, so a signer with code is never asked. setSigner (lines 160-162) is onlyOwner; the owner is 0x2475dd9e, an account without code with nonce 7, so a live key can replace the signer. Under EIP-8151 a signer with real code recovers to nothing and both functions revert with "Invalid signature"; nothing else creates a collection here. The ETH the proxy holds leaves only by withdraw (lines 149-154, onlyOwner) to the treasury, with sendValue (all gas forwarded).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: neither selector is in the implementation's code, and both recovering functions compare the recovered address directly.
- Ruled out: a direct call that creates a collection without the signature: the only two functions that deploy a collection both require it; the owner has no such function.
- Ruled out: a gas amount fixed in the code: the recovery goes through OpenZeppelin's ECDSA, which calls ecrecover with all remaining gas; no replay of a real call under EIP-8151 is on record here, so a sender-gas-limit failure was not tested.
- Ruled out: the ETH exit: withdraw uses sendValue, which forwards all gas, so a treasury with real code can still receive it; the treasury has no code at the block.
- Ruled out: the implementation 0x4692501c on its own: never initialized, no signer and no owner; it has its own removal row. The dossier lists no other copies.
- Ruled out: the collections this contract deploys are separate contracts and were not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
