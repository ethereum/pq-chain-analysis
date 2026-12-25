---
id: contract-260c8d14-signed-shortcut-lost
format: 2
title: Account owner loses signed operations once the owner account has real code
status: candidate
severity: INFORMATIONAL
justification: "Breaks only if the owner's account takes real code; it can send its own operation after vouching, or call directly."
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
  code: bytecode
  code_url: https://etherscan.io/address/0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8#code
  copies: 2
  family: 7565b34e4db102b542587fbaeaa57d67
  upgradeable: 'no'
  admin: '0xa9513d7215734623c45d70b8f1a1a14bbb21544c'
value:
  usd: 1
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Call the account directly once the owner takes real code, or send its signed operations from a wallet that vouches.
evidence_level: bytecode
checks:
- id: entrypoint
  bytecode: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
  has: 6f71727de22e5e9d8baf0edac6f37da0323314610e7e56
  says: validateUserOp requires the caller to be the ERC-4337 v0.7 entry point
  for:
  - evidence-1
  - what
- id: ecdsa
  bytecode: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
  has: 5b838052039060015afa156102ab57
  says: the signature is recovered through the ecrecover precompile with all remaining gas
  for:
  - evidence-1
  - what
- id: owner-compare
  bytecode: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
  has: 5b6004546001600160a01b03166001600160a01b03909116036105e6
  says: after the recovery, validateUserOp compares the recovered address with the owner stored in slot 4
  for:
  - evidence-1
  - justification
  - what
- id: batch-gate
  bytecode: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
  has: '600454163314801561145857'
  says: executeBatch accepts the owner in slot 4 as a direct caller, besides the entry point
  for:
  - action
  - evidence-2
  - justification
  - what
- id: withdraw
  bytecode: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
  has: 600454168033148015610775575b61072a90610f7d565b47905af1
  says: withdraw, callable by the owner, sends the whole ETH balance to the owner
  for:
  - evidence-2
  - justification
  - whose
- id: owner-set
  bytecode: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
  has: 5b60045490336001600160a01b038316148015610e20575b610dce90610f7d565b6001600160a01b0316908115610dee576001600160a01b03191617600455
  says: transferOwnership lets the owner or the entry point write a new non-zero owner to slot 4
  for:
  - action
  - evidence-2
- id: owner
  call: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
  fn: owner()(address)
  is: '0xa9513d7215734623c45d70b8f1a1a14bbb21544c'
  says: the owner at the block
  for:
  - whose
- id: owner-eoa
  code: '0xa9513d7215734623c45d70b8f1a1a14bbb21544c'
  is: empty
  says: the owner account has no code at the block
  for:
  - notes
- id: owner-live
  nonce: '0xa9513d7215734623c45d70b8f1a1a14bbb21544c'
  is: 5
  says: the owner key has sent transactions
  for:
  - notes
- id: no-1271
  selector: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the account asks no signer through ERC-1271
  for:
  - notes
- id: validate-sel
  bytecode: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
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
  bytecode: '0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8'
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
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-260c8d14, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-52, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Moved to PQ-19 (signed-shortcut-lost), INFORMATIONAL, candidate (bytecode only): the address is
    an ERC-4337 account whose validateUserOp accepts only an ECDSA signature from the owner in slot 4; the owner
    can still act by direct calls to executeBatch, withdraw and transferOwnership. The old row''s setRelayer key
    is never checked through a signature. Refuter agreed; no corrections.'
- who: "reader-52"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check: validateUserOp accepts only the v0.7 entry point and an ECDSA signature from the owner in slot 4, and the owner keeps direct calls. Only the signed shortcut is lost: PQ-19 at INFORMATIONAL, candidate on bytecode evidence."
  claims: "88c73041be70e2529e19ed11c49d451e77fb8cd020561ca02158d19190b47fb3"
- who: "skylenet:T-01a28ada-993c-72ff-9dc0-04a46ed61e3f, Z.ai GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validateUserOp recovers the stored owner in the bundler's transaction, before the owner's code can run, so no vouch can be set; the direct execute path is the card's own PQ-19 point."
  claims: "bd28c13afc4b02e0a7d4797f2df33cb47e24f78cd5ac9114df3b8c8c154141d8"
related: []
---

## What happens

This ERC-4337 account runs an operation from the entry point only with an ECDSA signature of its stored owner; the owner may also call it directly. If the owner's account takes real code, it can send its own operation to EntryPoint v0.7: its wallet runs first and vouches.

## Evidence

- The [deployed code](https://etherscan.io/address/0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8#code) recovers each operation's signer with ECDSA and accepts it only when it equals the stored owner.
- The [same code](https://etherscan.io/address/0x260c8d146d5f0f8a9af73b47c69e69340f5a45a8#code) lets the owner call the batch, withdraw and ownership functions directly.

## Reviewer notes

### Mechanism

Unverified code, read from the disassembly. validateUserOp (0x19822f7c) requires the caller to be the v0.7 entry point 0x0000000071727De22E5E9d8BAf0edAC6f37da032 (0x0524), hashes the operation hash with the Ethereum signed message prefix, recovers it through the precompile with all remaining gas (0x1804), and compares the result with the owner in slot 4 (0x059c); a mismatch returns the failure value. executeBatch (0xc3a2ed42, 0x1379) and withdraw (0x3ccfd60b, 0x0714) accept the owner or the entry point as caller; withdraw sends the whole ETH balance to the owner. transferOwnership (0xf2fde38b, 0x0dae) lets the owner or the entry point write a new non-zero owner to slot 4. At the block owner() is 0xa951...544c, an account without code that has sent 5 transactions.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: neither 0x1626ba7e nor 0x20c13b0b appears in the code.
- Ruled out: a fixed gas amount: the recovery call forwards all remaining gas (GAS STATICCALL at 0x180c).
- Ruled out: a proxy or an unused implementation: the tool reads no proxy, and the owner is set in this address's own storage.
- Ruled out: a key that cannot sign today: the owner has no code and a nonce of 5.
- Ruled out: the relayer functions (0x03d994b8, 0x7031ac7c) and the token-like functions gate on the caller or keep an internal ledger; they recover no signature here.
- Ruled out: a rated issue: the dossier lists no replays and no recorded recoveries for this code.
- Covered by the amended text: the signer can be its own bundler: EntryPoint v0.7 takes `handleOps` from a caller with code, and the code here never reads the transaction's origin.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-18: rewritten for the amended EIP-8151.
- 2026-12-24: #5003: re-judged by the self-bundling ruling: covered.
