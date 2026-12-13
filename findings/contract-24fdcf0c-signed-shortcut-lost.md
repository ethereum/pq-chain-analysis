---
id: contract-24fdcf0c-signed-shortcut-lost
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
  address: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  name:
  project:
  label:
  code: decompiled
  code_url: code/ae07c5e5cad354bdc5a1a0100024d3a4fffc836a54fe3ff80ebcc3dc77807b3d.sol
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
  bytecode: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  has: 7f0000000000000000000000007e30efdca6938bde86739f1f198511ddb8f85881
  says: the beneficiary 0x7e30ef is carried in the runtime code, an immediate no function changes
  for: [what, justification, evidence-1]
- id: signer-compare
  bytecode: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  has: 5b6001600160a01b038181167f0000000000000000000000007e30efdca6938bde86739f1f198511ddb8f85881909116146107cc56
  says: at 0x0427 isValidSignature compares the recovered signer with the beneficiary constant
  for: [what, evidence-1, notes]
- id: signer-refused
  bytecode: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  has: 5b156107d45750565b63472511eb60e11b5f9081
  says: at 0x07cc a signer that is not the beneficiary reverts Unauthorized(address)
  for: [what, notes]
- id: no-1271-call
  bytecode: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  has: 20c13b0b
  absent: true
  says: no legacy ERC-1271 selector; 0x1626ba7e occurs once, as the inbox's own entry, so it calls no signer contract
  for: [notes]
- id: beneficiary-getter
  call: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  fn: BENEFICIARY()(address)
  is: "0x7e30efdca6938bde86739f1f198511ddb8f85881"
  says: the constant beneficiary, read on chain
  for: [evidence-2]
- id: settlement-getter
  call: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  fn: SETTLEMENT()(address)
  is: "0x9008d19f58aabd9ed0d60971565aa8510560ab41"
  says: the constant settlement, read on chain
  for: [evidence-1, evidence-2]
- id: operator-getter
  call: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  fn: OPERATOR()(address)
  is: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  says: the constant operator, read on chain
  for: [evidence-2, notes]
- id: operator-code
  code: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  is: contract
  says: the operator is a contract
  for: [notes]
- id: presign-beneficiary
  call: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef000000000000000000000000000000000000000000000000"
  from: "0x7e30efdca6938bde86739f1f198511ddb8f85881"
  reverts_with: "GPv2: invalid uid"
  says: the beneficiary passes the passthrough's guard and reaches the settlement, so the same act stays open by a direct call
  for: [what, action, evidence-1]
- id: presign-operator
  call: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef000000000000000000000000000000000000000000000000"
  from: "0xa18c87849ef90190117ff1e1e8b4ace6dac7a54b"
  reverts_with: "0x8e4a23d6"
  says: the passthrough refuses the operator (Unauthorized), so it is the beneficiary's alone
  for: [evidence-1, notes]
- id: transfer-other
  call: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x8e4a23d6"
  says: the direct token calls take only the beneficiary and its operator
  for: [notes]
- id: transfer-beneficiary
  call: "0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x7e30efdca6938bde86739f1f198511ddb8f85881"
  is: "0x"
  says: the beneficiary's direct call passes
  for: [notes]
- id: ben-account
  code: "0x7e30efdca6938bde86739f1f198511ddb8f85881"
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
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the ECDSA signer with constant beneficiary 0x7e30ef (bytecode); setPreSignature passthrough admits the beneficiary and refuses others (eth_call probes)"
  claims: "c4460b58fefa2eef13dd0d469a20532348714c24368bc7ac9306a659048a7d5f"
related: []
---



## What happens

This unverified order inbox signs CoW orders for one beneficiary key: its ERC-1271 check recovers ECDSA over
the order digest and compares it with the beneficiary, a code constant. If that account takes real code,
signed orders stop; the beneficiary can still pre-sign through the passthrough.

## Evidence

- [The decompiled code](code/ae07c5e5cad354bdc5a1a0100024d3a4fffc836a54fe3ff80ebcc3dc77807b3d.sol) recovers an ECDSA signer in isValidSignature and compares it with
  the constant beneficiary, and forwards setPreSignature to the settlement 0x9008d19f for the beneficiary.
- [The contract](https://etherscan.io/address/0x24fdcf0ceff040d50111f9bae8f5e72a0b5ca6fc#code) is unverified; its constants name the settlement,
  the beneficiary and an operator.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows isValidSignature (0x1626ba7e) rebuilding the EIP-712 Order
digest from the order data in the signature and requiring it to equal the hash argument (OrderHashMismatch),
recovering with the ecrecover precompile, and comparing the recovered address with the constant beneficiary
0x7e30efdca6938bde86739f1f198511ddb8f85881 (PUSH32 at disassembly 0x0433); another key reverts Unauthorized. The same code gates its
direct token calls (callTransfer, callApprove, callVaultRepay) on the caller being the beneficiary or the operator
0xa18c8784, and forwards setPreSignature (0xec6cb13f) to the settlement for the beneficiary alone. Under EIP-8151
the beneficiary's ECDSA signatures stop verifying once its account takes real code; pre-signing needs no signature.
The code is the same as the filed contract-c46098db-signed-shortcut-lost, with this row's own constants and reads.

### Checks

- Header facts at block 26,590,000; row 208 of the post-snapshot rows (#465, task #534), family
  `ae07c5e5ca` (the row-204 family, each copy with its own constants).
- The beneficiary 0x7e30efdca6938bde86739f1f198511ddb8f85881 is an account without code today (no delegation, unlike row 204's beneficiary); the
  operator 0xa18c8784 is a contract.
- The passthrough probes were read from eth_call at the block; a successful pre-signature would move state, so
  the probe stops at the settlement's uid check. The operator is refused by the passthrough.
- The code has no SLOAD, SSTORE or DELEGATECALL: nothing changes the beneficiary. Its one STATICCALL is the ecrecover
  precompile; 0x1626ba7e is only its own entry, so the check is ECDSA only. A short signature reverts
  InvalidSignatureOrderData before recovery, so the comparison is read from the bytecode, not probed.
- Against 0xc46098db the runtime differs in 164 bytes, the immutables (beneficiary, domain separator).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728), with this address's own checks.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the 65-byte probe failed on the signature length, not on the signer; replaced by bytecode checks of the beneficiary comparison and its Unauthorized revert; getters back the constants; the passthrough shown closed to the operator; token-call checks moved to the notes.
