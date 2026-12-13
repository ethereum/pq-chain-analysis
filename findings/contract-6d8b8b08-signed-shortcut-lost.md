---
id: contract-6d8b8b08-signed-shortcut-lost
format: 2
title: Signed orders through this order inbox stop if its beneficiary takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the beneficiary account takes real code; pre-signing needs no signature.
category: migration-notice
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  name:
  project:
  label:
  code: decompiled
  code_url: code/c18bd59638d5b73fbecb485fb67125168204b0d190b348afbed4737254610096.sol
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
action: Switch to pre-signed orders through the inbox's setPreSignature passthrough before the beneficiary's account takes real code.
evidence_level: bytecode
checks:
- id: beneficiary-fixed
  bytecode: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  has: 7f00000000000000000000000069063ca6e3530a255317e0bd7aedb4bf35fb74b1
  says: the beneficiary 0x69063c is carried in the runtime code, an immediate no function changes
  for: [what, justification, evidence-1]
- id: beneficiary-getter
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  fn: BENEFICIARY()(address)
  is: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  says: BENEFICIARY() returns the same constant
  for: [evidence-1, evidence-2]
- id: signed-other-key
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  data: "0x1626ba7ef3d0f4e5c17f065e368854d0fd1b81d14b23536da775a00533f4fb10a060c17e000000000000000000000000000000000000000000000000000000000000004000000000000000000000000000000000000000000000000000000000000001c1b39ef974fe0a33df9dbd2e23d8f4d49fde5ad234e2cf0037e86aba7602736af21db6b90b8ba6c6151a2765859161c37381cb8f676e005e4c427e4c981bd3cf821c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x1000902a000000000000000000000000d7a9852f9acdc560e3fcd31c1113b3738da975e0"
  says: a well-formed order with another key's ECDSA signature passes the order-hash check and is refused after recovery
  for: [what, evidence-1]
- id: settlement-getter
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  fn: SETTLEMENT()(address)
  is: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  says: SETTLEMENT() names the settlement 0xf553d092
  for: [what, evidence-1, evidence-2]
- id: settlement-domain
  call: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  fn: domainSeparator()(bytes32)
  is: "0x0960f2d0acd976dfedd55faa7e70faa7a0d9733388dc151ad1df89b31016b646"
  says: the settlement's domain is the one the inbox hashes orders under (SETTLEMENT_DOMAIN_SEPARATOR)
  for: [what, notes]
- id: inbox-settlement-domain
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  fn: SETTLEMENT_DOMAIN_SEPARATOR()(bytes32)
  is: "0x0960f2d0acd976dfedd55faa7e70faa7a0d9733388dc151ad1df89b31016b646"
  says: the inbox carries the settlement's domain separator
  for: [what, notes]
- id: settlement-1271
  bytecode: "0xf553d092b50bdcbdded1a99af2ca29fbe5e2cb13"
  has: 631626ba7e
  says: the settlement code calls ERC-1271 for contract order owners
  for: [what, notes]
- id: operator-getter
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  fn: OPERATOR()(address)
  is: "0x3ef18599ee683f9d531b589e53c6fe67efe2ce41"
  says: OPERATOR() names the operator 0x3ef18599
  for: [evidence-2]
- id: presign-other
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef000000000000000000000000000000000000000000000000"
  from: "0x3ef18599ee683f9d531b589e53c6fe67efe2ce41"
  reverts_with: "0x1000902a"
  says: the pre-sign passthrough refuses even the operator
  for: [what, evidence-1]
- id: presign-beneficiary
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  data: "0xec6cb13f0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000004deadbeef000000000000000000000000000000000000000000000000"
  from: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  reverts_with: "GPv2: invalid uid"
  says: the beneficiary passes the passthrough's guard and reaches the settlement 0xf553d092, so the same act stays open by a direct call
  for: [what, action]
- id: transfer-other
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x000000000000000000000000000000000000dead"
  reverts_with: "0x1000902a"
  says: another caller is refused by the direct token call (error 0x1000902a naming the caller)
  for: [what]
- id: transfer-operator
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x3ef18599ee683f9d531b589e53c6fe67efe2ce41"
  is: "0x"
  says: the operator's direct token call passes
  for: [what, notes]
- id: transfer-beneficiary
  call: "0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb"
  data: "0x686dc359000000000000000000000000dac17f958d2ee523a2206206994597c13d831ec7000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000000000000000000000000000000000"
  from: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  is: "0x"
  says: the beneficiary's direct call passes
  for: [what]
- id: ben-account
  code: "0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1"
  is: delegation
  says: the beneficiary holds a 23-byte EIP-7702 delegation, which still recovers; real code is what stops it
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
  note: "tools/verify_card.py, another model, from --prepare: isValidSignature compares the recovery with the BENEFICIARY constant (other-key probe reverts 0x1000902a); setPreSignature passthrough lets the beneficiary alone reach settlement 0xf553d092"
  claims: "f6372074e0632ad477a7d540b86b8a21ae333ff2b053938a79d898df6f7f5dc2"
related: []
---



## What happens

This unverified order inbox signs settlement orders for one beneficiary key: its ERC-1271 check recovers ECDSA
over the order digest and compares it with the beneficiary, a code constant. If that account takes real code,
signed orders stop; the beneficiary can still pre-sign through the inbox.

## Evidence

- [The decompiled code](code/c18bd59638d5b73fbecb485fb67125168204b0d190b348afbed4737254610096.sol) recovers an
  ECDSA signer in isValidSignature, compares it with the beneficiary constant, and passes setPreSignature on for
  the beneficiary alone.
- [The contract](https://etherscan.io/address/0x6d8b8b08b64ea4da7538fa3b11e4dd2f0a8c94bb#code) is unverified; its
  constants name the settlement, the beneficiary and an operator.

## Reviewer notes

### Mechanism

A decompile (heimdall 0.9.2, at the block) shows isValidSignature (0x1626ba7e) taking a 449-byte signature (65
bytes of ECDSA, then the order), requiring the order's EIP-712 hash under the settlement's domain to equal the
hash argument (else 0x4a3797a9), recovering with the ecrecover precompile, and comparing the recovered address with
the constant beneficiary 0x69063ca6e3530a255317e0bd7aedb4bf35fb74b1 (else 0x1000902a, carrying an address).
A shorter signature is refused earlier on length (0xafcbc6a0). The code gates its direct token calls (callTransfer,
callApprove) on the beneficiary or the operator, and forwards setPreSignature (0xec6cb13f) to the settlement
0xf553d092 for the beneficiary alone. The settlement is a GPv2-style contract (domainSeparator, ERC-1271 for
contract owners) at another address than CoW Protocol's main settlement 0x9008d19f. Under EIP-8151 the
beneficiary's ECDSA signatures stop verifying once its account takes real code; pre-signing needs no signature.
The code has no SSTORE and no DELEGATECALL: nothing replaces the beneficiary.

### Checks

- Header facts at block 26,590,000; row 216 of the post-snapshot rows (#465, task #534), family `c18bd59638`.
- The beneficiary holds a 23-byte EIP-7702 delegation at the block, which still recovers under EIP-8151.
- The signed-path probe uses the all-zero order and a signature by private key 1; it passes the hash check and
  fails on the signer. The passthrough probes were read from eth_call at the block; a successful pre-signature
  would move state, so the probe stops at the settlement's uid check.

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the deployed code (task #728), with this address's own checks.
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): the other-key probe was refused on signature
  length (0xafcbc6a0), not on the signer; replaced by a well-formed order that reaches the signer comparison.
  "CoW" dropped (the settlement is not CoW's main one); getters, operator and passthrough-guard checks added;
  action reworded; the unbacked note on rows 204/215 moved to Questions.
- 2026-12-10: fradamt-agent:01a25ac4-782a (Claude): the finder's unbacked notes on sibling rows dropped; they made no claim of this card.
