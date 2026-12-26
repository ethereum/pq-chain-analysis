---
id: contract-10ca9ee7-fixed-signer
format: 2
title: 'Fixed owner key: if it takes code, anyone could pass with a junk signature'
status: candidate
severity: INFORMATIONAL
justification: Breaks only if the owner key takes code; it cannot vouch in a stranger's transaction, so a junk signature
  would pass.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  code: bytecode
  code_url: https://etherscan.io/address/0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: Retire this contract before the account of its owner key takes real code; an EIP-7702 delegation is safe.
evidence_level: bytecode
checks:
- id: owner
  call: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  fn: owner()(address)
  is: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: owner() returns 0x3ef438c34ce51a697a24247fe033c4562c94f0fd
  for:
  - action
  - evidence-1
  - whose
- id: owner-sig
  storage: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  slot: '0x0'
  is: '0x1b'
  says: slot 0 holds 27, a signature's v value
  for:
  - evidence-1
  - what
- id: owner-derive
  bytecode: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  has: 7fa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f14
  says: the code holds the 32-byte constant 0xa2538e6a…7f14 after a PUSH32
  for:
  - action
  - justification
  - what
- id: owner-slots
  bytecode: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  has: 61105c600261102456
  says: the code holds the bytes that push 2 and jump to the storage-read routine at 0x1024
  for:
  - what
- id: zeroed
  bytecode: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  has: 838052039060015afa
  says: the code holds DUP4 DUP1 MSTORE SUB SWAP1 PUSH1 0x01 GAS STATICCALL, a store before a staticcall to address
    1 with all remaining gas
  for:
  - evidence-2
  - justification
  - notes
  - what
- id: cmp-sweep
  bytecode: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  has: 610f57610f51610f4c61103156
  says: the code holds the jump sequence at 0x0f3e that calls the routine at 0x1031, the code of owner()
  for:
  - what
- id: cmp-calls
  bytecode: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  has: 61125761125161124c61103156
  says: the code holds the jump sequence at 0x123e that calls the routine at 0x1031, the code of owner()
  for:
  - what
- id: sweep
  bytecode: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  has: 5f80610968611031565b6109713061074456
  says: the code holds the bytes that call the routine at 0x1031, the code of owner(), and then read ADDRESS
  for:
  - what
  - whose
- id: void-today
  call: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  data: '0x56c91c6f00000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000001111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x5cd5d233'
  says: a call with v = 0, a signature that recovers nothing, reverts with BadSignature
  for:
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  is: empty
  says: the owner account has no code
  for:
  - action
  - what
- id: owner-used
  nonce: '0x3ef438c34ce51a697a24247fe033c4562c94f0fd'
  min: 3700
  says: the owner account has sent at least 3,700 transactions
  for:
  - action
- id: no-proxy
  storage: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - notes
- id: no-upgrade
  selector: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - notes
- id: no-pause
  selector: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  fn: paused()(bool)
  absent: true
  says: the code has no paused() function
  for:
  - what
- id: precompile
  call: '0x0000000000000000000000000000000000000001'
  data: '0xa2538e6a0dc944c66603cabd3f5cd3d42a9170bb528ae299f9460e8b43fb7f14000000000000000000000000000000000000000000000000000000000000001b39b6f361754d21125ba1e79b7208ba9f33caf42d6575262b324eaba21cf463f94f1b0fc51d06a7e9465be1161365b91e54a63bdec344e00951b1bb4b775439b7'
  is: '0x0000000000000000000000003ef438c34ce51a697a24247fe033c4562c94f0fd'
  says: the precompile, given the fixed hash, v (slot 0), r (slot 2) and s (slot 1), returns 0x3ef438c34ce51a697a24247fe033c4562c94f0fd
  for:
  - evidence-1
- id: sweep-send
  bytecode: '0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e'
  has: 5f80610968611031565b61097130610744565b3161097a6100b7565b908161098581610857565b03925af1
  says: the sweep calls the owner() routine at 0x1031 and CALLs it with the contract's whole ETH balance
  for:
  - what
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-10ca9ee7, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: checks: the says of owner-derive, owner-slots, zeroed, cmp-sweep, cmp-calls and sweep state behaviour
    (owner() recovers the hash, memory word 0 is zeroed, a comparison with owner()) that a byte-sequence read does
    not show; they should name only the bytes, and evidence-1 should rest on a call to precompile 0x0000000000000000000000000000000000000001
    with the fixed hash, v = slot 0, r = slot 2, s = slot 1, which returns the owner (the card was edited after
    this answer)'
- who: reader-104, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to fixed-signer (PQ-17), INFORMATIONAL candidate on bytecode: owner() recovers a stored signature
    that nothing can replace; if the owner''s account takes code, the checks pass for anyone (funds-loss). Refuter''s
    one objection (checks'' says) was fixed by the author.'
- who: "reader-104"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check; the signature path and the stated direct alternative hold. A migration notice at INFORMATIONAL."
  claims: "5140ceeaf91a92dbd8e8b08922c98e4123cbef6a131e73c1a32d8c4e43c0f911"
- who: "casparschwa:T-01a26d95-1c32-75d0-b6c0-99ee58636d99, Claude"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check passes at the block: owner() recovers a fixed digest from a stored signature with all remaining gas, the recovery output is zeroed so an empty answer reads as the zero address, no function rewrites the stored signature, and the override checks show a junk signature passing once owner() reads zero. Under the amended text this is the third-party case AGENTS.md names (a contract that reads an empty answer as its unset owner): the stranger who sends gains, and the owner's code cannot run first in that transaction to vouch."
  claims: "4b4b87663f1e5b55372af2de0a9ec9abb17107447b48cad2f069bf3397aed1f5"
- who: "CPerezz:census-01a28342-StampA, Claude"
  date: 2026-12-26
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Junk signature passes once owner() reads zero (override read at 0x1936d57 accepted v=0; control reverts BadSignature); sweep-send pays only owner(), so the key holder loses; a stranger sends."
  claims: "897c038e7e498394b779bdd3fc35a27e9cafbe3c7705297af56158a1f6801aff"
related: []
---

## What happens

It makes calls, or sends its ETH to its owner, on a signature that recovers the owner, itself recovered from a stored signature. If the owner takes code, the stored signature recovers nothing and cannot vouch in a stranger's transaction, so a junk signature would pass. The ETH is the owner's own.

## Evidence

- The [code](https://etherscan.io/address/0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e#code) recovers its owner, 0x3ef438c34ce51a697a24247fe033c4562c94f0fd, from a signature it stores.
- Its [code](https://etherscan.io/address/0x10ca9ee7ad26a2963e87cb4c6d236bfb06152e1e#code) reads an empty recovery as the zero address; today a signature that recovers nothing is refused.

## Reviewer notes

### Mechanism

owner() (0x8da5cb5b) recovers the fixed hash 0xa2538e6a...7f14 with v, r, s read from slots 0, 1 and 2; the only SSTORE in the code writes the used-nonce map (slot 3), so nothing replaces that signature. Function 0x56c91c6f(r, s, v, nonce, executor) requires caller == executor, marks the nonce used, hashes this address, the chain id and its arguments as an eth_sign message, recovers it and requires the result to equal owner(), else BadSignature (0x5cd5d233); it then sends the whole ETH balance to owner(). The fallback, given at least 0x75 bytes (r, s, v, nonce, executor) and a valid signature over this address, the chain id and the packed call list, runs each listed call from this contract; otherwise it only logs the ETH received. Each recovery zeroes memory word 0 before the staticcall to the precompile and reads it after, so an empty answer is the zero address. Under EIP-8151 an owner with real code makes owner() read zero, which a junk signature also recovers; the vouch would not help, as a stranger's transaction runs no owner code and the stranger would gain. Recoveries get all gas, so 5,900 gas cold would stop nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size branch: the code has no isValidSignature call; the comparison is with owner() only.
- Ruled out: a direct path for the owner: no function acts on msg.sender alone; both paths need the owner's signature.
- Ruled out: a proxy or an upgrade: the EIP-1967 implementation slot is empty and the code has no upgradeTo.
- Ruled out: a gas amount fixed in the code: every recovery passes all remaining gas (GAS before STATICCALL).
- Ruled out: the claim that a void signature passes once owner() is zero: an eth_call at the block with slot 0 overridden to 0 (so owner() returns the zero address) accepted 0x56c91c6f with v = 0 from an arbitrary caller; without the override it reverts with BadSignature.

### Questions

- When was this address last called? The 90-day count is zero, and its last use before that is not read.
- Does it hold unpriced tokens, or token approvals that calls from it could spend? Only ETH and priced tokens were read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: kept under the amended EIP-8151.
- 2026-12-26: #5535: Part B: the ETH paid out is the owner's own; INFORMATIONAL, funds-loss and unfixed third-party stand.
