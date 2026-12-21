---
id: contract-4bba2896-7702-own-key-only
format: 2
title: This account's own key stops counting if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes its logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-12-20
block: 26671451
contract:
  address: '0x4bba289613bde2b710648a8bee0a352ad35b4b19'
  code: bytecode
  code_url: https://etherscan.io/address/0x4bba289613bde2b710648a8bee0a352ad35b4b19#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: funds-locked
action: Keep the EIP-7702 delegation, or move to account logic with another key, before this account takes real
  code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0x4bba289613bde2b710648a8bee0a352ad35b4b19'
  is: delegation
  target: '0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  bytes: 23
  says: the account's code is a 23-byte EIP-7702 delegation to 0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68
  for:
  - action
  - evidence-3
  - justification
  - what
- id: logic
  code: '0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  is: contract
  bytes: 767
  says: the delegation target is 767 bytes of unverified code
  for:
  - justification
  - what
- id: disp
  bytecode: '0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  has: 806319822f7c1461002b575f5ffd
  says: the dispatcher accepts only selector 0x19822f7c and reverts on any other
  for:
  - what
- id: sel
  selector: '0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the logic's function is validateUserOp for the 9-field user operation struct
  for:
  - action
  - evidence-1
  - what
- id: sel1271
  selector: '0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the logic has no ERC-1271 isValidSignature selector
  for:
  - notes
- id: sel1271b
  selector: '0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the logic has no legacy ERC-1271 isValidSignature selector
  for:
  - notes
- id: ec
  bytecode: '0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  has: 60019060a0016020604051602081039080840390855afa
  says: the signature check calls the ecrecover precompile at 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  has: 309060019060a0016020604051602081039080840390855afa158015610138573d5f5f3e3d5ffd5b5050506020604051035173ffffffffffffffffffffffffffffffffffffffff1614
  says: the ecrecover result is masked and compared with ADDRESS for the validation outcome
  for:
  - action
  - evidence-1
  - justification
  - what
- id: fail
  bytecode: '0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  has: '8061017157600193'
  says: a failed comparison returns the validation failure value 1
  for:
  - what
- id: ownvu
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
    - '0'
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0xc1cd6f193e17fb70e79d3170f3922cec71e803d5f2cd4a893597794de34ea83c2b5092fae9104d7a32b35355ef54f6f32ab7d2265638b351ae5d7b5bea1d74a61b'
  - '0x1111111111111111111111111111111111111111111111111111111111111122'
  - '0'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '0'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef0100fe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  says: an account given this delegation accepts a user operation signed by its own key
  for:
  - evidence-2
  - what
- id: othervu
  call: '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)(uint256)
  args:
  - - '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266'
    - '0'
    - 0x
    - 0x
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - '0'
    - '0x0000000000000000000000000000000000000000000000000000000000000000'
    - 0x
    - '0x799e86376999d1ee3f4a47b1b777e789e5814fcd6a7ec852c09cd0312f613026168b375ad4f94ef44929599c100705e3909a19eef8ccc60de3fc177faa1968101b'
  - '0x1111111111111111111111111111111111111111111111111111111111111122'
  - '0'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  is: '1'
  override:
    '0xf39fd6e51aad88f6f4ce6ab8827279cfffb92266':
      code: '0xef0100fe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68'
  says: the same account refuses a user operation signed by another key
  for:
  - evidence-2
  - what
- id: nonce
  nonce: '0x4bba289613bde2b710648a8bee0a352ad35b4b19'
  is: 4
  says: the account's nonce is 4
  for:
  - evidence-3
- id: epnonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x4bba289613bde2b710648a8bee0a352ad35b4b19'
  - '0'
  is: '3'
  says: the account has run 3 user operations through EntryPoint v0.7
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x4bba289613bde2b710648a8bee0a352ad35b4b19'
  is: '99136074903000'
  says: the account holds 0.000099136 ETH (99,136,074,903,000 wei)
  for:
  - evidence-3
  - what
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - what
- id: eip7702
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-7702.md
  says: the key holder can change the account's delegation with a new authorization
  for:
  - action
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-4bba2896, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: impact: the account holds 99,136,074,903,000 wei (0.000099136 ETH; bal check), and PQ-20 sets
    funds-locked when the account holds value, even dust (the header $0 is integer rounding; the author''s bal check
    is attached to no part); impact should be funds-locked and What happens (what-3) should say its ETH locks.;
    evidence-3: ''has sent 4 transactions'' is wrong: the nonce is 4 but an applied EIP-7702 authorization also
    increases the authority''s nonce, and the account''s code is a delegation, so the  (the card was edited after
    this answer)'
- who: reader-168, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: kept: Unverified EIP-7702 delegate 0xfe4dd5c4 (767 bytes, selector 0x19822f7c validateUserOp): ecrecover
    STATICCALL compares the recovered address with ADDRESS and returns 1 on mismatch; no ERC-1271, stored key or
    owner path; call checks with a test account override show own key returns 0 and another key 1. PQ-20 migration
    notice, INFORMATIONAL, bytecode candidate. Corrected per refuter: impact funds-locked (holds 0.000099136 ETH;
    value.usd rounds to $0), What happens says its ETH locks, evidence-3 and nonce check now say nonce 4 (an applied
    authorization also raises the nonce), balance check attached. Fix: keep the delegation or move to logic with
    another key. Refuter disagreed on those two points; resolved in the corrected card.'
- who: "reader-168"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks re-ran ok at block 26,671,451: 7702 delegation to logic whose only function calls ecrecover and compares with ADDRESS (0 own key, 1 other key); account holds 0.000099136 ETH."
  claims: "667eecfe406ffdf9f7239890b7b05c90543e16099894712044942fe9db3263fd"
related: []
---

## What happens

This account runs unverified logic by EIP-7702 delegation, which keeps working. Its validateUserOp accepts a signature only when it recovers to the account itself; another key is refused. As real code its own key recovers nothing, it cannot send transactions, and its ETH locks.

## Evidence

- The [logic's bytecode](https://etherscan.io/address/0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68#code) calls ecrecover over the operation hash and compares the result with the account's own address.
- At a [test account with this delegation](https://etherscan.io/address/0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68#code), validateUserOp returns 0 for the account's own key and 1 for another key.
- [This account](https://etherscan.io/address/0x4bba289613bde2b710648a8bee0a352ad35b4b19) delegates to that logic, has nonce 4, has run 3 user operations through EntryPoint v0.7, and holds 0.000099136 ETH.

## Reviewer notes

### Mechanism

The account's code is a 23-byte EIP-7702 delegation to 0xfe4dd5c43a9a10d1b260a19d54ceaaf9fc4f3f68 (767 bytes, unverified). Disassembly: one dispatcher entry for selector 0x19822f7c (validateUserOp for the 9-field user operation struct); any other selector reverts, and empty calldata stops. validateUserOp decodes the user operation and its signature bytes, requires the signature to be 65 bytes, s <= n/2 and v 27 or 28, calls the ecrecover precompile at 0x01 with all remaining gas over userOpHash with (v, r, s), masks the returned address to 160 bits and compares it with ADDRESS. On a match it returns 0 (validation success); on a mismatch it returns 1 (validation failure). The logic has no stored key, owner function or ERC-1271 selector. Under EIP-8151 ecrecover returns nothing when the recovered account has real code (an EIP-7702 delegation still recovers); with this logic as the account's real code its own key no longer validates, and EIP-3607 stops the account sending transactions.

### Checks

- Header facts: this address alone, at block 26,671,451.
- Ruled out: breaks-by-itself: the ecrecover STATICCALL forwards all remaining gas (ec), and an EIP-7702 delegation still recovers under EIP-8151 (eip); no fixed gas amount fails with nobody migrating.
- Ruled out: another key: validateUserOp returns 1 for a valid signature by another key (othervu); the recovered address is compared with ADDRESS (cmp) and a mismatch returns 1 (fail).
- Ruled out: stored key or owner: the dispatcher accepts only selector 0x19822f7c (disp, sel); the code has no owner, stored-key or setter function.
- Ruled out: ERC-1271 path: the logic has no isValidSignature selector, final or legacy (sel1271, sel1271b).
- Ruled out: direct path: the only function is validateUserOp (disp, sel); with real code the account cannot send transactions (eip3607).
- Ruled out: in use: account nonce 4 (nonce) and EntryPoint v0.7 nonce 3 (epnonce).
- Ruled out: value: $0 at the block, 0.000099136 ETH and no priced tokens (bal); unpriced token holdings were not read, so the card does not claim the account holds nothing.
- Ruled out: vouch: the logic has no TSTORE opcode, so as deployed it never writes the amended text's transient-storage vouch; the card is a migration notice either way.
- Ruled out: replay: the dossier lists no replay or scan for this row; the checks are reads and calls at the block.
- Ruled out: copies: the dossier lists no copies or dependents for this code.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
