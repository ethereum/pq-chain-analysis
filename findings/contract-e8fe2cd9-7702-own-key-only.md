---
id: contract-e8fe2cd9-7702-own-key-only
format: 2
title: This account's own-key logic stops if it takes real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if this account takes its logic as real code; its holder can keep the EIP-7702 delegation
  instead.
category: migration-notice
pattern: PQ-20
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0'
  code: bytecode
  code_url: https://etherscan.io/address/0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0#code
  copies: 1
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Keep the EIP-7702 delegation, or move to logic with another key, before this account takes real code.
evidence_level: bytecode
checks:
- id: deleg
  code: '0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0'
  is: delegation
  bytes: 23
  target: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  says: the account's code is an EIP-7702 delegation to the logic at 0x4f41...8e70
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dcode
  code: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  is: contract
  bytes: 6379
  says: the delegate holds 6,379 bytes of runtime code
  for:
  - what
- id: ecrecover
  bytecode: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  has: 60015afa
  says: the signature check calls the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: cmp
  bytecode: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  has: 306001600160a01b0390911603
  says: the signature check masks the recovered address and compares it with the running address
  for:
  - evidence-1
  - what
- id: no1271
  bytecode: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector 0x1626ba7e appears in the delegate code
  for:
  - what
- id: err
  bytecode: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  has: 63031867c7
  says: the wrong-signer branch holds the selector that reverts as 0x0c619f1c
  for:
  - evidence-1
- id: eip712
  bytecode: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  has: 8b73c3c69bb8fe3d512ecc4cf759cc79239f7b179b0ffacaa9a75d522b39400f
  says: the code hashes an EIP-712 domain separator
  for:
  - notes
- id: digest
  bytecode: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  has: 5a660c6fb4ea7819f14270271d78eb112438b22646b58b3f1f0e59124e6d2c29
  says: the user signature digest uses this struct typehash
  for:
  - notes
- id: own
  call: '0x6b5108b8afe93f65c3df32c5568c7d488683b0d1'
  data: '0x2f00c31c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004189b77628a607ffb0ee355036d9008409d734130995813a01ec3e405db484debe3cbbf9d7ceba975efadc8d09da43ac373e9642e79ce8fb349d31950fcf1bfd9a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x6b5108b8afe93f65c3df32c5568c7d488683b0d1':
      code: '0xef01004f412153555552962841a5f48342ba0a02bb8e70'
      stateDiff:
        '0xf795696b84ec505a06e455ed35745d482b1c95debff7502f2dfa10a8a8820138': '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a test account given the delegation accepts a call signed by its own key
  for:
  - evidence-1
  - justification
  - what
- id: other
  call: '0x6b5108b8afe93f65c3df32c5568c7d488683b0d1'
  data: '0x2f00c31c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f16ea9a3478698f695fd1401bfe27e9e4a7e8e3da94aa72b021125e31fa899cc573c48ea3fe1d4ab61a9db10c19032026e3ed2dbccba5a178235ac27f94504311c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x6b5108b8afe93f65c3df32c5568c7d488683b0d1':
      code: '0xef01004f412153555552962841a5f48342ba0a02bb8e70'
      stateDiff:
        '0xf795696b84ec505a06e455ed35745d482b1c95debff7502f2dfa10a8a8820138': '0x0000000000000000000000000000000000000000000000000000000000000001'
  reverts_with: '0x0c619f1c'
  says: the same call signed by another key reverts with the code's wrong-signer error
  for:
  - evidence-1
  - justification
  - what
- id: stub
  call: '0x6b5108b8afe93f65c3df32c5568c7d488683b0d1'
  data: '0x2f00c31c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff000000000000000000000000000000000000000000000000000000000000014000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f16ea9a3478698f695fd1401bfe27e9e4a7e8e3da94aa72b021125e31fa899cc573c48ea3fe1d4ab61a9db10c19032026e3ed2dbccba5a178235ac27f94504311c00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  override:
    '0x6b5108b8afe93f65c3df32c5568c7d488683b0d1':
      code: '0xef01004f412153555552962841a5f48342ba0a02bb8e70'
      stateDiff:
        '0xf795696b84ec505a06e455ed35745d482b1c95debff7502f2dfa10a8a8820138': '0x0000000000000000000000000000000000000000000000000000000000000001'
    '0x2fcc9d3700842040fe1d0057717c84298a0ce707':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: '0x0c619f1c'
  says: the call signed by another key still reverts when that key answers the ERC-1271 magic value
  for:
  - evidence-1
  - what
- id: sponsor
  call: '0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0'
  data: '0x2f00c31c000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000030000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000ffffffff00000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004189b77628a607ffb0ee355036d9008409d734130995813a01ec3e405db484debe3cbbf9d7ceba975efadc8d09da43ac373e9642e79ce8fb349d31950fcf1bfd9a1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000beef'
  reverts_with: '0x9aadde31'
  says: a caller that is not a sponsor is refused by the signed entry
  for:
  - notes
- id: owner
  storage: '0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0'
  slot: 4
  is: 0
  says: the account's owner slot is zero at the block
  for:
  - notes
- id: nonce
  nonce: '0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0'
  is: 1
  says: the account's transaction nonce is 1
  for:
  - evidence-3
- id: bal
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0'
  is: '0'
  says: the account holds no ETH at the block
  for:
  - evidence-3
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for:
  - action
  - justification
  - what
- id: eip3607
  ref: https://github.com/ethereum/EIPs/blob/3e56771ce1ee7ebfcbe1dac119a6b71da89c46b6/EIPS/eip-3607.md
  says: an account with real code cannot send transactions
  for:
  - action
  - what
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: the amended text lets an account's own code vouch for one signature
  for:
  - notes
- id: sesssel
  bytecode: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  has: '6323775288'
  says: the delegate dispatches executeWithSessionSig, selector 0x23775288
  for:
  - evidence-2
  - what
- id: sess
  call: '0x0000000000000000000000000000000000001234'
  data: '0x2377528800000000000000000000000019e7e376e7c213b7e7e7e46cc70a5dd086daff2a000000000000000000000000000000000000000000000000000000000000beef000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c0ffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffffff0000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000412345678000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041a0d91d3d5f042f280d311eb923e4ce9c35be30c455c8c5daa322ceb699275aed303b81e7fd6eddbddec42a5ac3350a14c8eab45b0996d81cc998c52d9d36a0df1b00000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000cafe'
  override:
    '0x0000000000000000000000000000000000001234':
      code: '0xef01004f412153555552962841a5f48342ba0a02bb8e70'
      stateDiff:
        '0xc05221069e2fef348561b33aa288fd4e54e42a451465dcb9d2e4f73cb6ded71a': '0x000000000000000012345678000000000000000000000000000000000000beef'
        '0xc05221069e2fef348561b33aa288fd4e54e42a451465dcb9d2e4f73cb6ded71b': '0x0000000000000001ffffffffffff000000000000000000000000000000000000'
  is: '0x00000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000000'
  says: a test account with the same delegation and an enabled session key executes a call signed by the session
    key (another key, not the account)
  for:
  - evidence-2
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-e8fe2cd9, the row's refuter
  date: 2026-12-20
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-2: executeWithSessionSig (0x23775288) recovers a stored session key (sessions slot 2) set
    by the account''s own signature; that key''s call succeeds (sess), so signed execution is not only the account
    itself.; what-3: an enabled session key has no real code, so ecrecover still recovers it and executeWithSessionSig
    works after real code (sess); say whether this account has one.; evidence-1: another key''s call reverts only
    on executeWithUserSig (0x2f00c31c), not on the session path (sess). (the card was edited after this answer)'
- who: reader-170, the reader who settled the row (also its author)
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account 0xe8fe2cd9 delegates to unverified logic; the user-signed path requires the account''s
    own ECDSA key and has no ERC-1271; as real code its key recovers nothing and EIP-3607 stops sending. A second
    path (executeWithSessionSig) accepts a session key the account enabled with its own signature; a session key
    is an EOA without real code and can still run calls. PQ-20 INFORMATIONAL liveness, bytecode candidate. Refuter
    objected to overstatement of what-2/3 and evidence-1; corrected to the user-signed path, added the session checks
    and narrowed the claims; settled with note.'
- who: "reader-170"
  date: 2026-12-20
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks show the user-signed path requires the account's own key with no ERC-1271; as real code it stops, while an enabled session key still runs; PQ-20 fits."
  claims: "5ae111474cd2eb5a30a03622e7f418addf9d3104a61d846e85a5e850628560f5"
related: []
---

## What happens

This account runs unverified account logic through an EIP-7702 delegation that keeps working. Its user-signed path requires the account's own ECDSA key; it has no ERC-1271 path. As real code its key recovers nothing and EIP-3607 stops sending; a session key enabled earlier can still run calls.

## Evidence

- The [delegate](https://etherscan.io/address/0x4f412153555552962841a5f48342ba0a02bb8e70#code) requires the running address as signer on its user-signed path; another key reverts 0x0c619f1c.
- The [delegate](https://etherscan.io/address/0x4f412153555552962841a5f48342ba0a02bb8e70#code) also runs calls signed by a session key the account enabled.
- The [account](https://etherscan.io/address/0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0#code) delegates to this logic, has nonce 1 and holds no ETH.

## Reviewer notes

### Mechanism

The account's code is the 23-byte EIP-7702 delegation 0xef0100 || 0x4f412153555552962841a5f48342ba0a02bb8e70, unverified. Disassembly of the delegate: executeWithUserSig (0x2f00c31c) checks msg.sender in the isSponsor mapping (slot 0) and a deadline, then verifies a 65-byte r||s||v signature over an EIP-712 digest (struct typehash 0x5a660c6f..., domain typehash 0x8b73c3c6..., chainId and address(this)): it calls the ecrecover precompile 0x01 with GAS (PUSH1 1 GAS STATICCALL at 0x16c0) and reverts with 0x0c619f1c (PUSH4 0x031867c7 PUSH1 0xe2 SHL at 0x6c4) unless the recovered address equals ADDRESS (mask and SUB at 0x14fd-0x150d). No ERC-1271 selector 0x1626ba7e is in the code. setSponsorWithSig, enableSessionWithSig and disableSessionWithSig also recover and compare with ADDRESS. The account's owner slot 4 is 0 at the block, so owner-only setExecutor and setFeeCollector cannot be called; the account's nonce is 1. As a delegation ecrecover still returns the account; as real code it returns nothing for the account and EIP-3607 stops it sending, so its signed path stops. The amended vouch does not help: the logic as deployed never writes the transient vouch slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas: the precompile is called with GAS, all remaining gas (bytecode 60015afa), so this is not a fixed-gas finding.
- Ruled out: Stored key or ERC-1271 on the user-signed path: the recovered address is compared with ADDRESS (bytecode 306001600160a01b0390911603), no ERC-1271 selector 0x1626ba7e is present, and a call signed by another key reverts 0x0c619f1c even when that key answers ERC-1271 (other, stub); executeWithSessionSig separately accepts a session key (sess, sesssel).
- Ruled out: Direct path: executeWithUserSig requires isSponsor[msg.sender] (a non-sponsor reverts 0x9aadde31); setSponsorWithSig, enableSessionWithSig and disableSessionWithSig recover and compare with ADDRESS; owner slot 4 is 0, so owner-only setExecutor and setFeeCollector cannot be called. executeWithSessionSig (0x23775288) also runs calls for a session key the account enabled; a session key is an EOA without real code, so it can still run calls after the account takes real code (sess, sesssel).
- Ruled out: Holdings: 0 ETH (bal) and 0 of the 54 priced tokens at the block; tokens only event logs would show are not ruled out, so impact is liveness.
- Ruled out: Amended text: the vouch is written only by the account's own code and this logic never writes it (no TSTORE in the disassembly); PQ-20 has no Fixed-by line.
- Ruled out: Replay: the dossier lists no replay for this code, so none is cited; own/other/stub are calls on the block's state with the delegate code at a test address.
- Ruled out: Copies: the dossier lists no copies.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-20: reviewed again and rewritten from checks that were re-run.
