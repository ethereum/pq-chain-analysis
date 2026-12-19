---
id: contract-b98774ae-rotate-signer-before-migrating
format: 2
title: NFT sale's signer key must be replaced before it moves to real code
status: candidate
severity: INFORMATIONAL
justification: Purchases stop if the signer key moves to real code; the admin can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb98774aed1fd25d89d9801710bff5cad34c81f86'
  code: bytecode
  code_url: https://etherscan.io/address/0xb98774aed1fd25d89d9801710bff5cad34c81f86#code
  proxy_of: '0xb92c0a9026cb1ac7339e66a44497b526ff0e11ac'
  copies: 1
  upgradeable: 'yes'
  admin: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setSigner before the signing key's account moves to real code.
evidence_level: bytecode
checks:
- id: purchase
  bytecode: '0xb92c0a9026cb1ac7339e66a44497b526ff0e11ac'
  has: 5b60003390506115c881888888888080601f0160208091040260200160405190810160405280939291908181526020018383808284376000920191909152506124b992505050565b15156000036115ea57604051635f23e90760e11b815260040160405180910390fd
  says: the purchase function passes the caller, its arguments and the signature to the signer check and reverts
    if it fails, with no other branch
  for:
  - evidence-1
  - justification
  - what
- id: verify
  bytecode: '0xb92c0a9026cb1ac7339e66a44497b526ff0e11ac'
  has: 6101c5546040516bffffffffffffffffffffffff19606087901b16602082015260348101859052605481018490526000916001600160a01b031690612517906074016040516020818303038152906040528051906020012084613069565b6001600160a01b031614
  says: the signer check hashes the packed sender and arguments, recovers an address and compares it with the key
    in slot 0x1c5
  for:
  - evidence-1
  - justification
  - what
- id: ecrecover
  bytecode: '0xb92c0a9026cb1ac7339e66a44497b526ff0e11ac'
  has: 60019060a0016020604051602081039080840390855afa15
  says: the recovery is a staticcall to the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xb92c0a9026cb1ac7339e66a44497b526ff0e11ac'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: uri
  selector: '0xb92c0a9026cb1ac7339e66a44497b526ff0e11ac'
  fn: balanceOfBatch(address[],uint256[])
  says: the implementation is an ERC-1155 token
  for:
  - what
- id: signer
  storage: '0xb98774aed1fd25d89d9801710bff5cad34c81f86'
  slot: '0x1c5'
  is: '0x00000000000000000000000076a0308aa747d4e70cc68125ce62358b24a9bf72'
  says: the stored signer at the block is 0x76a0…bf72
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x76a0308aa747d4e70cc68125ce62358b24a9bf72'
  is: empty
  says: the signer has no code
  for:
  - evidence-2
- id: signer-nonce
  nonce: '0x76a0308aa747d4e70cc68125ce62358b24a9bf72'
  is: 0
  says: the signer has sent no transaction
  for:
  - evidence-2
- id: setsigner-code
  bytecode: '0xb92c0a9026cb1ac7339e66a44497b526ff0e11ac'
  has: 5b600061125b8133611e24565b506101c580546001600160a01b0319166001600160a01b039290921691909117905556
  says: setSigner checks role 0 for the caller and writes the new key into slot 0x1c5
  for:
  - action
- id: setsigner-owner
  call: '0xb98774aed1fd25d89d9801710bff5cad34c81f86'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  is: ''
  says: the admin can call setSigner at the block
  for:
  - action
  - evidence-3
  - justification
- id: setsigner-other
  call: '0xb98774aed1fd25d89d9801710bff5cad34c81f86'
  data: '0x6c19e7830000000000000000000000000000000000000000000000000000000000000001'
  from: '0x76a0308aa747d4e70cc68125ce62358b24a9bf72'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000
  says: an account without the admin role cannot call setSigner
  for:
  - justification
- id: admin-role
  call: '0xb98774aed1fd25d89d9801710bff5cad34c81f86'
  fn: getRoleMember(bytes32,uint256)(address)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - 0
  is: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  says: the admin role is held by 0x9f4a…9b28
  for:
  - action
  - evidence-3
- id: admin-count
  call: '0xb98774aed1fd25d89d9801710bff5cad34c81f86'
  fn: getRoleMemberCount(bytes32)(uint256)
  args:
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: 1
  says: the admin role has one member
  for:
  - action
- id: owner-code
  code: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  is: empty
  says: the admin has no code
  for:
  - evidence-3
- id: owner-nonce
  nonce: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  is: 94
  says: the admin has sent 94 transactions
  for:
  - evidence-3
- id: endtime
  call: '0xb98774aed1fd25d89d9801710bff5cad34c81f86'
  fn: getSaleEndTime()(uint256)
  is: 1683835200
  says: the stored sale end time is 2023-05-11 20:00 UTC
  for:
  - what
- id: setend-owner
  call: '0xb98774aed1fd25d89d9801710bff5cad34c81f86'
  data: '0xd132391a00000000000000000000000000000000000000000000000000000000713fb300'
  from: '0x9f4a370273d2d42fd24fbda54dae1f12171b9b28'
  is: ''
  says: the admin can set a new sale end time at the block
  for:
  - what
- id: setend-other
  call: '0xb98774aed1fd25d89d9801710bff5cad34c81f86'
  data: '0xd132391a00000000000000000000000000000000000000000000000000000000713fb300'
  from: '0x76a0308aa747d4e70cc68125ce62358b24a9bf72'
  reverts_with: is missing role 0x0000000000000000000000000000000000000000
  says: an account without the admin role cannot set the end time
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-b98774ae, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Proxy running unverified ERC-1155 sale code 0xb92c0a90: purchases need an ECDSA signature from the
    signer in slot 0x1c5 (0x76a0...bf72), no ERC-1271; the live admin (94 txs) replaces it with setSigner. PQ-17
    migration notice, INFORMATIONAL, candidate (bytecode; whose open). The sale ended 2023-05-11 by its stored end
    time, which the admin can reset. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes; one stored signer replaceable by a live admin, a migration notice at INFORMATIONAL kept as a candidate."
  claims: "9138c1c8eaa055c6581bb5753e3e57f501d0147cc5da484907a41a55e203b808"
related: []
---

## What happens

This proxy runs an ERC-1155 sale whose purchase function accepts a buyer only with an ECDSA signature from a stored signer key. If that key's account moves to real code, every purchase reverts; an EIP-7702 delegation keeps working. The sale ended on 11 May 2023, but its admin can set a new end time.

## Evidence

- The [implementation's code](https://etherscan.io/address/0xb92c0a9026cb1ac7339e66a44497b526ff0e11ac#code) is not verified; its purchase recovers the signer with ecrecover and compares it with the stored key.
- The stored signer [0x76a0…bf72](https://etherscan.io/address/0x76a0308aa747d4e70cc68125ce62358b24a9bf72) has no code and has sent no transaction.
- The [admin](https://etherscan.io/address/0x9f4a370273d2d42fd24fbda54dae1f12171b9b28) is an account with no code that has sent 94 transactions and can call setSigner.

## Reviewer notes

### Mechanism

Unverified implementation 0xb92c0a90, read from bytecode and a decompiler. The purchase function (selector 0xb974f703, at 0x1581-0x15ea) requires the signer (slot 0x1c5) and the token to be set, then calls an internal check at 0x24b9 with msg.sender, two arguments and the signature bytes, and reverts with custom error 0xbe47d20e if it returns false. That check (0x24ba-0x2522) hashes abi.encodePacked(sender, arg, arg), recovers the address through OpenZeppelin's ECDSA (ecrecover staticcall with all gas at 0x3a39) and compares it with slot 0x1c5. setSigner (0x124f-0x127e) checks DEFAULT_ADMIN_ROLE through AccessControl and writes slot 0x1c5; setSaleEndTime (0x1837) has the same role check. The single DEFAULT_ADMIN_ROLE member is 0x9f4a3702, also owner(). At the block the stored end time is 2023-05-11 and getSalePhase returns 4; 1,037 of 2,000 were minted; payment is in APE at 200 per item.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount for the recovery: the ecrecover staticcall forwards GAS (0x3a38), so nothing breaks under the change by itself.
- Ruled out: a closed path: the sale's end time passed, but the admin, an account that has sent transactions, can still call setSaleEndTime and setSigner (simulated from it at the block).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
