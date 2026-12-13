---
id: contract-e80f64d0-rotate-signer-before-migrating
format: 2
title: Position contract stops working if its owner's account takes code
status: confirmed
severity: INFORMATIONAL
justification: Every operation needs the owner's ECDSA signature; the owner can rotate its key only by such a signed operation.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xe80f64d0668992c821991181e0a2df26680688b4"
  name:
  project:
  label:
  code: bytecode
  code_url: https://etherscan.io/address/0xe80f64d0668992c821991181e0a2df26680688b4#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x70062d6d4dcf61fe428c86202dbc5827b8445034"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Rotate the owner key, by an operation the owner signs, before the owner's account takes real code.
evidence_level: bytecode
checks:
- id: ecrecover
  bytecode: "0xe80f64d0668992c821991181e0a2df26680688b4"
  has: 60015afa15610599575f5173ffffffffffffffffffffffffffffffffffffffff805f5416911614
  says: the code calls the ecrecover precompile and compares the recovered address with storage slot 0
  for: [what, evidence-1, notes]
- id: pq-key
  call: "0xe80f64d0668992c821991181e0a2df26680688b4"
  data: "0xd8aa95b8"
  is: "0x000000000000000000000000bb6a93f74e72556d12444fa330538c55ff76f5e4"
  says: a key (pqKey) is stored at the block
  for: [what, evidence-2]
- id: key-hash
  call: "0xe80f64d0668992c821991181e0a2df26680688b4"
  fn: pqKeyHash()(bytes32)
  is: "0x143f45ad51a80a3d1a2a915a81ee1e0143f88700a85d8b2b920da01babb22b72"
  says: the key's hash is set at the block
  for: [what, evidence-2]
- id: verifier
  call: "0xe80f64d0668992c821991181e0a2df26680688b4"
  fn: verifier()(address)
  is: "0x3da6f4c5d9f9f9e462b679988604c8642747a7c2"
  says: a verifier contract address is stored at the block
  for: [what]
- id: used
  call: "0xe80f64d0668992c821991181e0a2df26680688b4"
  fn: nonce()(uint256)
  is: "0x0000000000000000000000000000000000000000000000000000000000000003"
  says: the replay nonce reads 3, so the signed flow has run
  for: [what, evidence-2]
- id: sweep
  ref: https://github.com/ethereum/pq-chain-analysis/blob/c195e945cb142b34eb671c9b87dadddad77c5ff3/review/sweeps/post-snapshot-rows.tsv#L442
  says: the post-snapshot bytecode sweep found this account comparing an ecrecover result with a stored address
  for: [what]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
- id: eth-sign
  bytecode: "0xe80f64d0668992c821991181e0a2df26680688b4"
  has: 7f19457468657265756d205369676e6564204d6573736167653a0a333200000000
  says: the signed digest carries the Ethereum signed-message prefix before recovery
  for: [notes]
- id: owner-slot
  storage: "0xe80f64d0668992c821991181e0a2df26680688b4"
  slot: "0x0"
  is: "0x00000000000000000000000070062d6d4dcf61fe428c86202dbc5827b8445034"
  says: storage slot 0, which the recovered address must equal, holds the owner
  for: [what, evidence-2, notes]
- id: owner
  call: "0xe80f64d0668992c821991181e0a2df26680688b4"
  fn: owner()(address)
  is: "0x70062d6d4dcf61fe428c86202dbc5827b8445034"
  says: owner() returns the same slot 0
  for: [what, evidence-2]
- id: owner-code
  code: "0x70062d6d4dcf61fe428c86202dbc5827b8445034"
  is: empty
  says: the owner is a plain key today, so it still signs
  for: [what, justification]
- id: sig-required
  bytecode: "0xe80f64d0668992c821991181e0a2df26680688b4"
  has: 7fefd772cc000000000000000000000000000000000000000000000000000000005f5260045ffd
  says: the operation entry reverts with this error when the owner's signature does not check
  for: [justification, action, notes]
sources:
- who: "skylenet:T-01a25f62-501b-7426-8751-299c03618695 (Claude)"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
reviews:
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers an eth_sign digest and compares with slot 0, the owner (checks ecrecover, owner-slot); the entry reverts 0xefd772cc otherwise; owner plain key"
  claims: "3d51b4fcb04d73bb84f42f61c183cd4dc059fd4b4973d6ecfab78f858d80ba53"
- who: "casparschwa:T-01a262bb-b3d0-77d0-994e-34ffee468924, Claude (Anthropic)"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode recovers an eth_sign digest and compares with slot 0, the owner (checks ecrecover, owner-slot); the entry reverts 0xefd772cc otherwise; owner plain key"
  claims: "bee6f84c2efc969132e52ac62a0e6257d5671fa07fabb4943287d62a8517e41f"
related: []
---

## What happens

An unverified USDC position contract runs every operation (payments, adapter deposits, key changes) only with a signature that must recover to its stored owner, a plain key; it also checks a second key through a verifier. If the owner's account takes real code, no operation runs again.

## Evidence

- The [code](https://etherscan.io/address/0xe80f64d0668992c821991181e0a2df26680688b4#code) recovers a signed-message digest with the ecrecover precompile and compares it with storage slot 0, reverting the operation otherwise.
- Slot 0 and `owner()` read 0x70062d6d…5034, a plain key, and `nonce()` reads 3 at block 26,590,000 ([the account](https://etherscan.io/address/0xe80f64d0668992c821991181e0a2df26680688b4)).

## Reviewer notes

### Mechanism

The dispatcher has ten selectors and a receive path; every selector but 0x95bff582 is a view (asset, adapter, verifier, TYPEHASH, owner, nonce, pqKey, pqKeyHash, MAX_NATIVE). 0x95bff582 takes a reentrancy lock (slot 4), checks the nonce (slot 3), then calls the routine at pc 0x1152: a 65-byte signature over the EIP-712 digest with the signed-message prefix, recovered by the precompile and compared with slot 0 (pc 0x1217-0x123d). On failure it reverts 0xefd772cc (pc 0xc04). Only after that does it check the stored key and its code hash (slots 1 and 2) and the verifier, then run the operation: a native send, an adapter call, or a key change that writes slots 0 to 2 (pc 0x9a6-0x9fe), the only writes to slot 0. No function checks the caller, so the owner has no direct-call path, and it changes its key only through an operation it signs.

### Checks

- eth_getCode at block 26,590,000: 4,929 bytes, no EIP-7702 designator, not a proxy; no verified source on Sourcify or Blockscout; selectors decoded by disassembly.
- Slots 0 to 4 read the owner, pqKey (a 20,545-byte contract), pqKeyHash, nonce 3 and the unlocked reentrancy flag; the owner's code is empty.
- value at block 26,590,000: 0.00 ETH + 0 priced tokens = $0

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from bytecode and calls (task #536, rows 421 to 500).
- 2026-12-11: the recover site re-read from bytecode (the first check matched a balanceOf call); every operation needs the owner's signature; confirmed (task #1554).
