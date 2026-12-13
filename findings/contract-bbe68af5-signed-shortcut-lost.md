---
id: contract-bbe68af5-signed-shortcut-lost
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
  address: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  name:
  project:
  label:
  code: decompiled
  code_url: code/c0fbaa4b56b2dac5b6905fd25e7fd6e9ff660258b5dde4231f387083143c956c.sol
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
- id: beneficiary-fixed
  bytecode: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  has: 7f00000000000000000000000069063ca6e3530a255317e0bd7aedb4bf35fb74b1
  says: the beneficiary 0x69063c is carried in the runtime code, an immediate no function changes
  for: [what, justification, evidence-1]
- id: recover
  bytecode: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  has: 60019060a0016020604051602081039080840390855afa
  says: the code's ECDSA helper calls the ecrecover precompile (address 1) with STATICCALL
  for: [what, evidence-1]
- id: cmp
  bytecode: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  has: 7f00000000000000000000000069063ca6e3530a255317e0bd7aedb4bf35fb74b173ffffffffffffffffffffffffffffffffffffffff168173ffffffffffffffffffffffffffffffffffffffff1614
  says: the recovered address is compared with the beneficiary constant before the Unauthorized revert 0x1000902a
  for: [what, evidence-1]
- id: signed-other-key
  call: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  data: "0x1626ba7ef3d0f4e5c17f065e368854d0fd1b81d14b23536da775a00533f4fb10a060c17e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c1a73bd80201e0ee466321cd73477c8af49163309a8e0ff029b907d6402a86e8f64df1cb5cab9bac941afe03ff540e9c9dd82c97caae456ff0b3a72a7e675fc9f21b00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x1000902a0000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  says: a well-formed order signed by another key (private key 1) passes the order checks and reverts Unauthorized with that signer
  for: [what, evidence-1]
- id: presign-beneficiary
  call: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000381111111111111111111111111111111111111111111111111111111111111111bbe68af558ed6276bd271d3d34506c35e015a6e9ffffffff0000000000000000"
  from: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  is: "0x"
  says: the beneficiary pre-signs an inbox-owned order through the passthrough and the settlement 0xf553d092 accepts it, unsigned
  for: [what, action, justification, evidence-2]
- id: presign-other
  call: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000381111111111111111111111111111111111111111111111111111111111111111bbe68af558ed6276bd271d3d34506c35e015a6e9ffffffff0000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x1000902a000000000000000000000000000000000000000000000000000000000000dead"
  says: the passthrough refuses another caller (Unauthorized(address) with the caller echoed)
  for: [what, evidence-2]
- id: presign-operator
  call: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000040000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000381111111111111111111111111111111111111111111111111111111111111111bbe68af558ed6276bd271d3d34506c35e015a6e9ffffffff0000000000000000"
  from: "0x41f6a3386cf19babcb7a5c6ef43aac991e1d05d8"
  reverts_with: "0x1000902a00000000000000000000000041f6a3386cf19babcb7a5c6ef43aac991e1d05d8"
  says: the operator cannot pre-sign either; the passthrough is the beneficiary's alone
  for: [notes]
- id: transfer-other
  call: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x1000902a"
  says: the direct token calls take only the beneficiary and its operator (Unauthorized(address))
  for: [what]
- id: transfer-beneficiary
  call: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  is: "0x"
  says: the beneficiary's direct call passes
  for: [what]
- id: transfer-operator
  call: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x41f6a3386cf19babcb7a5c6ef43aac991e1d05d8"
  is: "0x"
  says: the operator's direct token call passes too
  for: [notes]
- id: ben-account
  code: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  is: delegation
  says: the beneficiary holds a 23-byte EIP-7702 delegation, which still recovers; real code is what stops it
  for: [justification]
- id: ben-live
  nonce: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  min: 1
  says: the beneficiary has sent transactions, so its key is live
  for: [justification, action]
- id: settlement-domain
  call: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  fn: domainSeparator()(bytes32)
  is: "0x0960f2d0acd976dfedd55faa7e70faa7a0d9733388dc151ad1df89b31016b646"
  says: the settlement's domain separator is the one the inbox requires the hash argument to be signed under
  for: [notes]
- id: presign-foreign-uid
  call: "0xbbe68af558ed6276bd271d3d34506c35e015a6e9"
  data: "0xec6cb13f00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000003811111111111111111111111111111111111111111111111111111111111111110000000000000000000000000000000000000001ffffffff0000000000000000"
  from: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  reverts_with: "GPv2: cannot presign order"
  says: the settlement refuses a pre-signature for an order the inbox does not own, so the passthrough reaches GPv2 settlement code
  for: [notes]
- id: operator-code
  code: "0x41f6a3386cf19babcb7a5c6ef43aac991e1d05d8"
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
  note: "tools/verify_card.py, another model, from --prepare: Bytecode compares the ecrecover result at 0x516 with PUSH32 beneficiary 0x6906\u202674b1 (no SSTORE/1271 call); node shows its setPreSignature passthrough works."
  claims: "9feb6fab93ceaf631aaba7d8ff2d58633833bec44bb2d9aed16c7be8e0e2677b"
related: []
---



## What happens

This unverified inbox answers ERC-1271 for CoW orders it owns: the order signature must recover to its
beneficiary, an ECDSA key fixed in its code. If that key's account takes real code, signed orders fail; the
beneficiary can still pre-sign the same orders by a direct call.

## Evidence

- [The inbox's bytecode](https://etherscan.io/address/0xbbe68af558ed6276bd271d3d34506c35e015a6e9#code) recovers an
  order signature with ecrecover and reverts unless it is the beneficiary 0x6906…74b1, a constant.
- [Its setPreSignature](code/c0fbaa4b56b2dac5b6905fd25e7fd6e9ff660258b5dde4231f387083143c956c.sol) forwards to the
  CoW settlement 0xf553…cb13 when the caller is the beneficiary, with no signature.

## Reviewer notes

### Mechanism

Disassembled runtime, no verified source; the heimdall decompile is partial, so the path below is read from the
disassembly. isValidSignature (0x1626ba7e) takes a signature of at least 0x1c1 bytes (else 0xafcbc6a0): a 65-byte
ECDSA signature followed by the 12-word order. It hashes the order with the GPv2 Order typehash, requires the hash
argument to equal its digest under the settlement's domain (0x0960…, which domainSeparator() of 0xf553d092 returns;
else 0x4a3797a9), recovers the signature over the digest under the inbox's own domain (0x4a0b…) with an
ECDSA helper (STATICCALL to address 1 at 0xc45), and at 0x516 compares the result with the constant beneficiary
0x69063ca6…74b1; a mismatch reverts Unauthorized (0x1000902a) with the recovered address. There is no ERC-1271 call
to the beneficiary. setPreSignature (0xec6cb13f) forwards to the settlement 0xf553d092 for the beneficiary alone;
callTransfer and callApprove take the beneficiary or the operator 0x41f6a338. Under EIP-8151 the beneficiary's
signatures stop recovering once its account has real code; pre-signing needs none. The beneficiary holds a 23-byte
EIP-7702 delegation, which still recovers.

### Checks

- Header facts at block 26,590,000; row 215 of the post-snapshot rows (#465, task #534), family `c0fbaa4b56`, a
  variant of the row-204 code without callVaultRepay. 0xf553d092 is a GPv2 settlement deployment other than
  0x9008d19f: it answers "GPv2: cannot presign order" for an order the inbox does not own.
- The beneficiary has a delegation and nonce 727; the operator 0x41f6a338 is a contract.
- Ruled out a key change or upgrade: the disassembly has no SSTORE, SLOAD, DELEGATECALL, CREATE or SELFDESTRUCT, and
  the beneficiary is a PUSH32 immediate. Ruled out an ERC-1271 path: the only calls are the settlement, the token
  calls and the ecrecover STATICCALL.
- The signed probe is a zero order with its settlement digest, signed over the inbox digest by private key 1; it
  passes the order checks and reverts with that key's address. The pre-sign probe is an eth_call, so no state moves:
  the settlement accepts the beneficiary's pre-signature of a uid owned by the inbox, and the inbox refuses 0xdead
  and the operator.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728), with this address's own checks.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the signed probe now passes the order checks and is
  refused for its signer (it was a too-short signature, and 0xafcbc6a0 is the length error, not a key refusal); the
  pre-sign probe now succeeds; added the recovery, compare, nonce, pre-sign refusal and operator checks; Evidence
  links the bytecode for the recovery; action no longer says "before".
