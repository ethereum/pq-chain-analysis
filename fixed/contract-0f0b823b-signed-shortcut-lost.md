---
id: contract-0f0b823b-signed-shortcut-lost
format: 2
title: Order book account loses relayed orders if its owner migrates
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the owner's account takes real code; place and take stay open to it by direct call.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34#code
  proxy_of:
  copies: 1
  family:
  upgradeable:
  admin: "0x66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Place and take orders by direct call once the owner's account takes real code; the relayed signed path stops.
evidence_level: bytecode
checks:
- id: clone
  bytecode: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  has: "73130127cef7f3c625bf1696e4a8ed971e8a32346f5af43d82803e903d91602b57fd5bf3"
  says: the runtime is an EIP-1167 proxy that delegatecalls 0x130127ce
  for: [what, evidence-1]
- id: owner-code
  bytecode: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  has: "66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
  says: the owner's address is appended to the proxy code
  for: [what, evidence-1]
- id: owner
  call: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  fn: owner()(address)
  is: "0x66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
  says: the account reports the address in its code as its owner
  for: [what, evidence-1]
- id: recover
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "610800606282612e71565b51902092036109e5576020810135906040810135881a6fa2a8918ca85bafe22016d0b997e4df60600160ff1b0383118015610a0e575b6109ff5792889260809260209560405193845286840152356040830152606082015282805260015afa156109f45784"
  says: the relayed entry builds the digest and calls ecrecover in one straight-line block, with no code-size test on the way
  for: [what, evidence-1]
- id: ecdsa
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "a2a8918ca85bafe22016d0b997e4df60"
  says: the relayed entry carries OpenZeppelin's ECDSA s bound
  for: [what, evidence-1]
- id: immutable-arg
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "6014602d88303c"
  says: the recovered address is compared with 20 bytes read at offset 45 of the account's own code
  for: [what, evidence-2]
- id: no-1271
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "1626ba7e"
  absent: true
  says: the implementation never asks an account for an ERC-1271 signature
  for: [what]
- id: no-1271-shl
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "630b135d3f60e11b"
  absent: true
  says: nor builds that selector by a shift
  for: [what]
- id: direct-owner
  call: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0x66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
  reverts_with: "0xc7e13a01"
  says: the owner's direct place passes the caller check and stops later, on the order
  for: [justification, action, evidence-2]
- id: direct-other
  call: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xea8e4eb5"
  says: another caller is refused NotAuthorized
  for: [justification, action]
- id: take-owner
  call: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  fn: take(uint256,bytes,uint256)()
  args: [1, "0x00", 1]
  from: "0x66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
  reverts_with: "0xc459d23f"
  says: the owner's direct take passes the caller check and stops on the order size (ZeroSize)
  for: [what, justification, action]
- id: take-other
  call: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  fn: take(uint256,bytes,uint256)()
  args: [1, "0x00", 1]
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0xea8e4eb5"
  says: the same take from another caller is refused NotAuthorized
  for: [what, justification]
- id: owner-code-check
  code: "0x66e741b5e4d10ff2835163c1cdf1a9ff1f226885"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: The owner 0x66e741b5 is an EIP-7702 delegation to 0x63c0c19a, which EIP-8151 exempts; nothing breaks for it today.
  for: [notes]
- id: batch-sel
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "6347cb2705"
  says: the implementation dispatches 0x47cb2705, a direct batch entry
  for: [notes]
- id: batch-direct
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "600160a01b3317855d336135e956"
  says: the direct batch entry runs the order interpreter (0x35e9) for msg.sender, with no signature
  for: [justification, action, notes]
- id: batch-relayed
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "600160a01b17865d6135e9"
  says: the relayed entry runs the same interpreter after the signature and nonce checks
  for: [justification, action, notes]
- id: auth-owner
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "60601c83146137cf57"
  says: the shared caller check returns at once for the owner in the code; only delegates meet the pause, expiry and permission tests
  for: [what, notes]
- id: not-paused
  call: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  fn: paused()(bool)
  is: false
  says: the account is not paused at the block
  for: [what, notes]
- id: slot0
  storage: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  slot: 0
  is: 1
  says: slot 0 holds one delegate, no pause flag and the owner's signed nonce 0
  for: [what, notes]
- id: delegate
  storage: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  slot: 2
  is: "0x73b3abdcf98adbbd2677124d1386e56ec7f9e35f"
  says: the one delegate is 0x73b3abdc
  for: [notes]
- id: delegate-record
  storage: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  slot: "0xa51abbe0daeec5fce8285823405a5a15d982ad0158cbb571cafd4b9a561c3b32"
  is: "0x0000000000000000000000010100000f0000000000000001ffffffffffffffff"
  says: the delegate's record at the block (active flag, permissions, expiry in the low 64 bits)
  for: [notes]
- id: book-error
  bytecode: "0xbf3efe1aa92780ec24223cd0f1e9bacd528f878e"
  has: "7fc7e13a01"
  says: the revert 0xc7e13a01 of the owner's direct place comes from the order book the account calls
  for: [notes]
- id: book-error-not-account
  bytecode: "0x130127cef7f3c625bf1696e4a8ed971e8a32346f"
  has: "c7e13a01"
  absent: true
  says: the account's own code has no such revert
  for: [notes]
- id: delegate-code
  code: "0x73b3abdcf98adbbd2677124d1386e56ec7f9e35f"
  is: contract
  bytes: 65
  says: the delegate is a 65-byte contract, so it cannot sign; it acts by direct call
  for: [notes]
- id: delegate-direct
  call: "0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34"
  fn: place(uint256,uint256)()
  args: [1, 0]
  from: "0x73b3abdcf98adbbd2677124d1386e56ec7f9e35f"
  reverts_with: "0xc7e13a01"
  says: the delegate's direct place passes the caller check and stops in the book, as the owner's does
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
  note: "tools/verify_card.py, another model, from --prepare: relayed entry 0xe194c32e recovers and compares with owner in clone code, no 1271 (recover, immutable-arg, no-1271); owner's direct place/batch pass; not paused, path stated live"
  claims: "69d74d932c99317ad2be297769e2fe405c5fb387ef00fbcd51bc1495afdc7d1c"
related: []
---

## What happens

This order-book account is a clone with its owner's address in its code. The owner, or a delegate it permits, places and takes orders by direct call or by an ECDSA signature a relayer submits; that path is live. If the owner's account takes real code, its signed orders stop; direct calls stay open.

## Evidence

- [The account](https://etherscan.io/address/0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34#code) is a 65-byte clone of 0x130127ce with its owner's address appended to the code.
- [place](https://etherscan.io/address/0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34#writeContract) from the owner passes its caller check; another caller is refused NotAuthorized.

## Reviewer notes

### Mechanism

The account's 45-byte EIP-1167 proxy delegatecalls 0x130127ce and appends the owner's 20-byte address. place (0x12789b5b), take (0x25e898a2), amend (0x31c480a1) and the batch entry 0x47cb2705 act for msg.sender through one caller check (pc 0x38de): the owner passes at once; a delegate must be active, unpaused, unexpired and permitted. The relayed entry 0xe194c32e checks its deadline, rebuilds the EIP-712 digest, recovers the signer with ecrecover (pc 0x85f) and compares it with the owner read from its own code (EXTCODECOPY at pc 0x87f); a delegate the owner registered is accepted with a per-signer nonce (pc 0x931). It then runs the same order interpreter (pc 0x35e9) as the batch entry. No path checks the signer's code size or calls ERC-1271.

### Checks

- Header facts at block 26,590,000; row 451 of the post-snapshot proxy rows (#524), family 0x8e752ba5, one of the accounts that run this code.
- The runtime is 65 bytes: the EIP-1167 proxy plus the owner address appended; owner() returns that address.
- The relayed entry and the batch entry are unnamed; place, take, amend, claim, withdraw, delegateOf and revokeDelegate are named.
- The owner 0x66e741b5 is an EIP-7702 delegation to 0x63c0c19a, which EIP-8151 exempts; nothing breaks for it today.
- Signed path state: live. paused() is false, and setPaused (owner only) flags only delegates; slot 0 holds the owner's signed nonce 0. The relayed entry's own guards are the deadline the signer sets, the nonce and a reentrancy lock. The owner's direct place reaches the order book 0xbf3efe1a (its revert 0xc7e13a01 is the book's); the book's checks apply to direct and signed orders alike.
- The one delegate, 0x73b3abdc, is a 65-byte contract: it cannot sign, so the relayed path is the owner's alone; the delegate's direct place passes the caller check.
- eth_getCode at block 26,590,000: 65 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty. The scaffold's EIP-1167 test does not match this 65-byte form, so proxy_of and upgradeable are left empty; the implementation address is fixed in the code, and the implementation has no DELEGATECALL.
- Sourcify/Blockscout for 0x0f0b823b5c3a6254099c5f8acf82ecf4b8f0db34: not verified
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: judged from the runtime bytecode at block 26,590,000 (task #561).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): place, take and amend also accept an active delegate, not only the owner; added the direct batch entry that runs the same orders, the path state (not paused, nonce 0) and the delegate's state; corrected the EXTCODECOPY pc and the scaffold's clone note.
