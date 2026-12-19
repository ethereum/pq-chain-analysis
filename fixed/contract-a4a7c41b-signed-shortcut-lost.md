---
id: contract-a4a7c41b-signed-shortcut-lost
format: 2
title: Order book account loses relayed signed batches if its owner migrates
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; the same batch stays open to it by direct call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c#code
  proxy_of: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x1522abacfdf82d3091c55fe623e098a8b880b657"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Send batches by direct call once the owner's account has real code, or sign through a delegate key the owner adds.
evidence_level: bytecode
checks:
- id: clone
  bytecode: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  has: "363d3d373d3d3d363d73130127cef7f3c625bf1696e4a8ed971e8a32346f5af43d82803e903d91602b57fd5bf3"
  says: the runtime is an EIP-1167 proxy fixed to 0x130127ce, with nothing that can change it
  for: [what, evidence-1, proxy_of, upgradeable]
- id: no-upgrade
  selector: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo
  for: [upgradeable]
- id: no-upgrade-call
  selector: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor upgradeToAndCall
  for: [upgradeable]
- id: owner-code
  bytecode: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  has: "1522abacfdf82d3091c55fe623e098a8b880b657"
  says: the owner's address is appended to the proxy code
  for: [what, evidence-1]
- id: owner
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  fn: owner()(address)
  is: "0x1522abacfdf82d3091c55fe623e098a8b880b657"
  says: the account reports the address in its code as its owner
  for: [what, evidence-1]
- id: recover
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "610800606282612e71565b51902092036109e5576020810135906040810135881a6fa2a8918ca85bafe22016d0b997e4df60600160ff1b0383118015610a0e575b6109ff5792889260809260209560405193845286840152356040830152606082015282805260015afa156109f45784"
  says: the relayed entry builds the EIP-712 digest and calls ecrecover in one straight-line block, with no code-size test on the way
  for: [what, evidence-2]
- id: ecdsa
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "a2a8918ca85bafe22016d0b997e4df60"
  says: the relayed entry carries OpenZeppelin's ECDSA s bound
  for: [what, evidence-2]
- id: signer-compare
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "fa156109f4578451906001600160a01b0382169081156109e5576014602d88303c865160601c820361093157"
  says: a zero signer is refused; the signer is compared with the owner address copied from the account's code, else the delegate branch runs
  for: [what, evidence-2]
- id: delegate-branch
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "5b968187526001602052604087209788549060ff8260981c16159081156109ce57"
  says: the delegate branch reads the signer's record in the mapping at slot 1 and refuses an inactive one
  for: [what, evidence-2, notes]
- id: no-1271
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "1626ba7e"
  absent: true
  says: the implementation never asks an account for an ERC-1271 signature
  for: [what, evidence-2]
- id: no-1271-shl
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "630b135d3f60e11b"
  absent: true
  says: nor builds that selector by a shift
  for: [what, evidence-2]
- id: no-1271-old
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "20c13b0b"
  absent: true
  says: nor carries the older ERC-1271 selector
  for: [what, evidence-2]
- id: signed-runs-batch
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "5b600160a01b17865d6135e956"
  says: the relayed entry stores the signer as the actor and jumps to the batch code at 0x35e9
  for: [what, evidence-3, justification, action]
- id: direct-runs-batch
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "600160a01b3317855d336135e956"
  says: the direct batch entry 0x47cb2705 stores the caller as the actor and jumps to the same batch code
  for: [what, evidence-3, justification, action]
- id: stranger-signature
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  data: "0xe194c32e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007fffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f5e5ac73e901121dc46e35485dadf2273d75aa201258ecb3be31f64127b3846923309f9481d9be7c6ff21499f014afaa54e39b18cdf106cc9a824f1bfbf114391b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xd14eae88"
  says: a well-formed batch with a valid signature from an unregistered key passes the signature checks and is refused BadGeneration
  for: [evidence-3, notes]
- id: paused
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  fn: paused()(bool)
  is: false
  says: the account is not paused
  for: [what, notes]
- id: slot0
  storage: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  slot: 0
  is: 1
  says: slot 0 holds one listed delegate, a clear pause byte and the owner's signed-batch nonce 0
  for: [what, notes]
- id: pause-owner-only
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  fn: setPaused(bool)()
  args: [true]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x30cd7471"
  says: another caller is refused NotOwner when it tries to pause
  for: [notes]
- id: book-no-paused
  selector: "0xbf3efe1aa92780ec24223cd0f1e9bacd528f878e"
  fn: paused()
  absent: true
  says: the order book the account trades on has no paused()
  for: [notes]
- id: book-no-pause
  selector: "0xbf3efe1aa92780ec24223cd0f1e9bacd528f878e"
  fn: pause()
  absent: true
  says: nor pause()
  for: [notes]
- id: direct-owner
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0x1522abacfdf82d3091c55fe623e098a8b880b657"
  reverts_with: "0xc7e13a01"
  says: the owner's direct place passes the caller check and stops later, on the book's tick check (TickOutOfRange)
  for: [justification, action, notes]
- id: direct-other
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xea8e4eb5"
  says: another caller is refused NotAuthorized
  for: [notes]
- id: take-owner
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  data: "0x25e898a20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x1522abacfdf82d3091c55fe623e098a8b880b657"
  reverts_with: "0xc459d23f"
  says: the owner's direct take passes the caller check and stops on the zero size (ZeroSize)
  for: [justification, action, notes]
- id: take-other
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  data: "0x25e898a20000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xea8e4eb5"
  says: the same take from another caller is refused NotAuthorized
  for: [notes]
- id: add-delegate-owner
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  data: "0xbcb46f1600000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f000000000000000000000000000000000000000000000000ffffffffffffffff"
  from: "0x1522abacfdf82d3091c55fe623e098a8b880b657"
  is: "0x"
  says: the owner can add a delegate key (0xbcb46f16) by direct call at the block
  for: [action, notes]
- id: add-delegate-other
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  data: "0xbcb46f1600000000000000000000000011111111111111111111111111111111111111110000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000003f000000000000000000000000000000000000000000000000ffffffffffffffff"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x30cd7471"
  says: another caller is refused NotOwner when it adds a delegate
  for: [action, notes]
- id: delegate-record
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  data: "0x8d22ea2a000000000000000000000000168cde08577e360ac8d1a790415e0cf2cd53b344"
  is: "0x000000000000000000000000000000000000000000000000ffffffffffffffff0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  says: delegateOf returns a record for 0x168cde08 with no end time and four permission bits
  for: [notes]
- id: delegate-code
  bytecode: "0x168cde08577e360ac8d1a790415e0cf2cd53b344"
  has: "363d3d373d3d3d363d73b42dfec3264d7c4b037dc7f534e9c58df43127b45af43d82803e903d91602b57fd5bf31522abacfdf82d3091c55fe623e098a8b880b657"
  says: the delegate 0x168cde08 is a contract, an EIP-1167 clone of 0xb42dfec3 carrying the same owner's address
  for: [notes]
- id: direct-delegate
  call: "0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0x168cde08577e360ac8d1a790415e0cf2cd53b344"
  reverts_with: "0xc7e13a01"
  says: the delegate 0x168cde08 passes place's caller check like the owner
  for: [notes]
- id: owner-code-check
  code: "0x1522abacfdf82d3091c55fe623e098a8b880b657"
  is: empty
  says: The owner account has no code at the block.
  for: [notes]
- id: owner-nonce
  nonce: "0x1522abacfdf82d3091c55fe623e098a8b880b657"
  is: 59
  says: the owner has sent 59 transactions
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a2613d-cf40-70f4-8673-fb563edbe5be (DeepSeek)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Relayed batch 0xe194c32e is ECDSA-only and jumps to batch code 0x35e9 like direct 0x47cb2705; owner place/take pass, others refused; card states path live, paused() false"
  claims: "a8e359aa885a4ea07fd8de22298a791c09c4c6f391f1dce8ed775a4b95bc0875"
related: []
---

## What happens

This order-book account is a clone with its owner's address in its code. The owner or a delegate runs batches of operations by direct call, or through a relayer with an ECDSA signature; that path is live. If the owner's account takes real code, the batches it signs stop; its direct calls still work.

## Evidence

- [The account](https://etherscan.io/address/0xa4a7c41ba3a8be1bb5b6dddc8c64b916d852279c#code) is a 65-byte clone of 0x130127ce with its owner's address appended to the code.
- [The implementation](https://etherscan.io/address/0x130127cef7f3c625bf1696e4a8ed971e8a32346f#code) accepts a relayed batch only with an ECDSA signature from the owner or a delegate; it never asks for an ERC-1271 signature.
- [The implementation](https://etherscan.io/address/0x130127cef7f3c625bf1696e4a8ed971e8a32346f#code) runs a direct batch call through the same code, acting for the caller; a batch signed by an unregistered key is refused.

## Reviewer notes

### Mechanism

The 45-byte EIP-1167 proxy delegatecalls 0x130127ce and carries the owner's 20-byte address after it. The relayed entry 0xe194c32e (kind, ops, generation, deadline, nonce, 65-byte signature) checks a transient lock, a non-empty batch and the deadline, builds the EIP-712 digest, recovers the signer with ecrecover (pc 0x85f) and compares it with the owner address copied from its own code (EXTCODECOPY at pc 0x879). The owner's nonce sits in slot 0; any other signer goes to the delegate mapping at slot 1 (pc 0x931), which needs an active record, its generation and its own nonce. The entry then stores the signer as the actor and jumps to the batch code at 0x35e9. The direct entry 0x47cb2705 (kind, ops) stores the caller as the actor and jumps to the same code. Batch operations and direct place, take and amend share one authorisation (pc 0x37d4, 0x38de): the owner passes; a delegate must be active, unpaused, unexpired and hold the operation's bit. Only the owner adds a delegate (0xbcb46f16). No path checks the signer's code size or calls ERC-1271.

### Checks

- Header facts at block 26,590,000; row 456 of the post-snapshot proxy rows (#524), family 0x8e752ba5.
- The runtime is 65 bytes: the EIP-1167 proxy plus the owner address. The scaffold missed the clone because of the appended bytes; proxy_of and upgradeable come from the clone check and the implementation, which has no upgrade selector and no DELEGATECALL.
- The signed path is live for the owner: paused() is false and only the owner can pause. The pause byte (slot 0, bits 8 to 15) is read only by paused() and by the code that copies it into each delegate's record (pc 0x0dfa, 0x19b6, 0x2ac5), so it never stops the owner. Slot 0 shows the owner's signed-batch nonce 0. A well-formed batch signed by an unregistered key reaches the signer check and is refused BadGeneration. The book 0xbf3efe1a has no pause or paused selector, and the owner's direct place reaches its tick check.
- The one listed delegate, 0x168cde08, is a contract (a clone of 0xb42dfec3 with the same owner appended) with no end time; it passes place's caller check by direct call. The owner can add a delegate by direct call; 0xdead is refused NotOwner.
- The owner 0x1522abac has no code and has sent 59 transactions.
- Sourcify/Blockscout: neither the account nor 0x130127ce is verified; no decompiled file in code/.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the relayed batch's direct twin is 0x47cb2705, and place, take and amend admit delegates too; text reworded to match; proxy_of and upgradeable set from checks; signer, delegate, batch, unregistered-key, pause, nonce, take, add-delegate, book and 20c13b0b checks added; the signed path is stated live.
