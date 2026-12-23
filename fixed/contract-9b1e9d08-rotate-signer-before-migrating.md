---
id: contract-9b1e9d08-rotate-signer-before-migrating
format: 2
title: Its owner must add a new signing key before moving to real code
status: candidate
severity: INFORMATIONAL
justification: Works until a signing key's account takes real code; the owner can add another key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9b1e9d0817acf9e7b2ed35a450e11be594fad148'
  code: bytecode
  code_url: https://etherscan.io/address/0x9b1e9d0817acf9e7b2ed35a450e11be594fad148#code
  proxy_of: '0xd8edfa9d9a21ba7f937cea5b25e5a5b8acde281e'
  copies: 1
  upgradeable: 'yes'
  admin: '0x157875c30f83729ce9c1e7a1568ec00250237862'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new signing key, or transfer ownership, before the owner's or a listed key's account moves to real
  code.
evidence_level: bytecode
checks:
- id: erc1271-flow
  bytecode: '0xd8edfa9d9a21ba7f937cea5b25e5a5b8acde281e'
  has: 5b5f805f6104bb8686866113e5565b5090925090505f8160038111156104d4576104d4613525565b1480156104e557506104e58261142c565b156104fc5750630b135d3f60e11b915061050a905056
  says: isValidSignature recovers the signature (0x13e5), checks isAuthorized (0x142c) and returns 0x1626ba7e (0x0b135d3f
    << 1) only if both succeed
  for:
  - evidence-1
  - justification
  - what
- id: recover
  bytecode: '0xd8edfa9d9a21ba7f937cea5b25e5a5b8acde281e'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the recovery calls the ecrecover precompile (address 1) with all remaining gas
  for:
  - evidence-1
  - what
- id: authorized
  bytecode: '0xd8edfa9d9a21ba7f937cea5b25e5a5b8acde281e'
  has: 5b5f6114356106fa565b6001600160a01b0316826001600160a01b0316148061146b57506001600160a01b0382165f9081526020819052604090205460ff165b9291505056
  says: the recovered address is accepted if it equals owner() or is set in the mapping at storage slot 0
  for:
  - evidence-1
  - justification
  - what
- id: setter-writes
  bytecode: '0xd8edfa9d9a21ba7f937cea5b25e5a5b8acde281e'
  has: 5b5f8087878581811061129057611290613539565b90506020020160208101906112a59190612d5c565b6001600160a01b0316815260208101919091526040015f20805460ff1916911515919091179055
  says: function 0xe4fb7ae7 stores a true or false flag for each given address in the slot-0 mapping
  for:
  - action
  - evidence-2
  - justification
- id: setter-only-owner
  bytecode: '0xd8edfa9d9a21ba7f937cea5b25e5a5b8acde281e'
  has: 5b611167611627565b828114
  says: function 0xe4fb7ae7 first runs the owner check (0x1627)
  for:
  - evidence-2
- id: owner
  call: '0x9b1e9d0817acf9e7b2ed35a450e11be594fad148'
  fn: owner()(address)
  is: '0x157875c30f83729ce9c1e7a1568ec00250237862'
  says: the owner at the block
  for:
  - evidence-2
  - what
- id: owner-eoa
  code: '0x157875c30f83729ce9c1e7a1568ec00250237862'
  is: empty
  says: the owner's account has no code
  for:
  - evidence-2
- id: set-signer-ok
  call: '0x9b1e9d0817acf9e7b2ed35a450e11be594fad148'
  data: '0xe4fb7ae7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x157875c30f83729ce9c1e7a1568ec00250237862'
  is: 0x
  says: the owner can list a new signing key at the block
  for:
  - action
  - evidence-2
  - justification
- id: set-signer-other-reverts
  call: '0x9b1e9d0817acf9e7b2ed35a450e11be594fad148'
  data: '0xe4fb7ae7000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000000800000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001'
  from: '0x0000000000000000000000000000000000000002'
  reverts_with: '0x118cdaa7'
  says: any other caller is refused with OwnableUnauthorizedAccount
  for:
  - evidence-2
- id: transfer-ok
  call: '0x9b1e9d0817acf9e7b2ed35a450e11be594fad148'
  fn: transferOwnership(address)()
  args:
  - '0x0000000000000000000000000000000000000001'
  from: '0x157875c30f83729ce9c1e7a1568ec00250237862'
  is: ''
  says: the owner can start handing over ownership at the block
  for:
  - action
- id: random-key-refused
  call: '0x9b1e9d0817acf9e7b2ed35a450e11be594fad148'
  fn: isValidSignature(bytes32,bytes)(bytes4)
  args:
  - '0x1111111111111111111111111111111111111111111111111111111111111111'
  - '0x6a93861c652c0e3b78fda4e2b691274e873c6b87d028d8b71b20a3ab18274f0924f94bfa31f70a4bec0b7212d02aff17c3212303921d82a9e4a9ebd6db6733171b'
  is: '0xffffffff'
  says: a valid signature from an unlisted key is refused
  for:
  - evidence-1
- id: eth-zero
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x9b1e9d0817acf9e7b2ed35a450e11be594fad148'
  is: '0'
  says: the contract holds no ETH at the block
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
- who: r-9b1e9d08, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-18, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Unverified proxy (implementation 0xd8ed…281e): isValidSignature accepts only a 65-byte ECDSA signature
    from owner() or a key in the slot-0 map, with no outgoing ERC-1271 call; the owner (no code, 113 transactions)
    can add or remove keys with 0xe4fb7ae7 and transfer ownership, without an upgrade. Moved from signer-upgrade-only
    to rotate-signer-before-migrating, INFORMATIONAL (PQ-17), a candidate on bytecode evidence. It holds no ETH.
    The refuter agrees; no correction to the author''s draft.'
- who: "reader-18"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a check that re-ran ok at the block: the bytecode ERC-1271 flow accepting only the owner or a listed key, the owner-only key setter and ownership transfer succeeding from the owner. PQ-17 INFORMATIONAL fits as a migration notice; the card stays a candidate on bytecode evidence."
  claims: "dabc3d6102bd9ea642c0aba57931d87472662421ea055eb71bd5997c20f1b7ac"
related: []
---

## What happens

This contract answers ERC-1271 signature checks: it accepts a 65-byte ECDSA signature from its owner or from a key the owner has listed. Once such a key's account takes real code, its signatures stop counting; an EIP-7702 delegation keeps working. It holds no ETH at this block.

## Evidence

- [isValidSignature](https://etherscan.io/address/0xd8edfa9d9a21ba7f937cea5b25e5a5b8acde281e#code) recovers the signer with ECDSA and accepts it only if it is the owner or a listed key.
- [The owner](https://etherscan.io/address/0x157875c30f83729ce9c1e7a1568ec00250237862) is an account without code; only it can change the key list.

## Reviewer notes

### Mechanism

Unverified implementation behind an EIP-1967 UUPS proxy, judged from the disassembly (and a decompilation as a lead). isValidSignature(bytes32,bytes) (dispatch 0x016f, body 0x04ad) calls an OpenZeppelin ECDSA.tryRecover (0x13e5, 65-byte signatures only; 0x220a calls the ecrecover precompile with all gas). If recovery succeeds and isAuthorized (0x142c) holds, it returns 0x1626ba7e, else 0xffffffff. isAuthorized is: recovered == owner() (OpenZeppelin Ownable namespaced slot 0x9016d0...9300) or mapping at storage slot 0 [recovered] is true. That mapping is read by getter 0xa2610d93 and written by 0xe4fb7ae7(address[],bool[]) (0x115f, onlyOwner via 0x1627; SSTORE at 0x12cc). A separate mapping at slot 1 (allowedCallers, set by setAllowedCallers 0xdda7c9f8) gates execute-style calls by msg.sender, not by signature. The owner is an EOA (nonce 113). Ownership moves by Ownable2Step (transferOwnership, acceptOwnership); upgrades go through upgradeToAndCall, gated by the same owner check (0x1515 -> 0x1627).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a key that only an upgrade can replace (the old row's claim): the owner replaces the signer set with 0xe4fb7ae7 and can hand over ownership with transferOwnership; both succeed in an eth_call from the owner at the block.
- Ruled out: a fixed gas amount: the ecrecover call forwards all gas (GAS before STATICCALL at 0x2284).
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature only recovers ECDSA and compares; it never asks the signer's own account.
- Ruled out: a fault from a random key: a signature from an unlisted key returns 0xffffffff at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
