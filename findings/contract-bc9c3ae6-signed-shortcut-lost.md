---
id: contract-bc9c3ae6-signed-shortcut-lost
format: 2
title: Signed orders through this CoW inbox stop if the beneficiary key takes code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the beneficiary account takes real code; pre-signing needs no signature.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  name:
  project:
  label:
  code: decompiled
  code_url: code/f31a78bdf20e7797feb161bd988fc9fcb656740e24c3a0834877ff275c1e727f.sol
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: Pre-sign the inbox's orders with its setPreSignature passthrough, which needs no signature, once the beneficiary has real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  has: 94855216868401526040830152606082015282805260015afa15
  says: the code's ECDSA helper calls the ecrecover precompile (address 1) with STATICCALL
  for: [what, evidence-1]
- id: beneficiary-fixed
  bytecode: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  has: 7f000000000000000000000000c9a4ab5a74a3c57b97921586f65314e2912157b7
  says: the beneficiary 0xc9a4ab is carried in the runtime code, an immediate no function changes
  for: [what, justification, evidence-1]
- id: cmp
  bytecode: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  has: 5b6001600160a01b038181167f000000000000000000000000c9a4ab5a74a3c57b97921586f65314e2912157b7909116146107cc56
  says: the recovered address is compared with the beneficiary constant, and a mismatch goes to the Unauthorized revert at 0x7cc
  for: [what, evidence-1]
- id: signed-other-key
  call: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  data: "0x1626ba7ec242c04520c380f4cf4bf06faae7496e6f296282187a773157c861a7aae5f932000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c1413cb56fa1d9da049063dbf32fcd67e8640f7814e0fe864fe698186f6376ffed1e7719fa1240b5e602ff880cdfc2fe139c3b81af572d72c9e0e007d671ce28991b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x8e4a23d60000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  says: a well-formed order signed by another key (private key 1) passes the order checks and reverts Unauthorized with that signer
  for: [what, evidence-1]
- id: presign-beneficiary
  call: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000381111111111111111111111111111111111111111111111111111111111111111bc9c3ae615e4c7d4f4ad2a9a415759349f606ea9ffffffff0000000000000000"
  from: "0xc9a4ab5a74a3c57b97921586f65314e2912157b7"
  is: "0x"
  says: the beneficiary pre-signs an order owned by the inbox through the passthrough and the CoW settlement accepts it, with no signature
  for: [what, action, justification, evidence-2]
- id: presign-other
  call: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000381111111111111111111111111111111111111111111111111111111111111111bc9c3ae615e4c7d4f4ad2a9a415759349f606ea9ffffffff0000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8e4a23d6000000000000000000000000000000000000000000000000000000000000dead"
  says: the passthrough refuses another caller (Unauthorized(address) with the caller echoed)
  for: [what, evidence-2]
- id: presign-operator
  call: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000381111111111111111111111111111111111111111111111111111111111111111bc9c3ae615e4c7d4f4ad2a9a415759349f606ea9ffffffff0000000000000000"
  from: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  reverts_with: "0x8e4a23d6000000000000000000000000a18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  says: the operator cannot pre-sign either; the passthrough is the beneficiary's alone
  for: [notes]
- id: transfer-other
  call: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8e4a23d6"
  says: the direct token calls take only the beneficiary and its operator
  for: [what]
- id: transfer-beneficiary
  call: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc9a4ab5a74a3c57b97921586f65314e2912157b7"
  is: "0x"
  says: the beneficiary's direct call passes
  for: [what]
- id: transfer-operator
  call: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  is: "0x"
  says: the operator's direct token call passes too
  for: [notes]
- id: ben-account
  code: "0xc9a4ab5a74a3c57b97921586f65314e2912157b7"
  is: empty
  says: the beneficiary is an account without code today
  for: [justification]
- id: ben-live
  nonce: "0xc9a4ab5a74a3c57b97921586f65314e2912157b7"
  min: 1
  says: the beneficiary has sent transactions, so its key is live
  for: [justification, action]
- id: settlement-domain
  call: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  fn: domainSeparator()(bytes32)
  is: "0xc078f884a2676e1345748b1feace7b0abee5d00ecadb6e574dcdd109a63e8943"
  says: the settlement's domain separator is the one the inbox requires the hash argument to be signed under
  for: [notes]
- id: presign-foreign-uid
  call: "0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9"
  data: "0xec6cb13f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000003811111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000001ffffffff0000000000000000"
  from: "0xc9a4ab5a74a3c57b97921586f65314e2912157b7"
  reverts_with: "GPv2: cannot presign order"
  says: the settlement refuses a pre-signature for an order the inbox does not own, so the passthrough reaches GPv2 settlement code
  for: [notes]
- id: operator-code
  code: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  is: contract
  says: the operator is a contract
  for: [notes]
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the ecrecover result at 0x427 with PUSH32 beneficiary 0xc9a4\u202657b7 (no SSTORE/1271 call); node shows its setPreSignature passthrough works."
  claims: "35713afa9f03332c33cb7d83781721a2752b8d599caff866069ffecd12c3059c"
related: []
---



## What happens

This unverified inbox answers ERC-1271 for CoW orders it owns: the order signature must recover to its
beneficiary, an ECDSA key fixed in its code. If that key's account takes real code, signed orders fail; the
beneficiary can still pre-sign the same orders by a direct call.

## Evidence

- [The inbox's bytecode](https://etherscan.io/address/0xbc9c3ae615e4c7d4f4ad2a9a415759349f606ea9#code) recovers an
  order signature with ecrecover and reverts unless it is the beneficiary 0xc9a4…57b7, a constant.
- [Its setPreSignature](code/f31a78bdf20e7797feb161bd988fc9fcb656740e24c3a0834877ff275c1e727f.sol) forwards to the
  CoW settlement 0x9008…ab41 when the caller is the beneficiary, with no signature.

## Reviewer notes

### Mechanism

Disassembled runtime, no verified source; the heimdall decompile garbles isValidSignature, so the path below is read
from the disassembly. isValidSignature (0x1626ba7e) takes a signature of at least 0x1c1 bytes: a 65-byte ECDSA
signature followed by the 12-word order. It hashes the order with the GPv2 Order typehash, requires the hash argument
to equal its digest under the settlement's domain (0xc078…, else 0x33269132), recovers the signature over the digest
under the inbox's own domain (0xd363…) with the ecrecover precompile (STATICCALL at 0xb9f), and at 0x427 compares the
result with the constant beneficiary 0xc9a4ab5a…57b7; a mismatch reverts Unauthorized (0x8e4a23d6) with the recovered
address. There is no ERC-1271 call to the beneficiary. setPreSignature (0xec6cb13f) forwards to the settlement
0x9008d19f…ab41 for the beneficiary alone; callTransfer, callApprove and callVaultRepay take the beneficiary or the
operator 0xa18c8784. Under EIP-8151 the beneficiary's signatures stop recovering once its account has real code;
pre-signing needs none. The code is that of the triage entry contract-c46098db-signed-shortcut-lost with other
constants (its own code hash).

### Checks

- Header facts at block 26,590,000; row 245 of the post-snapshot rows (#465, task #534), family `f31a78bdf2`.
- The beneficiary 0xc9a4ab5a…57b7 has no code and nonce 491 (no delegation, unlike row 204's beneficiary); the
  operator 0xa18c8784 is a contract.
- Ruled out a key change or upgrade: the disassembly has no SSTORE, SLOAD, DELEGATECALL, CREATE or SELFDESTRUCT, and
  the beneficiary is a PUSH32 immediate. Ruled out an ERC-1271 path: the only calls are the settlement, the token
  calls, the vault repay and the ecrecover STATICCALL.
- The signed probe is a zero order with its settlement digest, signed over the inbox digest by private key 1; it
  passes the order checks and reverts with that key's address. The pre-sign probe is an eth_call, so no state moves:
  the settlement accepts the beneficiary's pre-signature of a uid owned by the inbox, and the inbox refuses 0xdead
  and the operator.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728), with this address's own checks.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the signed probe now passes the order checks and is
  refused for its signer (it was a too-short signature); the pre-sign probe now succeeds; added the recovery, compare,
  nonce, pre-sign refusal and operator checks; Evidence links the bytecode for the recovery; action no longer says
  "before".
