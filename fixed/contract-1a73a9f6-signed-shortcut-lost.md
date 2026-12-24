---
id: contract-1a73a9f6-signed-shortcut-lost
format: 2
title: Owner's signed user operations stop working once its account takes real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  code: bytecode
  code_url: https://etherscan.io/address/0x1a73a9f690bf7f37171b45c6e36a72a6484442bf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x825144fbac616a710d91ddc1d5a6aadde984eb09'
value:
  usd: 1
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the account directly once the owner takes real code, or send its signed operations from a wallet that vouches.
evidence_level: bytecode
checks:
- id: owner
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  fn: owner()(address)
  is: '0x825144fbac616a710d91ddc1d5a6aadde984eb09'
  says: the stored owner key is 0x8251...eb09
  for:
  - justification
  - what
- id: owner-eoa
  code: '0x825144fbac616a710d91ddc1d5a6aadde984eb09'
  is: empty
  says: the owner's account has no code at the block
  for:
  - what
- id: validate
  selector: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  fn: validateUserOp((address,uint256,bytes,bytes,bytes32,uint256,bytes32,bytes,bytes),bytes32,uint256)
  says: the code has the ERC-4337 v0.7 validateUserOp function
  for:
  - action
  - what
- id: entrypoint
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0x94430fa5'
  is: '0x0000000000000000000000000000000071727de22e5e9d8baf0edac6f37da032'
  says: the account names EntryPoint v0.7 as its entry point
  for:
  - what
- id: recover
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: 60015afa
  says: one call to the ecrecover precompile, address 1, with all gas (PUSH1 1, GAS, STATICCALL)
  for:
  - evidence-1
  - what
- id: owner-compare
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: 5b6004546001600160a01b03166001600160a01b03909116036104aa575f905b8061049257
  says: the recovered address is compared with slot 4 (the owner); equal gives 0, different gives 1
  for:
  - action
  - evidence-1
  - what
- id: no1271
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: 1626ba7e
  absent: true
  says: the code has no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  is: 460467274226813
  says: the account holds 0.000460467274226813 ETH
  for:
  - what
- id: withdraw
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: 5b346102ad575f3660031901126102ad575f80808060018060a01b03600454168033148015610639575b6105ee90610dfc56
  says: withdraw() sends the contract's balance to the owner (slot 4), callable by the owner or the EntryPoint
  for:
  - notes
- id: batch-owner
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0xc3a2ed42000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x825144fbac616a710d91ddc1d5a6aadde984eb09'
  says: executeBatch called straight from the owner's account succeeds
  is: 0x
  for:
  - action
  - evidence-2
  - justification
  - what
- id: batch-ep
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0xc3a2ed42000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  says: executeBatch called by the EntryPoint (the route of a user operation) succeeds
  is: 0x
  for:
  - evidence-2
  - justification
  - what
- id: batch-stranger
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0xc3a2ed42000000000000000000000000000000000000000000000000000000000000008000000000000000000000000000000000000000000000000000000000000000a000000000000000000000000000000000000000000000000000000000000000c000000000000000000000000000000000000000000000000000000000000000e00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  says: executeBatch called by any other account reverts with not owner
  reverts_with: not owner
  for:
  - evidence-2
  - justification
  - what
- id: relayer-owner
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0xecd8dc3a00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x825144fbac616a710d91ddc1d5a6aadde984eb09'
  says: setRelayer called straight from the owner's account succeeds
  is: 0x
  for:
  - action
  - justification
  - what
- id: relayer-stranger
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0xecd8dc3a00000000000000000000000000000000000000000000000000000000000000aa0000000000000000000000000000000000000000000000000000000000000001'
  from: '0x00000000000000000000000000000000000000aa'
  says: setRelayer called by any other account reverts with not owner
  reverts_with: not owner
  for:
  - notes
- id: withdraw-owner
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0x3ccfd60b'
  from: '0x825144fbac616a710d91ddc1d5a6aadde984eb09'
  says: withdraw called straight from the owner's account succeeds
  is: 0x
  for:
  - action
  - justification
  - what
- id: withdraw-stranger
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0x3ccfd60b'
  from: '0x00000000000000000000000000000000000000aa'
  says: withdraw called by any other account reverts with not owner
  reverts_with: not owner
  for:
  - notes
- id: transfer-owner
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0xf2fde38b000000000000000000000000825144fbac616a710d91ddc1d5a6aadde984eb09'
  from: '0x825144fbac616a710d91ddc1d5a6aadde984eb09'
  says: transferOwnership called straight from the owner's account succeeds
  is: 0x
  for:
  - action
  - justification
  - what
- id: transfer-stranger
  call: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  data: '0xf2fde38b00000000000000000000000000000000000000000000000000000000000000aa'
  from: '0x00000000000000000000000000000000000000aa'
  says: transferOwnership called by any other account reverts with not owner
  reverts_with: not owner
  for:
  - notes
- id: validate-sel
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: '19822f7c'
  says: the runtime code has the validateUserOp selector
  for:
  - what
  - notes
- id: amended
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: "ecRecover returns empty for rejected code unless the account's own code vouched in that transaction; 2,800 gas, plus 3,100 cold or 200 warm"
  for:
  - what
- id: entrypoint-used
  bytecode: '0x1a73a9f690bf7f37171b45c6e36a72a6484442bf'
  has: '71727de22e5e9d8baf0edac6f37da032'
  says: "the code names EntryPoint v0.7"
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
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-1a73a9f6, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-3, the reader who settled the row (also its author)
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Owner''s signed user operations stop working once its account takes real code. This account accepts
    user operations that its owner signs with ECDSA; the owner can also make the same calls directly. If the owner''s
    account takes real code, its signature stops validating and only direct calls remain; an EIP-7702 delegation
    keeps working. It holds 0.00046 ETH. Act on this account by direct calls from the owner once it takes real code;
    its signed user operations then INFORMATIONAL PQ-19 (candidate), moved from the old entry. Refuter agree. Reader
    (overnight rule): whose set to null (no check shows whose money it is).'
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "0b89117fff6c1a9ca04bb1b6b185ce0dc17604fd1c547669a53a881c6d910f2b"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the signer of the operation can send it to the account's entry point itself, which takes handleOps from a caller with code (handleops-open), so its wallet vouches first; no code here gates the bundler"
  claims: "633a4fffb87298edd2ca5fad4e00e5350360aa96c19b3f44670dbb0e0839ec3c"
related: []
---

## What happens

This account accepts user operations that its owner signs with ECDSA; the owner can also make the same calls directly. It holds 0.00046 ETH. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches, so the signature still counts.

## Evidence

- The [bytecode](https://etherscan.io/address/0x1a73a9f690bf7f37171b45c6e36a72a6484442bf#code) recovers one ECDSA signature and compares it with the stored owner; it has no ERC-1271 path.
- The [account](https://etherscan.io/address/0x1a73a9f690bf7f37171b45c6e36a72a6484442bf#code) runs executeBatch for its owner called directly and for the EntryPoint; other callers revert.

## Reviewer notes

### Mechanism

Unverified code, read from the runtime bytecode. validateUserOp (0x19822f7c) needs CALLER == EntryPoint v0.7, recovers one 65-byte signature with the single STATICCALL to address 1, and returns 0 only when the recovered address equals slot 4 (the owner). executeBatch, setRelayer, withdraw and transferOwnership accept CALLER == owner or the EntryPoint, so the owner reaches each by a direct call without a signature (eth_call from the owner passes, others revert 'not owner'). The owner has no code at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: PQ-17 (earlier claim): the owner replaces its own key by a direct transferOwnership call, and every function reachable by a user operation is also open to the owner directly, so a notice about the signed route (PQ-19) fits, not a stored-key notice.
- Ruled out: ERC-1271 for an owner with code: selector 0x1626ba7e is absent and the one recovery is the only signature check on the validation path.
- Ruled out: A fixed gas amount for the recovery (PQ-14): the call is PUSH1 1, GAS, STATICCALL (all gas).
- Ruled out: Dossier lead: no call to this address in the 90 days to the block and no recoveries in the traced window; the account looks dormant with a live owner. No check re-runs that lead, so it is not on the card.
- Ruled out: Copies: the dossier lists none.
- Ruled out: claimNative(uint256,bytes32) and the token-like getters were not traced; claimNative needs no signature (a direct call from the owner passes).
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5004: re-judged by the self-bundling ruling: covered.
