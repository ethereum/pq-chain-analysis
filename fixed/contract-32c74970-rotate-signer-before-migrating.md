---
id: contract-32c74970-rotate-signer-before-migrating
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
  address: "0x32c749701036abcb466d10d242325195c805231f"
  name:
  project:
  label:
  code: decompiled
  code_url: code/1c855e10403552e5da6fd8fa9611c9e6b86462b645c015f38f108afe05a05768.sol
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
  call: "0x32c749701036abcb466d10d242325195c805231f"
  fn: orderSigner()(address)
  is: "0xf0b10698682c2a0cdf9b5f64eb8a833f4be10279"
  says: the stored key the signed call must be signed by (slot 1, read by the getter at the block)
  for: [what, evidence-2]
- id: setter-gate
  call: "0x32c749701036abcb466d10d242325195c805231f"
  fn: setOrderSigner(address)
  args: ["0x000000000000000000000000000000000000dEaD"]
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x30cd7471"
  says: the owner can replace the order signer with setOrderSigner, and only the owner may call it
  for: [what, justification, action]
- id: operator-constant
  bytecode: "0x32c749701036abcb466d10d242325195c805231f"
  has: 7f000000000000000000000000a18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa
  says: the operator 0xa18fd8b6 is written into the runtime code, the caller the signed call answers to
  for: [what, evidence-1]
- id: signed-refused
  call: "0x32c749701036abcb466d10d242325195c805231f"
  data: "0x1f6a1eb90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dEaD"
  reverts_with: "0x7c214f04"
  says: execute(bytes,bytes) from a sender that is not the operator reverts NotOperator
  for: [what, notes]
- id: operator-reaches-signature
  call: "0x32c749701036abcb466d10d242325195c805231f"
  data: "0x1f6a1eb90000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa18fd8b6ff7091b15f9bc1c3876e6529a0f8e7aa"
  reverts_with: "0x5cd5d233"
  says: the operator passes the gate and an empty signature fails the order-signer comparison (BadSignature)
  for: [what, evidence-1, notes]
- id: signer-compare
  bytecode: "0x32c749701036abcb466d10d242325195c805231f"
  has: 5b6001546001600160a01b039081169116036107a3
  says: at 0x03c3 the recovered signer is compared with slot 1, jumping to BadSignature at 0x07a3 otherwise
  for: [what, evidence-1, notes]
- id: slot-1
  storage: "0x32c749701036abcb466d10d242325195c805231f"
  slot: 1
  is: "0xf0b10698682c2a0cdf9b5f64eb8a833f4be10279"
  says: slot 1 holds the order signer the getter returns
  for: [evidence-1, notes]
- id: target-forward
  bytecode: "0x32c749701036abcb466d10d242325195c805231f"
  has: 7f0000000000000000000000007129930e1f9820ca885eed249b99806d2e5d69396001600160a01b031694853b
  says: after the block check execute loads the fixed target 0x7129930e and checks it has code before its call
  for: [what, notes]
- id: target-code
  code: "0x7129930e1f9820ca885eed249b99806d2e5d6939"
  is: contract
  says: the target is a contract
  for: [notes]
- id: owner-nonce
  nonce: "0xb056afd071cdc896e38faa317f7fb96fa32f7a2b"
  is: 495
  says: the owner has sent transactions, so it is presumed live
  for: [justification, notes]
- id: signer-nonce
  nonce: "0xf0b10698682c2a0cdf9b5f64eb8a833f4be10279"
  is: 0
  says: the order signer has never sent a transaction; it only signs
  for: [notes]
- id: copy-8eb2564a
  call: "0x8eb2564a1df0e6ed026e62333ce078d90aa4a165"
  fn: orderSigner()(address)
  is: "0xf0b10698682c2a0cdf9b5f64eb8a833f4be10279"
  says: row 282's contract trusts the same order signer
  for: [notes]
- id: recover
  bytecode: "0x32c749701036abcb466d10d242325195c805231f"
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
  note: "tools/verify_card.py, another model, from --prepare: execute compares the recovered signer with slot 1 (orderSigner 0xf0b10698), only the operator may call it, and owner-only setOrderSigner can rotate it; all checks hold at the block"
  claims: "23c4a2e6940b84134ef7f3933b72992030a428e37636cad7f3ea5b6044bb00ee"
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute compares the recovered signer with slot 1 (orderSigner); setOrderSigner, the only slot-1 write (SSTORE 0x01ae), succeeds from the owner and reverts NotOwner for others"
  claims: "eee7206496ea9ce4eed743f90b7d5d703b5fd714d5c20e5ffd721081082ede2e"
related: []
---



## What happens

This unverified contract forwards orders to a fixed target only when its fixed operator calls it with an ECDSA
signature by the stored `orderSigner`, which the owner replaces with setOrderSigner. If that account takes real code,
the call stops until the owner rotates the key.

## Evidence

- [The decompiled code](code/1c855e10403552e5da6fd8fa9611c9e6b86462b645c015f38f108afe05a05768.sol) recovers the signer in the operator's call and compares it with
  storage slot 1 (SLOAD at disassembly 0x03c6), which the on-chain read names as `orderSigner`.
- [setOrderSigner](code/1c855e10403552e5da6fd8fa9611c9e6b86462b645c015f38f108afe05a05768.sol) writes that key and answers only to the
  owner (NotOwner otherwise).

## Reviewer notes

### Mechanism

The decompile (heimdall 0.9.2, at the block) and the disassembly show execute(bytes,bytes) (0x1f6a1eb9) gated on
`msg.sender == operator` (0xa18fd8b6, an immutable read by operator(); another sender reverts NotOperator), then
hashing the order bytes as an eth_sign message, recovering with the ecrecover precompile (helper at 0x0966) and
comparing the signer with slot 1 (SLOAD at 0x03c6, SUB to BadSignature at 0x07a3). It then requires the order's
block to be the current one (WrongBlock) and calls the fixed target 0x7129930e, a contract. The reads at the block
name slot 1 as orderSigner 0xf0b10698 and slot 0 as owner 0xb056afd0. setOrderSigner is the only write to slot 1
(SSTORE at 0x01ae) and is owner-gated (NotOwner); transferOwnership writes slot 0. Row 282's contract 0x8eb2564a
has the same owner, order signer and operator, and its code differs only in the target constant.

### Checks

- Header facts at block 26,590,000; row 300 of the post-snapshot rows (#465, task #534), family `0x1c855e10`.
- The order signer 0xf0b10698 and the owner 0xb056afd0 have no code at the block; the owner sent 495 transactions
  and the signer none, so both are presumed live. The operator 0xa18fd8b6 has no code either.
- The code has no DELEGATECALL and no upgrade path; its one STATICCALL is ecrecover and its one CALL the target.
  0x1626ba7e and 0x20c13b0b do not occur: no ERC-1271 path.
- The earlier non-operator probe sent malformed calldata and reverted with no data; it is replaced by an encoded
  call that reverts NotOperator, and an operator call that reaches the signature check.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728); the handoff's open comparison answered from the
  disassembly and the on-chain slot read.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the operator probe was malformed calldata (empty revert, not NotOperator) and is replaced; checks added for the comparison, slot 1, the operator reaching the signature, the target, the nonces and row 282; "order book" dropped for what the code shows; SLOAD offset 0x03c6; setOrderSigner linked to the decompile.
