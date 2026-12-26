---
id: contract-00884fa9-signed-shortcut-lost
format: 2
title: Owner whose account takes real code loses signed user operations here
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00884fa9fe1eed0aee486536f1eca66873448750'
  code: bytecode
  code_url: https://etherscan.io/address/0x00884fa9fe1eed0aee486536f1eca66873448750#code
  proxy_of: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  copies: 2
  family: c62684c739e303a13143798ed8214557
  upgradeable: 'yes'
  admin: '0x17f4a11364ba06ade249a605414606fd2a90db32'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Before the owner's account takes real code, act by calling execute directly, or upgrade to code that accepts
  its new signatures.
evidence_level: bytecode
checks:
- id: impl-slot
  storage: '0x00884fa9fe1eed0aee486536f1eca66873448750'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  says: the proxy runs the implementation 0x63c2…fef0b
  for:
  - evidence-1
  - what
- id: eth-prefix
  bytecode: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a3332
  says: validateUserOp hashes userOpHash with the Ethereum signed-message prefix
  for:
  - evidence-1
  - what
- id: ecrecover
  bytecode: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  has: 82805260015afa
  says: the recovery is a STATICCALL to precompile 0x01 that forwards all remaining gas
  for:
  - evidence-1
  - what
- id: cmp-owner
  bytecode: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  has: 5f54610187906001600160a01b03165b6001600160a01b031690565b6001600160a01b03909116036101cf575f91
  says: validateUserOp loads slot 0 (the owner), compares it with the recovered address and returns 0 on a match,
    else 1
  for:
  - evidence-1
  - justification
  - what
- id: ep-immutable
  bytecode: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  has: 7f0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da032
  says: the code trusts the EntryPoint v0.7 address as its entry point
  for:
  - what
- id: exec-owner
  bytecode: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  has: 5084546001600160a01b03163314610a21
  says: execute also accepts a call whose sender is the owner in slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: batch-owner
  bytecode: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  has: 505f546102ee90610372906001600160a01b031661017b565b331490
  says: executeBatch also accepts a call whose sender is the owner in slot 0
  for:
  - action
  - evidence-2
  - what
- id: upgrade-owner
  bytecode: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  has: 5f546001600160a01b03163303610558
  says: upgradeToAndCall reverts unless the sender is the owner in slot 0
  for:
  - action
  - evidence-2
- id: dispatcher
  bytecode: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  has: 5f3560e01c806319822f7c146100a957806347e1da2a146100a45780634f1ef2861461009f57806352d1902d1461009a5780638da5cb5b14610095578063ad3cb1cc14610090578063b0d691fe1461008b578063b61d27f6146100865763c4d66de80361000e57
  says: the dispatcher lists nine functions, the whole interface; initialize is the only one besides an upgrade
    that sets the owner
  for:
  - evidence-2
- id: no-1271
  bytecode: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  has: 1626ba7e
  absent: true
  says: the implementation has no ERC-1271 selector
  for:
  - what
- id: owner-slot
  storage: '0x00884fa9fe1eed0aee486536f1eca66873448750'
  slot: '0x0'
  is: '0x17f4a11364ba06ade249a605414606fd2a90db32'
  says: the owner in slot 0 is 0x17f4…db32
  for:
  - action
  - evidence-1
  - justification
  - what
- id: owner-call
  call: '0x00884fa9fe1eed0aee486536f1eca66873448750'
  fn: owner()(address)
  is: '0x17f4a11364ba06ade249a605414606fd2a90db32'
  says: owner() returns the same address
  for:
  - notes
- id: owner-7702
  code: '0x17f4a11364ba06ade249a605414606fd2a90db32'
  is: delegation
  target: '0x3e46b3b413c31dda037ca8a780883495aceac226'
  says: the owner is an account with an EIP-7702 delegation, which EIP-8151 still recovers
  for:
  - action
  - what
- id: owner-nonce
  nonce: '0x17f4a11364ba06ade249a605414606fd2a90db32'
  is: 2
  says: the owner's account has sent two transactions
  for:
  - notes
- id: initialized
  storage: '0x00884fa9fe1eed0aee486536f1eca66873448750'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy was initialized once; initialize cannot set another owner
  for:
  - notes
- id: ep-nonce
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0x00884fa9fe1eed0aee486536f1eca66873448750'
  - 0
  is: 1
  says: the entry point's nonce for this account, key 0, is 1
  for:
  - notes
- id: ep-deposit
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: balanceOf(address)(uint256)
  args:
  - '0x00884fa9fe1eed0aee486536f1eca66873448750'
  is: 0
  says: the account has no deposit at the entry point
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x00884fa9fe1eed0aee486536f1eca66873448750'
  is: 0
  says: the account holds no ETH
  for:
  - notes
- id: copy-impl
  storage: '0xbf995efdbb3a85bf0515ebd1e2d09934e63f47ec'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x63c265c5d8b4f1f59c0f1575652937d0584fef0b'
  says: the copy runs the same implementation
  for:
  - notes
- id: copy-owner
  storage: '0xbf995efdbb3a85bf0515ebd1e2d09934e63f47ec'
  slot: '0x0'
  is: '0x515679cc50e16a549da0d2ba9e6b90027637814f'
  says: the copy has its own owner
  for:
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  call: '0x00884fa9fe1eed0aee486536f1eca66873448750'
  fn: entryPoint()(address)
  is: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: "the account trusts EntryPoint v0.7"
  for: [what]
- id: handleops-open
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  data: '0x765e827f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000'
  from: '0xca11bde05977b3631167028862be2a173976ca11'
  is: '0x'
  says: "EntryPoint v0.7 runs a bundle sent by a caller with code (Multicall3), so the signer can send its own operation"
  for: [what, justification]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-00884fa9, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-16, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: An EntryPoint v0.7 account proxy (implementation 0x63c265c5, unverified) whose ERC-4337 operations
    count only when ECDSA recovers the slot-0 owner, with no ERC-1271 path. Moved from signer-upgrade-only (was
    LOW) to signed-shortcut-lost, INFORMATIONAL PQ-19: the owner can still call execute, executeBatch and upgradeToAndCall
    directly. The owner holds an EIP-7702 delegation, which EIP-8151 still recovers; it holds $0. Carries the card
    for its copy 0xbf995efd (own owner, nothing held). The refuter agreed.'
- who: "reader-16"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp compares the ECDSA recovery with the slot-0 owner, and execute (bytecode 0x9e6-0xa5c) also accepts CALLER == slot 0, so the owner keeps the direct path"
  claims: "9809fa3fb79b02454e301f09f5dc6b381113adbd3876d8d18189114a55464b1f"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "6d620c01f15c67e605e7502d157daee768e5dc1d2b00ceed29997cb39fcba278"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "d3091473e7f8193141b8c227f05c20c6c44520549c9223f7d5415ca24d41f2da"
related: []
---

## What happens

This ERC-4337 account accepts user operations signed with ECDSA by its stored owner, and direct calls from that owner. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- validateUserOp in the [implementation's bytecode](https://etherscan.io/address/0x63c265c5d8b4f1f59c0f1575652937d0584fef0b#code) recovers the signer with ECDSA and compares it with the owner kept in slot 0.
- execute and executeBatch in the [bytecode](https://etherscan.io/address/0x63c265c5d8b4f1f59c0f1575652937d0584fef0b#code) take a call from the entry point or from the owner; upgradeToAndCall takes only the owner.

## Reviewer notes

### Mechanism

The proxy delegates to 0x63c2…fef0b (unverified; read from bytecode). validateUserOp (0x19822f7c) requires the caller to be the entry point 0x0000000071727de22e5e9d8baf0edac6f37da032 (an immutable), hashes userOpHash with the Ethereum signed-message prefix, recovers it with OpenZeppelin ECDSA.recover (STATICCALL to 0x01 with all remaining gas), and returns 0 when the result equals the owner in slot 0, else 1; a zero recovery reverts with ECDSAInvalidSignature. Under EIP-8151 an owner whose account has real code recovers to zero, so validation reverts and the operation is dropped. execute (0xb61d27f6) and executeBatch (0x47e1da2a) accept msg.sender == entry point or == owner. upgradeToAndCall (UUPS, onlyProxy) accepts only msg.sender == owner. initialize(address) writes slot 0 once (Initializable, ERC-7201 slot read as 1); no other function writes the owner, so a new key comes only through an owner upgrade. There is no ERC-1271 path. At the block the owner 0x17f4…db32 is an EOA with an EIP-7702 delegation, which EIP-8151 still recovers; the account holds 0 ETH and 0 entry-point deposit, and its entry-point nonce for key 0 is 1.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: the row's old root issue (a key only an upgrade can replace, PQ-17): the owner can still do every act by a direct call (execute, executeBatch, upgradeToAndCall check msg.sender == owner), so only the signed path is lost.
- Ruled out: an ERC-1271 path for an owner with code: the selector 0x1626ba7e is absent from the implementation.
- Ruled out: a fixed gas amount: the recovery is a STATICCALL to 0x01 that forwards all remaining gas. No replay of this account's user operations is in the dossier, so none is cited about senders' verification gas limits.
- Ruled out: an unused or uninitialized address: the proxy's Initializable slot is 1, slot 0 holds the owner, and the entry-point nonce for key 0 is 1.
- Ruled out: a dead owner: the owner holds an EIP-7702 delegation and its nonce is 2.
- Ruled out: the copy 0xbf995efdbb3a85bf0515ebd1e2d09934e63f47ec runs the same proxy code and implementation with its own owner (0x515679cc50e16a549da0d2ba9e6b90027637814f in slot 0); it is not described here.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5005: re-judged by the self-bundling ruling: covered.
