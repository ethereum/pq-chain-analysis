---
id: contract-4e9a00d7-signed-shortcut-lost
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
  address: "0x4e9a00d75aadd1d3450a056a1cb4b46497621e42"
  name:
  project:
  label:
  code: decompiled
  code_url: code/b34616f22d56bfdd84a630189e0b55ab78daf051a3b6a2bbb990dd55f31ba018.sol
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
action: Pre-sign pending orders through the inbox's setPreSignature passthrough before the beneficiary account takes real code.
evidence_level: bytecode
checks:
- id: beneficiary-fixed
  bytecode: "0x4e9a00d75aadd1d3450a056a1cb4b46497621e42"
  has: 7f000000000000000000000000c9a4ab5a74a3c57b97921586f65314e2912157b7
  says: the beneficiary 0xc9a4ab is carried in the runtime code, an immediate no function changes
  for: [what, justification, evidence-1]
- id: signed-other-key
  call: "0x4e9a00d75aadd1d3450a056a1cb4b46497621e42"
  data: "0x1626ba7ec242c04520c380f4cf4bf06faae7496e6f296282187a773157c861a7aae5f932000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c124535cf33c0c0b439f4262d5b396a71e4f87016146758bb6f933271044dbdf417398ea3fde535bfad3f6aa9ecab26d6ae85ce09c2eca34f501630c5566ab5a3d1c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x8e4a23d60000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  says: a matching all-zero order signed under the inbox domain by another key (private key 1) reverts Unauthorized(that key)
  for: [what, evidence-1]
- id: settlement-fixed
  bytecode: "0x4e9a00d75aadd1d3450a056a1cb4b46497621e42"
  has: 7f0000000000000000000000009008d19f58aabd9ed0d60971565aa8510560ab41
  says: the CoW settlement 0x9008d19f is a constant in the runtime code
  for: [evidence-2]
- id: operator-fixed
  bytecode: "0x4e9a00d75aadd1d3450a056a1cb4b46497621e42"
  has: 7f000000000000000000000000a18c87849ef90190117ff1e1e8b4ace6dac7a54b
  says: the operator 0xa18c8784 is a constant in the runtime code
  for: [evidence-2]
- id: operator-code
  code: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  is: contract
  says: the operator is a contract
  for: [notes]
- id: ben-nonce
  nonce: "0xc9a4ab5a74a3c57b97921586f65314e2912157b7"
  min: 1
  says: the beneficiary has sent transactions, so it is presumed live
  for: [notes]
- id: presign-beneficiary
  call: "0x4e9a00d75aadd1d3450a056a1cb4b46497621e42"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef000000000000000000000000000000000000000000000000"
  from: "0xc9a4ab5a74a3c57b97921586f65314e2912157b7"
  reverts_with: "GPv2: invalid uid"
  says: the beneficiary passes the passthrough's guard and reaches the settlement, so the same act stays open by a direct call
  for: [what, action, justification, evidence-1]
- id: transfer-other
  call: "0x4e9a00d75aadd1d3450a056a1cb4b46497621e42"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8e4a23d6"
  says: the direct token calls take only the beneficiary and its operator
  for: [what]
- id: transfer-beneficiary
  call: "0x4e9a00d75aadd1d3450a056a1cb4b46497621e42"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc9a4ab5a74a3c57b97921586f65314e2912157b7"
  is: "0x"
  says: the beneficiary's direct call passes
  for: [what]
- id: ben-account
  code: "0xc9a4ab5a74a3c57b97921586f65314e2912157b7"
  is: empty
  says: the beneficiary is an account without code today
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
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature refuses another key with Unauthorized against the constant beneficiary, and the beneficiary's setPreSignature passthrough reaches the settlement with no signature"
  claims: "86ee6c24e2b7ac29b8a43b6caddc6fbc34b864ef0bbc9cacf63d36de4d7da7cb"
related: []
---



## What happens

This unverified order inbox signs CoW orders for one beneficiary key: its ERC-1271 check recovers ECDSA over
the order digest and compares it with the beneficiary, a code constant. If that account takes real code,
signed orders stop; the beneficiary can still pre-sign through the passthrough.

## Evidence

- [The decompiled code](code/b34616f22d56bfdd84a630189e0b55ab78daf051a3b6a2bbb990dd55f31ba018.sol) recovers an ECDSA signer in isValidSignature and compares it with
  the constant beneficiary, and forwards setPreSignature to the settlement 0x9008d19f for the beneficiary.
- [The contract](https://etherscan.io/address/0x4e9a00d75aadd1d3450a056a1cb4b46497621e42#code) is unverified; its constants name the settlement,
  the beneficiary and an operator.

## Reviewer notes

### Mechanism

The bytecode (the decompile loses this path) shows isValidSignature (0x1626ba7e) taking a signature of at least
449 bytes: a 65-byte ECDSA signature, then the CoW order. It hashes the order under the settlement's domain and
requires the hash argument to match (OrderHashMismatch), recovers over the same order under the inbox's own domain
with OpenZeppelin ECDSA (low-s), and compares the signer with the constant beneficiary
0xc9a4ab5a74a3c57b97921586f65314e2912157b7 (PUSH32 at 0x0433); another key reverts Unauthorized. No ERC-1271 call
goes out. The decompile's constant names are swapped: 0xc078f884 (getter 0x2f99c6cc) is the settlement's domain. The same code gates its
direct token calls (callTransfer, callApprove, callVaultRepay) on the caller being the beneficiary or the operator
0xa18c8784, and forwards setPreSignature (0xec6cb13f) to the settlement for the beneficiary alone. Under EIP-8151
the beneficiary's ECDSA signatures stop verifying once its account takes real code; pre-signing needs no signature.
The code is the same as the filed contract-c46098db-signed-shortcut-lost, with this row's own constants and reads.

### Checks

- Header facts at block 26,590,000; row 210 of the post-snapshot rows (#465, task #534), family
  `b34616f22d` (the row-204 family, each copy with its own constants).
- The beneficiary 0xc9a4ab5a74a3c57b97921586f65314e2912157b7 is an account without code today (no delegation, unlike row 204's beneficiary); the
  operator 0xa18c8784 is a contract.
- The passthrough probes were read from eth_call at the block; a successful pre-signature would move state, so
  the probe stops at the settlement's uid check.
- The beneficiary has sent transactions (nonce 491), so it is presumed live. A signed all-zero order, its hash
  under the settlement domain, signed by private key 1 under the inbox domain, reverts Unauthorized(0x7e5f4552):
  the recovery runs over the inbox digest and refuses another key.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728), with this address's own checks.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the wrong-key check failed on signature length,
  not on the key; replaced it with a full order signed by another key; Mechanism read from the bytecode; added checks.
