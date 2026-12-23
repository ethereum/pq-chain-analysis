---
id: ordinaljpgface-00cdcb4a-rotate-signer-before-migrating
format: 2
title: Mint signature key must be rotated before its account takes real code
status: candidate
severity: INFORMATIONAL
justification: Nothing breaks until the signer's account takes real code, and the owner can replace the key.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  name: OrdinalJPGFace
  code: verified
  code_url: https://etherscan.io/address/0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2#code
  copies: 1
  upgradeable: 'no'
  admin: '0x0008428e8a3d5e7b1d22638887099adea0ac182b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the signer with setSignerAddress before the signer's account takes real code.
evidence_level: source
checks:
- id: cname
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: contract OrdinalJPGFace is
  says: the declaration line of the contract
  line: 38
  for:
  - name
- id: pm-head
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: function publicMint(
  says: the signed mint function header
  line: 94
  for:
  - what
- id: pm-verify
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: if (!verifySignature(signature_, "Public")) revert WrongSignature();
  says: publicMint calls verifySignature and reverts WrongSignature when it returns false
  line: 99
  for:
  - what
- id: ecdsa
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: using ECDSA for bytes32;
  says: the contract uses the ECDSA library on bytes32
  line: 46
  for:
  - what
- id: vs-whole
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: function verifySignature(
  says: 'the whole verifySignature body: one keccak hash and one recover compared with signerAddress'
  lines:
  - 130
  - 142
  for:
  - evidence-1
- id: cmp
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: signerAddress ==
  says: the recovered address is compared with signerAddress
  line: 135
  for:
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: ).recover(signature_);
  says: the recovery of the signature
  line: 141
  for:
  - evidence-1
  - justification
  - what
- id: sig-decl
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: address public signerAddress;
  says: signerAddress is a public storage variable
  line: 47
  for:
  - notes
- id: en-decl
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: bool public signatureEnable = true;
  says: signatureEnable is a public flag declared true
  line: 60
  for:
  - what
- id: sale-decl
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: SaleState public saleState;
  says: saleState is a public state variable
  line: 67
  for:
  - what
- id: set-head
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: function setSignerAddress(address signerAddress_) public onlyOwner {
  says: setSignerAddress header carries the onlyOwner modifier
  line: 253
  for:
  - action
  - evidence-2
  - justification
  - what
- id: set-write
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  has: signerAddress = signerAddress_;
  says: setSignerAddress writes signerAddress
  line: 255
  for:
  - action
  - evidence-2
  - what
- id: signer
  call: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  fn: signerAddress()(address)
  is: '0x2c932c0439d5f3f00fab9685334a20872f6896dc'
  says: the stored signer at the block
  for:
  - what
- id: signer-slot
  storage: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  slot: '0x000000000000000000000000000000000000000000000000000000000000000b'
  is: '0x0000000000000000000000002c932c0439d5f3f00fab9685334a20872f6896dc'
  says: storage slot 11 holds the signer the getter returns
  for:
  - notes
- id: signer-code
  code: '0x2c932c0439d5f3f00fab9685334a20872f6896dc'
  is: empty
  says: the stored signer account holds no code
  for:
  - what
- id: signer-nonce
  nonce: '0x2c932c0439d5f3f00fab9685334a20872f6896dc'
  is: 0
  says: the stored signer account has sent no transaction
  for:
  - what
- id: enabled
  call: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  fn: signatureEnable()(bool)
  is: true
  says: signatureEnable reads true
  for:
  - what
- id: state
  call: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  fn: saleState()(uint8)
  is: 1
  says: saleState reads 1
  for:
  - what
- id: owner
  call: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  fn: owner()(address)
  is: '0x0008428e8a3d5e7b1d22638887099adea0ac182b'
  says: the owner at the block
  for:
  - action
  - what
- id: owner-code
  code: '0x0008428e8a3d5e7b1d22638887099adea0ac182b'
  is: empty
  says: the owner account holds no code
  for:
  - action
- id: guard
  call: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  fn: setSignerAddress(address)
  says: a caller that is not the owner is refused by setSignerAddress
  args:
  - '0x2c932c0439d5f3f00fab9685334a20872f6896dc'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-ok
  call: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  says: the same call from the owner does not revert
  from: '0x0008428e8a3d5e7b1d22638887099adea0ac182b'
  reverts: false
  data: '0x046dc1660000000000000000000000002c932c0439d5f3f00fab9685334a20872f6896dc'
  for:
  - action
  - justification
  - what
- id: valid-sig
  call: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  data: '0x0ed89c01000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041fd09725498c38acef1211caeaf41b5a241c1e0989f5300536f235a4bdfde20d96df6180c1b85bba5265720f7274de6efe616135a59a62f97daaf0a5d4bbc8cab1c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0xf7760f25'
  says: with the signer slot set to a test key, a call signed by that key passes the signature check and stops at
    the price check (WrongPrice)
  for:
  - notes
- id: other-sig
  call: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  data: '0x0ed89c01000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041cd31545646319f1dc5723d4e994357e5740cce8db5c57e8a9dfef788e74cda9470c7087a4e8d0d1987c81572c56235df39a2fc341c231e6b24f7f82c18e3a9c91c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2':
      stateDiff:
        '0x000000000000000000000000000000000000000000000000000000000000000b': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  reverts_with: '0x356a4418'
  says: the same call signed by another key reverts WrongSignature
  for:
  - notes
- id: price-line
  source: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  file: src/OrdinalJPGFace.sol
  line: 104
  has: if (msg.value != quantity_ * publicMintPrice) revert WrongPrice();
  says: the price check that follows the signature check
  for:
  - notes
- id: erc1271
  bytecode: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  has: '0x1626ba7e'
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - notes
- id: name
  call: '0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2'
  fn: name()(string)
  is: Ordinal JPG Face
  says: the contract's token name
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
- who: r-0x00cdcb4a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Nothing breaks until the signer''s account takes real code, and the owner
    can replace the key. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence of what/evidence-1/evidence-2/justification/action is backed by a passing source, call, code or nonce check; the card states what it read (signatureEnable true, saleState 1, signer no code, nonce 0, owner-only setter) and leaves per-minter guards as a stated open question of a candidate."
  claims: "23c49964bf8f8654d88cf4a8e37d22414001b4553705b5b213126a00f9684833"
related: []
---

## What happens

publicMint recovers a signature with ECDSA and compares the recovered address with signerAddress. signatureEnable reads true and saleState reads 1. The signer is an address with no code that has sent no transaction. The owner can replace it with setSignerAddress.

## Evidence

- [verifySignature](https://etherscan.io/address/0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2#code) compares the recovered address with signerAddress.
- [setSignerAddress](https://etherscan.io/address/0x00cdcb4a1fc0a9faf04c760a0c85a70dd1fd50e2#code) writes the signer; a caller that is not the owner is refused.

## Reviewer notes

### Mechanism

pm-verify calls verifySignature, whose whole body is vs-whole (hash, recover, compare with the stored signer read by signer and signer-slot). valid-sig and other-sig differ only in the signing key: the one matching the slot passes to price-line, the other reverts WrongSignature. set-head restricts setSignerAddress to the owner (guard, owner-ok); the owner is an account with no code (owner-code).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch for a signer with code: vs-whole holds a hash and one recover compared with signerAddress, and erc1271 shows the ERC-1271 selector absent from the runtime code.

### Questions

- Whether a given minter's call passes the guards that depend on its own inputs (price, per-account limit, supply) is not read here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
