---
id: contract-3f2cbfa9-signed-shortcut-lost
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
  address: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92#code
  proxy_of: "0x75279db879d57483f8194a466e35a49a1b61722d"
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x74cefed34c01082480aa937a6d074499dd80373f"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Send batches by direct call from the owner's account once it has real code; relayed batches signed by that account stop working.
evidence_level: bytecode
checks:
- id: clone
  bytecode: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  has: "363d3d373d3d3d363d7375279db879d57483f8194a466e35a49a1b61722d5af43d82803e903d91602b57fd5bf3"
  says: the runtime is an EIP-1167 proxy fixed to 0x75279db8, with nothing that can change it
  for: [what, evidence-1, proxy_of, upgradeable]
- id: owner-code
  bytecode: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  has: "74cefed34c01082480aa937a6d074499dd80373f"
  says: the owner's address is appended to the proxy code
  for: [what, evidence-1]
- id: owner
  call: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  fn: owner()(address)
  is: "0x74cefed34c01082480aa937a6d074499dd80373f"
  says: the account reports the address in its code as its owner
  for: [what, evidence-1]
- id: no-upgrade
  selector: "0x75279db879d57483f8194a466e35a49a1b61722d"
  fn: upgradeTo(address)
  absent: true
  says: the implementation has no upgradeTo
  for: [upgradeable]
- id: no-upgrade-call
  selector: "0x75279db879d57483f8194a466e35a49a1b61722d"
  fn: upgradeToAndCall(address,bytes)
  absent: true
  says: nor upgradeToAndCall
  for: [upgradeable]
- id: self-delegatecall
  bytecode: "0x75279db879d57483f8194a466e35a49a1b61722d"
  has: "6014602d5f303c5f5160601c3303612ea7575f5c612cc757907f00000000000000000000000075279db879d57483f8194a466e35a49a1b61722d"
  says: the owner-only multicall's one DELEGATECALL targets the implementation's own address, an immutable
  for: [upgradeable, notes]
- id: recover
  bytecode: "0x75279db879d57483f8194a466e35a49a1b61722d"
  has: "61095c60e082613004565b519020610967613117565b9060405190602082019261190160f01b84526022830152604282015260428152610992606282613004565b5190209203610b77576020810135906040810135881a6fa2a8918ca85bafe22016d0b997e4df60600160ff1b0383118015610b95575b610b865792889260809260209560405193845286840152356040830152606082015282805260015afa156102f6"
  says: the relayed entry builds the EIP-712 digest and calls ecrecover in one straight-line block, with no code-size test on the way
  for: [what, evidence-2]
- id: ecdsa
  bytecode: "0x75279db879d57483f8194a466e35a49a1b61722d"
  has: "a2a8918ca85bafe22016d0b997e4df60"
  says: the relayed entry carries OpenZeppelin's ECDSA s bound
  for: [what, evidence-2]
- id: signer-compare
  bytecode: "0x75279db879d57483f8194a466e35a49a1b61722d"
  has: "fa156102f6578451906001600160a01b038216908115610b77576014602d88303c865160601c8203610ac357"
  says: after ecrecover a zero signer is refused; the signer is compared with the owner address in the account's code, else the delegate branch
  for: [what, evidence-2]
- id: delegate-branch
  bytecode: "0x75279db879d57483f8194a466e35a49a1b61722d"
  has: "5b968187526001602052604087209788549060ff8260981c1615908115610b6057"
  says: the delegate branch reads the signer's record in the mapping at slot 1 and refuses an inactive one
  for: [what, evidence-2, notes]
- id: no-1271
  bytecode: "0x75279db879d57483f8194a466e35a49a1b61722d"
  has: "1626ba7e"
  absent: true
  says: the implementation never asks an account for an ERC-1271 signature
  for: [what, evidence-2]
- id: no-1271-shl
  bytecode: "0x75279db879d57483f8194a466e35a49a1b61722d"
  has: "630b135d3f60e11b"
  absent: true
  says: nor builds that selector by a shift
  for: [what, evidence-2]
- id: no-1271-old
  bytecode: "0x75279db879d57483f8194a466e35a49a1b61722d"
  has: "20c13b0b"
  absent: true
  says: nor carries the older ERC-1271 selector
  for: [what, evidence-2]
- id: signed-runs-batch
  bytecode: "0x75279db879d57483f8194a466e35a49a1b61722d"
  has: "5b600160a01b17865d613d2a56"
  says: the relayed entry stores the signer as the actor and jumps to the batch code at 0x3d2a
  for: [what, evidence-3, justification, action]
- id: direct-runs-batch
  bytecode: "0x75279db879d57483f8194a466e35a49a1b61722d"
  has: "600160a01b3317855d33613d2a56"
  says: the direct batch entry 0x47cb2705 stores the caller as the actor and jumps to the same batch code
  for: [what, evidence-3, justification, action]
- id: stranger-signature
  call: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  data: "0xe194c32e000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000007fffffffffffffff00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000101000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041f5e5ac73e901121dc46e35485dadf2273d75aa201258ecb3be31f64127b3846923309f9481d9be7c6ff21499f014afaa54e39b18cdf106cc9a824f1bfbf114391b00000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0xd14eae88"
  says: a well-formed batch signed by an unregistered key passes the lock, deadline and signature checks and is refused BadGeneration
  for: [evidence-3, notes]
- id: paused
  call: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  fn: paused()(bool)
  is: false
  says: the account is not paused
  for: [notes]
- id: owner-signed-nonce
  call: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  fn: signedNonce(address)(uint256)
  args: ["0x74cefed34c01082480aa937a6d074499dd80373f"]
  is: 0
  says: the owner's signed-batch nonce is 0
  for: [notes]
- id: pause-owner-only
  call: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  fn: setPaused(bool)()
  args: [true]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x30cd7471"
  says: another caller is refused NotOwner when it tries to pause
  for: [notes]
- id: direct-owner
  call: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0x74cefed34c01082480aa937a6d074499dd80373f"
  reverts_with: "0xc7e13a01"
  says: the owner's direct place passes the caller check and stops later, on the tick (TickOutOfRange)
  for: [justification, notes]
- id: direct-delegate
  call: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0xddd644dd681656207c8f39361c775220d1f0e35d"
  reverts_with: "0xc7e13a01"
  says: the delegate 0xddd644dd also passes place's caller check
  for: [notes]
- id: delegate-record
  call: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  data: "0x8d22ea2a000000000000000000000000ddd644dd681656207c8f39361c775220d1f0e35d"
  is: "0x000000000000000000000000000000000000000000000000000000006b2007ab0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000003f000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001"
  says: delegateOf returns a non-empty record for 0xddd644dd
  for: [notes]
- id: direct-other
  call: "0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xea8e4eb5"
  says: another caller is refused NotAuthorized
  for: [notes]
- id: owner-code-check
  code: "0x74cefed34c01082480aa937a6d074499dd80373f"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: The owner 0x74cefed3 is an EIP-7702 delegation to 0x63c0c19a, which EIP-8151 exempts; nothing breaks for it today.
  for: [notes]
- id: owner-nonce
  nonce: "0x74cefed34c01082480aa937a6d074499dd80373f"
  is: 14
  says: the owner's nonce is 14
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what, notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Relayed batch 0xe194c32e is ECDSA-only (no 1271 selectors) and jumps to batch code 0x3d2a like direct 0x47cb2705 with caller as actor; owner place passes; path live, unpaused"
  claims: "c0791e16996d750fc623c9d23b7b6ce7bcfb5ab16de1e7e5bcfb74aea9d86476"
related: []
---

## What happens

This order-book account is a clone with its owner's address in its code. The owner or a delegate runs batches of operations by direct call, or through a relayer with an ECDSA signature. If the owner's account takes real code, the batches it signs stop; its direct calls still work.

## Evidence

- [The account](https://etherscan.io/address/0x3f2cbfa9e8b4bd4e8283c2a8860d181dae737f92#code) is a 65-byte clone of 0x75279db8 with its owner's address appended to the code.
- [The implementation](https://etherscan.io/address/0x75279db879d57483f8194a466e35a49a1b61722d#code) accepts a relayed batch only with an ECDSA signature from the owner or a delegate; it never asks for an ERC-1271 signature.
- [The implementation](https://etherscan.io/address/0x75279db879d57483f8194a466e35a49a1b61722d#code) runs a direct batch call through the same code, acting for the caller; a batch signed by an unregistered key is refused.

## Reviewer notes

### Mechanism

The 45-byte EIP-1167 proxy delegatecalls 0x75279db8 and carries the owner's 20-byte address after it. The relayed entry 0xe194c32e (kind, ops, generation, deadline, nonce, 65-byte signature) checks a transient lock, a non-empty batch and the deadline, builds the EIP-712 digest, recovers the signer with ecrecover (pc 0x9f1) and compares it with the owner address it copies from its own code (EXTCODECOPY at pc 0xa11). Any other signer goes to the delegate mapping at slot 1 (pc 0xac3), which needs an active record and its generation; each signer has a nonce. The entry then stores the signer as the actor and jumps to the batch code at 0x3d2a. The direct entry 0x47cb2705 (kind, ops) stores the caller as the actor and jumps to the same code. No path checks the signer's code size or calls ERC-1271. place accepts a delegate as caller too, not only the owner.

### Checks

- Header facts at block 26,590,000; row 488 of the post-snapshot proxy rows (#524), family 0xb7713e51, one of the accounts that run this code.
- The runtime is 65 bytes: the EIP-1167 proxy plus the owner address; owner() returns that address. The scaffold's proxy read missed the clone because of the appended bytes; proxy_of and upgradeable come from the clone check and the implementation, which has no upgrade selector and whose one DELEGATECALL is an owner-only multicall into its own address.
- The signed path is live: paused() is false and only the owner can pause; a well-formed batch signed by an unregistered key reaches the signer check and is refused BadGeneration. signedNonce(owner) is 0. An eth_call with the account's code rewritten to name a test key showed that key's signed batch pass the owner, generation and nonce checks and reach the batch code.
- The delegate 0xddd644dd has a record and passes place's caller check like the owner; 0xdead is refused NotAuthorized.
- The owner 0x74cefed3 is an EIP-7702 delegation to 0x63c0c19a, which EIP-8151 exempts; nothing breaks for it today. Its nonce is 14.
- Sourcify/Blockscout: neither the account nor 0x75279db8 is verified.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the relayed entry runs a batch whose direct twin is 0x47cb2705, not only place and take, and place also admits delegates; title, justification, action, What happens and Evidence reworded to match; proxy_of and upgradeable set from checks; signer-compare, delegate, same-code, unregistered-key, pause, nonce and 20c13b0b checks added; the signed path is stated live; EXTCODECOPY pc corrected to 0xa11.
