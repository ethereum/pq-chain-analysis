---
id: whoppaymentgateway-72ca3287-signer-key
format: 2
title: "Payment gateway accepts orders signed with one forgeable ECDSA key"
status: candidate
severity: LOW
justification: "Forging an order only spends the payer's own money; the owner can swap the signer."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14"
  name: "WhopPaymentGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xb8b5e97cd110406b692ce756e2818b88b2751fbc"
value:
  usd: 19467
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Deploy a gateway that checks orders with a post-quantum signature."
evidence_level: source
checks:
- id: "recover"
  source: "0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14"
  file: "src/WhopPaymentGateway.sol"
  line: 124
  has: ").toEthSignedMessageHash().recover(payment.v, payment.r, payment.s) !="
  says: "_confirmPaymentSignature recovers a signer with ECDSA"
  for:
  - what
  - evidence-1
  - justification
- id: "no-1271"
  bytecode: "0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14"
  has: "1626ba7e"
  absent: true
  says: "the code holds no ERC-1271 isValidSignature selector"
  for:
  - notes
- id: "setter"
  source: "0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14"
  file: "src/WhopPaymentGateway.sol"
  line: 60
  has: "function setSigner"
  says: "setSigner changes the signer"
  for:
  - evidence-2
  - justification
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews: []
related:
- whoppaymentgateway-72ca3287-rotate-signer-before-migrating
---

## What happens

This gateway passes payments on to sellers when one stored key signed the order with ECDSA. A quantum attacker who derives that key can make up orders, but each one is paid by whoever sends it. The balance held here leaves by the owner's own calls.

## Evidence

- [The gateway](https://etherscan.io/address/0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14#code) recovers the order's signer with ECDSA and requires the stored signer.
- The owner can [change the signer](https://etherscan.io/address/0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14#code), who still signs with ECDSA.

## Reviewer notes

### Mechanism

processPayment (WhopPaymentGateway.sol 44) checks _confirmPaymentSignature (112) and splits msg.value or the payer's tokens between the order's recipients; the rest stays here as the gateway's fee, which withdraw functions send to the owner. A forged order can name a zero fee. Rated LOW (exposure rubric): the check guards nothing the contract holds.

### Checks

- eth_getCode at block 26,700,000: 6,705 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xb8b5e97cd110406b692ce756e2818b88b2751fbc
- Sourcify for 0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14: verified, name WhopPaymentGateway
- value at block 26,700,000: 12.48 ETH + 1 priced token = $19,467
- Ruled out: a payout of held funds on this signature: none.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.
