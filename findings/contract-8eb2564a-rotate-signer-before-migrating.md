---
id: contract-8eb2564a-rotate-signer-before-migrating
format: 2
title: The operator's signed call stops if the order signer account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the order signer's account takes real code; the owner can rotate the key first.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  name:
  project:
  label:
  code: decompiled
  code_url: code/0faac86313bc7f0d7117c4ef7068116989dfd9e3792f3dba428437276c8585d0.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb056afd071cdc896e38faa317f7fb96fa32f7a2b"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Have the owner set a fresh order signer before its account takes real code.
evidence_level: bytecode
checks:
- id: ordersigner-stored
  call: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  fn: orderSigner()(address)
  is: "0xf0b10698682c2a0cdf9b5f64eb8a833f4be10279"
  says: the stored key the signed call must be signed by (slot 1, read by the getter at the block)
  for: [what, evidence-2]
- id: setter-gate
  call: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  fn: setOrderSigner(address)
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x30cd7471"
  says: the owner can replace the order signer with setOrderSigner, and only the owner may call it
  for: [what, justification]
- id: operator-constant
  bytecode: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  has: 7f000000000000000000000000a18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa
  says: the operator 0xa18fd8b6 is written into the runtime code, the caller the signed call answers to
  for: [what, evidence-1]
- id: signed-refused
  call: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  data: "0x1f6a1eb900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x7c214f04"
  says: a well-formed signed call from a sender that is not the operator reverts NotOperator
  for: [what]
- id: signer-compared
  call: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  data: "0x1f6a1eb900000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000080000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000041e7c93726a865578504442b1a6827f676e0ed74bdff2be3960d1e253bbcfc44626aa772b878bc912bdbb33a0014ec507c4b3896ea85aa914b74dee9b7ac3e56da1c00000000000000000000000000000000000000000000000000000000000000"
  from: "0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa"
  reverts_with: "0x5cd5d233"
  says: the same call from the operator, signed by another key, passes the operator gate and is refused at the signer comparison (0x5cd5d233)
  for: [what, evidence-1]
- id: compare-slot1
  bytecode: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  has: 6001546001600160a01b039081169116036107a357
  says: after the recovery the code loads slot 1, masks both addresses and jumps to the 0x5cd5d233 revert when they differ
  for: [what, evidence-1]
- id: slot1-signer
  storage: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  slot: 1
  is: "0xf0b10698682c2a0cdf9b5f64eb8a833f4be10279"
  says: slot 1 holds the order signer
  for: [what, evidence-1]
- id: setter-writes-slot1
  bytecode: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  has: 600180546001600160a01b03191682179055
  says: the owner-gated setter writes the new address into slot 1; the only other SSTORE is the owner's transfer (slot 0)
  for: [what, evidence-2, action]
- id: owner
  call: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  fn: owner()(address)
  is: "0xb056afd071cdc896e38faa317f7fb96fa32f7a2b"
  says: the owner that may call setOrderSigner
  for: [evidence-2, justification, action]
- id: owner-live
  nonce: "0xb056afd071cdc896e38faa317f7fb96fa32f7a2b"
  min: 1
  says: the owner has sent transactions (495 at the block), so it can act
  for: [justification, action]
- id: signer-nonce
  nonce: "0xf0b10698682c2a0cdf9b5f64eb8a833f4be10279"
  is: 0
  says: the order signer has sent no transaction; a key that never sent one is presumed live
  for: [notes]
- id: operator-account
  nonce: "0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa"
  min: 1
  says: the operator has sent transactions
  for: [notes]
- id: operator-code
  code: "0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa"
  is: empty
  says: the operator is an account without code
  for: [notes]
- id: recover
  bytecode: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  has: 6040830152606082015282805260015afa15
  says: the code calls the ecrecover precompile on the operator's path
  for: [what, evidence-1]
- id: signer-account
  code: "0xf0b10698682c2a0cdf9b5f64eb8a833f4be10279"
  is: empty
  says: the order signer account has no code today
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-5f1b-756c-ab81-1de2596ade05 (Claude)"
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
  note: "tools/verify_card.py, another model, from --prepare: operator's execute compares the recovery with slot 1 (orderSigner 0xf0b10698; other-key probe reverts 0x5cd5d233); owner-gated setOrderSigner writes slot 1 and owner 0xb056afd0 is live"
  claims: "63c6c2c87242e776a1dc555f49597e5c26b43c869822f6d8987e220203475ab5"
related: []
---



## What happens

This unverified order executor takes one call, open only to its fixed operator, with an order signed with
ECDSA: it compares the recovered signer with the stored order signer, which the owner replaces with
setOrderSigner. If that account takes real code, the call stops until the owner sets another.

## Evidence

- [The contract](https://etherscan.io/address/0x8eb2564a1df0e6ed026e62333ce078d90aa4a165#code) is unverified; its
  operator's call recovers an ECDSA signer and compares it with the order signer 0xf0b10698 kept in storage.
- [The decompiled code](code/0faac86313bc7f0d7117c4ef7068116989dfd9e3792f3dba428437276c8585d0.sol) shows
  setOrderSigner, which writes that key and answers only to the owner 0xb056afd0 (NotOwner otherwise).

## Reviewer notes

### Mechanism

The operator's call execute(bytes,bytes) (0x1f6a1eb9) is gated on `msg.sender == operator` (0xa18fd8b6, a constant;
another sender reverts NotOperator 0x7c214f04). It hashes the order bytes into a typed digest with the chain id and
its own address, applies the "Ethereum Signed Message" prefix, recovers a 65-byte signature with the ecrecover
precompile (helper at 0x0966) and compares the result with storage slot 1 (SLOAD at 0x03c4, revert 0x5cd5d233 at
0x07a3 on a mismatch). It then decodes the order, requires its block number to be the current block, and calls the
fixed contract 0xc8c9afe3. Slot 1 is orderSigner 0xf0b10698 and slot 0 is owner 0xb056afd0 (getters and storage at
the block). The only SSTOREs are setOrderSigner (slot 1) and transferOwnership (slot 0), both owner-gated (NotOwner
0x30cd7471); there is no DELEGATECALL and no ERC-1271 call. Row 300 runs the same code with another constant; its
entry follows.

### Checks

- Header facts at block 26,590,000; row 282 of the post-snapshot rows (#465, task #534), family `0x0faac863`.
- Both the order signer 0xf0b10698 and the owner 0xb056afd0 are accounts without code at the block. The owner has
  sent 495 transactions, so it can rotate the key; the order signer has sent none and is presumed live. The operator
  0xa18fd8b6 is an account without code that has sent transactions.
- The signer probe sends a well-formed call from the operator with a signature by another key: it passes the operator
  gate and reverts 0x5cd5d233 at the comparison, before the order is decoded.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's open comparison answered from the
  disassembly and the on-chain slot read.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the refused-call probe was malformed calldata, so it was replaced by a well-formed one (NotOperator) and one from the operator that reaches the signer comparison; added the slot-1 storage, the comparison and setter bytes, the owner and its nonce, and the signer's nonce; the evidence no longer links the setter to a read page that cannot show it or credits the decompile with the recovery; "order book" became "order executor".
