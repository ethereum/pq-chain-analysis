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
  code: verified
  code_url: https://etherscan.io/address/0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0#code
  copies: 3
  family: '0xda0d3a5e5bf553d56ad81bd446509e3d867ee5c8b125fb6287a6b1188ba92e86'
value:
  usd: 18
  basis: held
activity: {}
impact: funds-locked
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
- id: sess-enable
  bytecode: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  has: 6385be3f7f
  says: the delegate dispatches enableSessionWithSig, selector 0x85be3f7f
  for:
  - evidence-2
  - what
- id: sess-type
  bytecode: '0x4f412153555552962841a5f48342ba0a02bb8e70'
  has: 9f9ae80380695220efa539d67d3749449c188054f65c7cdffa12240e611b1fd3
  says: executeWithSessionSig's digest uses this struct typehash
  for:
  - notes
- id: sess-account
  call: '0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0'
  fn: sessions(address)(address,bytes4,uint96,uint48,uint48,bool)
  args:
  - '0x19e7e376e7c213b7e7e7e46cc70a5dd086daff2a'
  is:
  - '0x0000000000000000000000000000000000000000'
  - '0x00000000'
  - 0
  - 0
  - 0
  - false
  says: the account's sessions entry for the test session key is empty at the block
  for:
  - notes
- id: bal-eurc
  call: '0x1abaea1f7c830bd89acc67ec4af516284b1bc33c'
  fn: balanceOf(address)(uint256)
  args: ['0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0']
  is: 16737400
  says: the account holds 16.74 EURC
  for: [evidence-3, notes]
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
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: EIP-7702 account 0xe8fe2cd9 delegates to unverified logic; the user-signed path requires the account''s
    own ECDSA key and has no ERC-1271; as real code its key recovers nothing and EIP-3607 stops sending. The delegate
    also has a session-key path (executeWithSessionSig 0x23775288, enabled by enableSessionWithSig 0x85be3f7f);
    a session key is an EOA without real code and would keep working after migration. Whether this account has an
    enabled session at block 26,438,999 is open: the test key''s sessions entry is empty (sess-account), but no
    check reads whether another key is enabled. PQ-20 INFORMATIONAL liveness, bytecode candidate with that question.
    Second reading (#4098) read the session path and moved the claim to Questions; refuter''s earlier objections
    resolved by narrowing the claims.'
- who: "reader-170"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The user-signed path needs the account's own key; the session-key path is present and whether this account has an enabled session stays a Question in this candidate."
  claims: "55338f13d527f5b04c2e4229abcd3bfd7b13b9a4dcda6575f9a35852ea2b945c"
- who: "T-01a29008-ad5c-743a-96d4-5ab48eff00af, DeepSeek"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The user-signed path needs the account's own key; the session-key path is present and whether this account has an enabled session stays a Question in this candidate."
  claims: "55338f13d527f5b04c2e4229abcd3bfd7b13b9a4dcda6575f9a35852ea2b945c"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: copies is 3, each account read on the node, and Etherscan now has the logic's source; the checks of the own-key path re-ran. Judgment unchanged; it stays a candidate."
  claims: "46bec44ed29f0802381636946e16b199c0610c4dedec932722b853c1389127de"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Delegate's user path requires own ADDRESS via ecrecover (cmp, own, other), no ERC-1271; text '$18' = 16.74 EURC x $1.0999 = $18.41 at block 26,438,999"
  claims: "fd0ff238dc69c290952389f2b50b222c858f3c93b3e3517816b2f6e0d9f9a637"
related: []
---

## What happens

This account runs account logic through an EIP-7702 delegation that keeps working. Its user-signed path requires the account's own ECDSA key; it has no ERC-1271 path. As real code its key recovers nothing and EIP-3607 stops sending; the delegate also has a session-key path.

## Evidence

- The [delegate](https://etherscan.io/address/0x4f412153555552962841a5f48342ba0a02bb8e70#code) requires the running address as signer on its user-signed path; another key reverts 0x0c619f1c.
- The [delegate](https://etherscan.io/address/0x4f412153555552962841a5f48342ba0a02bb8e70#code) has executeWithSessionSig (0x23775288) for a session key the account enabled; a test account with one runs such a call.
- The [account](https://etherscan.io/address/0xe8fe2cd99c6b5e1aff8cae1c43238cb4527f46c0#code) delegates to this logic, has nonce 1 and holds 16.74 EURC and no ETH.

## Reviewer notes

### Mechanism

The account's code is the 23-byte EIP-7702 delegation 0xef0100 || 0x4f412153555552962841a5f48342ba0a02bb8e70, now verified on Etherscan. Disassembly: executeWithUserSig (0x2f00c31c) checks isSponsor[msg.sender] (slot 0) and a deadline, then a 65-byte signature over an EIP-712 digest (typehash 0x5a660c6f..., domain 0x8b73c3c6..., chainId, address(this)); it calls ecrecover with GAS (60015afa) and reverts 0x0c619f1c unless the recovered address equals ADDRESS (cmp 306001600160a01b0390911603). No ERC-1271 selector 0x1626ba7e is present. setSponsorWithSig, enableSessionWithSig and disableSessionWithSig also compare with ADDRESS. executeWithSessionSig (0x23775288) reads sessions[sessionKey] (mapping slot 2), checks enabled flag, window, target, selector and limit, and requires the call digest signer (typehash 0x9f9ae803...) to be the session key; enableSessionWithSig (0x85be3f7f) writes it after recovering the account's own signature. Owner slot 4 is 0, so owner-only setExecutor and setFeeCollector cannot be called; nonce is 1. As a delegation ecrecover still returns the account; as real code it returns nothing and EIP-3607 stops sending. The amended vouch does not help: the logic as deployed never writes the vouch slot.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Fixed gas: the precompile gets GAS (60015afa), not a fixed amount.
- Ruled out: Stored key or ERC-1271 on the user-signed path: recovery is compared with ADDRESS (306001600160a01b0390911603), no 0x1626ba7e selector, and another key reverts 0x0c619f1c even with ERC-1271 (other, stub); executeWithSessionSig is separate (sess, sesssel).
- Ruled out: Direct path: executeWithUserSig requires isSponsor[msg.sender] (a non-sponsor reverts 0x9aadde31); setSponsorWithSig, enableSessionWithSig and disableSessionWithSig compare with ADDRESS; owner slot 4 is 0, so setExecutor and setFeeCollector cannot be called; executeWithSessionSig (0x23775288) runs a session key's calls (sess, sesssel).
- Ruled out: Holdings: 0 ETH (bal) and 16.74 EURC (bal-eurc), worth $18, so funds-locked; other tokens only logs would show.
- Ruled out: Amended text: only the account's own code can vouch; this logic never writes the vouch slot (no TSTORE); PQ-20 has no Fixed-by line.
- Ruled out: Replay: no replay on record; own/other/stub are calls at the block with the delegate code at a test address.

### Questions

- Does this account have an enabled session key at block 26,438,999? executeWithSessionSig (0x23775288) accepts a session key enabled through enableSessionWithSig (0x85be3f7f), an EOA without real code, so it would keep working after migration. The test key's sessions entry is empty (sess-account); no check reads whether another key is enabled, so whether PQ-20 holds is open.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-24: copies 1 -> 3 (#3670).
- 2026-12-26: counts 16.74 EURC (#5500), so funds-locked, not liveness.
