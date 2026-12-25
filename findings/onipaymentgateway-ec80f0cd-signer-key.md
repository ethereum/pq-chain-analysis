---
id: onipaymentgateway-ec80f0cd-signer-key
format: 2
title: "Payment gateway checks its orders with one forgeable ECDSA signature"
status: confirmed
severity: LOW
justification: "Forging it only changes the terms of the payer's own order; the owner can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f"
  name: "OniPaymentGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x7fa69b3bedc4f45cc9b5191b99dcfd23c06a2a1d"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a gateway that checks its orders with a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f"
  file: "OniPaymentGateway.sol"
  line: 695
  has: "_recoverSigner(hashMessage, signature) == _signer,"
  says: "_validate recovers a signer with ECDSA"
  for: [evidence-1, what, justification, action, notes]
- id: "no-1271-legacy"
  bytecode: "0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f"
  has: "20c13b0b"
  absent: true
  says: "the code holds no legacy isValidSignature selector"
  for: [evidence-1, what, notes]
- id: "setter"
  source: "0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f"
  file: "OniPaymentGateway.sol"
  line: 738
  has: "function updateSigner"
  says: "updateSigner changes the signer"
  for: [evidence-2, what, notes]
- id: "signer"
  call: "0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f"
  fn: "signer()(address)"
  is: "0xbcdbdc4d03a6297725e4863ac3e9444973a58e53"
  says: "The signer it keeps in storage is 0xbcdbdc4d03a6297725e4863ac3e9444973a58e53 at the block"
  for: [what, notes]
- id: "set-signer"
  call: "0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f"
  data: "0xa7ecd37e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x7fa69b3bedc4f45cc9b5191b99dcfd23c06a2a1d"
  is: "0x"
  says: "the owner can store another signer"
  for: [evidence-2, justification, action, notes]
- id: "set-signer-other"
  call: "0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f"
  data: "0xa7ecd37e0000000000000000000000000000000000000000000000000000000000000001"
  from: "0x000000000000000000000000000000000000dead"
  reverts: true
  says: "another account cannot"
  for: [evidence-2, justification, action, notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa88-4e6a-75cd-9c41-c63958542b59, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Claims hold on the re-run checks: payment gateway checks its orders with one forgeable ECDSA signature."
  claims: "a0da70fa15274da4a0dd287b9ca5c44aa42ee06c0c156c3eb74237ab6d0aafae"
related:
- onipaymentgateway-ec80f0cd-rotate-signer-before-migrating
---

## What happens

This gateway takes a payer's own payment for an order that one stored key signed with ECDSA. A quantum attacker who derives that key can sign itself an order at a price it chooses. Other people's funds aren't exposed.

## Evidence

- [_validate](https://etherscan.io/address/0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f#code) recovers the signature with ecrecover and accepts only the stored signer.
- The [owner](https://etherscan.io/address/0x7fa69b3bedc4f45cc9b5191b99dcfd23c06a2a1d) can store another key, which still signs with ECDSA.

## Reviewer notes

### Mechanism

payViaGateway builds a hash of its arguments, and _validate (OniPaymentGateway.sol 686) recovers its signer with ecrecover (695), requires the stored _signer and marks the signature used. The payment comes from the caller. updateSigner (738) is the owner's. The signed path is live: the signer is set and payViaGateway is open to any account. Rated LOW (exposure rubric): nothing held can be taken through the check.

### Checks

- eth_getCode at block 26,700,000: 9,460 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0x7fa69b3bedc4f45cc9b5191b99dcfd23c06a2a1d
- Sourcify for 0xec80f0cd2d1c45593572a33a07dfeb05c6af6c2f: verified, name OniPaymentGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: another person's tokens: the caller pays.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: checked for #5227; signed-path state recorded.
