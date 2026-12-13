---
id: contract-ef8e2839-signed-shortcut-lost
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
  address: "0xef8e28399a5168634a92b3da788db21b71652023"
  name:
  project:
  label:
  code: decompiled
  code_url: code/c18f9a994759d079a53f85409ab384e26a981ead56bf6c1cff9954c984904f54.sol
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
  bytecode: "0xef8e28399a5168634a92b3da788db21b71652023"
  has: 7f000000000000000000000000c93f04a14725cdef9e20241c1dfc5a56cc616add
  says: the beneficiary 0xc93f04 is carried in the runtime code, an immediate no function changes
  for: [what, justification, evidence-1]
- id: recover
  bytecode: "0xef8e28399a5168634a92b3da788db21b71652023"
  has: 6040830152606082015282805260015afa15
  says: the code's ECDSA helper calls the ecrecover precompile
  for: [what, evidence-1]
- id: compare-beneficiary
  bytecode: "0xef8e28399a5168634a92b3da788db21b71652023"
  has: 7f000000000000000000000000c93f04a14725cdef9e20241c1dfc5a56cc616add909116146107cc
  says: isValidSignature masks the beneficiary constant and compares the recovered address with it (EQ)
  for: [what, evidence-1, notes]
- id: beneficiary-getter
  call: "0xef8e28399a5168634a92b3da788db21b71652023"
  fn: BENEFICIARY()(address)
  is: "0xc93f04a14725cdef9e20241c1dfc5a56cc616add"
  says: the BENEFICIARY getter returns the constant
  for: [evidence-2]
- id: settlement-getter
  call: "0xef8e28399a5168634a92b3da788db21b71652023"
  fn: SETTLEMENT()(address)
  is: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  says: the SETTLEMENT getter names the CoW settlement 0x9008d19f
  for: [evidence-1, evidence-2]
- id: operator-getter
  call: "0xef8e28399a5168634a92b3da788db21b71652023"
  fn: OPERATOR()(address)
  is: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  says: the OPERATOR getter names 0xa18c8784
  for: [evidence-2, notes]
- id: operator-code
  code: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  is: contract
  says: the operator is a contract
  for: [notes]
- id: signed-other-key
  call: "0xef8e28399a5168634a92b3da788db21b71652023"
  data: "0x1626ba7ec242c04520c380f4cf4bf06faae7496e6f296282187a773157c861a7aae5f932000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c1f0b41e8ca8fad66c365301030c3f8a4b9ddcca24f755531501138925d7d5042b3c8963d936fb6811e72acdff52be3110fa148f3553e63c37b0cd719e277f8e961c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x8e4a23d60000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf"
  says: a well-formed order signed by another key (private key 1) passes the order checks and reverts Unauthorized with that signer
  for: [what, evidence-1]
- id: presign-beneficiary
  call: "0xef8e28399a5168634a92b3da788db21b71652023"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef000000000000000000000000000000000000000000000000"
  from: "0xc93f04a14725cdef9e20241c1dfc5a56cc616add"
  reverts_with: "GPv2: invalid uid"
  says: the beneficiary passes the passthrough's guard and reaches the settlement, so the same act stays open by a direct call
  for: [what, action, evidence-1, justification]
- id: presign-other
  call: "0xef8e28399a5168634a92b3da788db21b71652023"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef000000000000000000000000000000000000000000000000"
  from: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  reverts_with: "0x8e4a23d6"
  says: the passthrough refuses even the operator (Unauthorized), so it is for the beneficiary alone
  for: [what, evidence-1, notes]
- id: transfer-other
  call: "0xef8e28399a5168634a92b3da788db21b71652023"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8e4a23d6"
  says: the direct token calls take only the beneficiary and its operator
  for: [what]
- id: transfer-beneficiary
  call: "0xef8e28399a5168634a92b3da788db21b71652023"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0xc93f04a14725cdef9e20241c1dfc5a56cc616add"
  is: "0x"
  says: the beneficiary's direct call passes
  for: [what]
- id: ben-account
  code: "0xc93f04a14725cdef9e20241c1dfc5a56cc616add"
  is: empty
  says: the beneficiary is an account without code today
  for: [justification, notes]
- id: ben-nonce
  nonce: "0xc93f04a14725cdef9e20241c1dfc5a56cc616add"
  is: 34
  says: the beneficiary has sent 34 transactions, so its key is live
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
  note: "tools/verify_card.py, another model, from --prepare: Node checks at 26590000 hold: isValidSignature recovers ECDSA and compares with constant beneficiary (EOA, nonce 34); setPreSignature passthrough stays open to it as the direct path"
  claims: "6c9a5bb92eec7c932f66f4e6ae6af3edb24545a5f5750b40421cd91741792bc3"
related: []
---



## What happens

This unverified order inbox signs CoW orders for one beneficiary key: its ERC-1271 check recovers ECDSA over
the order digest and compares it with the beneficiary, a code constant. If that account takes real code,
signed orders stop; the beneficiary can still pre-sign through the passthrough.

## Evidence

- [The decompiled code](code/c18f9a994759d079a53f85409ab384e26a981ead56bf6c1cff9954c984904f54.sol) recovers an ECDSA signer in isValidSignature and compares it with
  the constant beneficiary, and forwards setPreSignature to the settlement 0x9008d19f for the beneficiary.
- [The contract](https://etherscan.io/address/0xef8e28399a5168634a92b3da788db21b71652023#code) is unverified; its constants name the settlement,
  the beneficiary and an operator.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows isValidSignature (0x1626ba7e) rebuilding an EIP-712 Order
digest from the hash argument, recovering with the ecrecover precompile, and comparing the recovered address with
the constant beneficiary 0xc93f04a14725cdef9e20241c1dfc5a56cc616add (PUSH32 at disassembly 0x0433); another key is refused. The same code gates its
direct token calls (callTransfer, callApprove, callVaultRepay) on the caller being the beneficiary or the operator
0xa18c8784, and forwards setPreSignature (0xec6cb13f) to the settlement for the beneficiary alone. Under EIP-8151
the beneficiary's ECDSA signatures stop verifying once its account takes real code; pre-signing needs no signature.
The runtime differs from contract-c46098db-signed-shortcut-lost (in triage) only in its constants: compared byte
by byte at the block, the 3,079-byte codes differ at the five beneficiary immediates and the two inbox domain
separator immediates.

### Checks

- Header facts at block 26,590,000; row 217 of the post-snapshot rows (#465, task #534), family
  `c18f9a9947` (the row-204 family, each copy with its own constants).
- The beneficiary 0xc93f04a14725cdef9e20241c1dfc5a56cc616add is an account without code today (no delegation, unlike row 204's beneficiary); the
  operator 0xa18c8784 is a contract.
- The passthrough probes were read from eth_call at the block; a successful pre-signature would move state, so
  the probe stops at the settlement's uid check. The operator calling the passthrough gets Unauthorized.
- The runtime has no DELEGATECALL, no SELFDESTRUCT and no SSTORE; it calls no
  ERC-1271 function on the beneficiary, so a beneficiary with real code has no contract-signature path here.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728), with this address's own checks.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): no change to the judgment (PQ-19, INFORMATIONAL,
  liveness); added checks for the recovery and the comparison with the beneficiary, the three constant getters,
  the operator's code, the beneficiary's nonce and the passthrough refusing the operator; the note on row 204 now
  states the byte-level comparison.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the signed probe is now a zero order with its
  settlement digest, signed over the inbox digest (domain 0x7576…) by private key 1; it passes the order checks and
  is refused for its signer (it was a too-short signature that reverted InvalidSignatureOrderData).
