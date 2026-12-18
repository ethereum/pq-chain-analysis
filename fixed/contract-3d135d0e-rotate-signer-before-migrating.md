---
id: contract-3d135d0e-rotate-signer-before-migrating
format: 2
title: "The account's ERC-1271 signatures stop when its owner's account takes code"
status: confirmed
severity: "INFORMATIONAL"
justification: "Breaks only if the owner's account takes real code; the owner can hand ownership to another key."
category: "migration-notice"
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0x3d135d0e71daa45ebcac088d73e5880a9b419533#code
  proxy_of:
  copies: 1
  family: "0x21445beeb4719004c6becb39c585cba9db31037fefd5161e573b20469bea66cc"
  upgradeable: "no"
  admin: "0x8d33d13d6fa4d16338d17850f3884442442dce36"
value:
  usd: 0
  whose: operator
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "The owner moves ownership to another key with transferOwnership before its account takes real code."
evidence_level: "bytecode"
checks:
- id: erc1271
  bytecode: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  has: "6001546001600160a01b031614"
  says: isValidSignature requires the recovered signer to equal the address stored in slot 1
  for: [what, evidence-1]
- id: recover
  bytecode: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  has: "7fffffffffffffffffffffffffffffff5d576e7357a4501ddfe92f46681b20a0"
  says: the code recovers signatures with the OpenZeppelin ECDSA path (the low-s bound)
  for: [what, evidence-1]
- id: owner-slot
  storage: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  slot: "0x1"
  is: "0x0000000000000000000000008d33d13d6fa4d16338d17850f3884442442dce36"
  says: slot 1 holds 0x8d33d13d at the block
  for: [what, evidence-1]
- id: owner
  call: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  fn: owner()(address)
  is: "0x8d33d13d6fa4d16338d17850f3884442442dce36"
  says: owner() returns the same address, so the key isValidSignature trusts is the owner's
  for: [what, evidence-1, whose]
- id: other-key-refused
  call: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  data: "0x1626ba7e111111111111111111111111111111111111111111111111111111111111111100000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000"
  is: "0xffffffff00000000000000000000000000000000000000000000000000000000"
  says: a well-formed 65-byte low-s signature by another key (private key 1) over 0x11..11 is refused with 0xffffffff
  for: [what]
- id: owner-plain
  code: "0x8d33d13d6fa4d16338d17850f3884442442dce36"
  is: empty
  says: the owner is a plain account today, so its key still recovers
  for: [justification]
- id: owner-live
  nonce: "0x8d33d13d6fa4d16338d17850f3884442442dce36"
  min: 1
  says: the owner's key has sent transactions, so it is live
  for: [justification, action]
- id: transfer-by-owner
  call: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x8d33d13d6fa4d16338d17850f3884442442dce36"
  is: "0x"
  says: the owner can call transferOwnership by a direct call
  for: [justification, action]
- id: transfer-by-outsider
  call: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  data: "0xf2fde38b000000000000000000000000000000000000000000000000000000000000beef"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x82b42900"
  says: anyone else is refused (Unauthorized)
  for: [action, evidence-1]
- id: accept
  selector: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  fn: acceptOwnership()
  says: the new owner completes the transfer with acceptOwnership
  for: [action]
- id: executor
  call: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  fn: executor()(address)
  is: "0xae07f05510bc8660d3e3e87fec0ac8dd1850bfb3"
  says: the executor is a different address (slot 0), which isValidSignature does not read
  for: [notes]
- id: set-executor-slot0
  bytecode: "0x3d135d0e71daa45ebcac088d73e5880a9b419533"
  has: "6001600160a01b031916175f5500"
  says: setExecutor ends by writing slot 0, not slot 1
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature requires ecrecover to equal slot 1 (owner 0x8d33d13d, plain EOA); other key refused; only owner can transferOwnership, accepted by acceptOwnership; no ERC-1271 out"
  claims: "128e85bcf2662b693858b5f0d2cb49220875111521820cefc80484ee476a5d7e"
related: []
---

## What happens

This account answers ERC-1271 by recovering an ECDSA signature and requiring it to come from its owner. If the owner's account takes real code, every signature check fails until ownership moves to another key, which the owner can still do by a direct call.

## Evidence

- [The account](https://etherscan.io/address/0x3d135d0e71daa45ebcac088d73e5880a9b419533#code) compares the recovered signer with its owner (slot 1); only the owner can transfer ownership.

## Reviewer notes

### Mechanism

Unverified code, read from its disassembly. isValidSignature (0x1626ba7e) returns 0xffffffff while a transient lock is set; otherwise it takes a 65-byte or 64-byte (compact) signature, applies the OpenZeppelin low-s bound, calls the ecrecover precompile, and returns 0x1626ba7e only when the recovered address is non-zero and equals slot 1. owner() reads slot 1 (0x8d33d13d…, a plain account with nonce 160). No ERC-1271 call goes out on this path. transferOwnership (0xf2fde38b) requires the caller to be slot 1 and no lock, and writes pendingOwner (slot 2); acceptOwnership (0x79ba5097) requires the caller to be pendingOwner and moves it to slot 1. Both check msg.sender only, so the owner can rotate before or after migrating, and a new owner with an EIP-7702 delegation still recovers. The executor (slot 0, 0xae07f055…, a contract) is set by setExecutor (0x1c3c0ea8), which is owner-only and requires code at the new executor; isValidSignature never reads it. The account also has execute, rescue, a Uniswap V3 swap callback, a Uniswap V4 unlockCallback and takerInteraction; it holds no ETH at the block.

### Checks

- Header facts at block 26,590,000; row 310 of the post-snapshot rows (#465 scan, #527 file, task #535), family `0x21445bee`, 1 address of the sweep runs this code.
- Read for the confirm: slots 0 to 2, owner(), executor(), pendingOwner() (zero); the disassembly of isValidSignature, setExecutor, transferOwnership and acceptOwnership; a refused signature by another key; transferOwnership from the owner (succeeds) and from 0x…dead (Unauthorized). Ruled out: an upgrade path (no DELEGATECALL in the code) and an ERC-1271 call to the owner.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the trusted key is the owner in slot 1, not the executor (slot 0, written by setExecutor); rewrote title, justification, action, body and checks around the owner and transferOwnership, set whose to operator, and added a well-formed probe that another key is refused.
