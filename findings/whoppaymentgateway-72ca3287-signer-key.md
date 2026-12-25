---
id: whoppaymentgateway-72ca3287-signer-key
format: 2
title: "Payment gateway accepts orders signed with one forgeable ECDSA key"
status: confirmed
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
  whose: operator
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
  - action
  - what
  - evidence-1
  - justification
- id: "payer-is-sender"
  source: "0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14"
  file: "src/WhopPaymentGateway.sol"
  lines: [46, 47]
  has: "else if (msg.sender != _subscriptionExecutor) revert AccessDenied();"
  says: "a payment pays from its sender, unless the subscription executor sends it for a named payer"
  for:
  - what
  - justification
  - notes
- id: "no-executor"
  storage: "0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14"
  slot: "0x0000000000000000000000000000000000000000000000000000000000000002"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000"
  says: "the subscription executor slot holds the zero address, so no call can pay for a named payer"
  for:
  - what
  - justification
  - notes
- id: "set-executor"
  source: "0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14"
  file: "src/WhopPaymentGateway.sol"
  line: 64
  has: "function setSubscriptionExecutor(address subscriptionExecutor)"
  says: "the owner can name a subscription executor"
  for:
  - notes
- id: "owner-withdraws"
  source: "0x72ca32879941a51b089f6ace3dd8f13dd8bf6c14"
  file: "src/WhopPaymentGateway.sol"
  line: 135
  has: "if (withdrawer != owner()) revert NotOwner();"
  says: "only the owner withdraws what the gateway keeps as its fee"
  for:
  - what
  - whose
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
reviews:
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: processPayment pays from its sender while the executor slot is zero (lines 46-47), recovers the signer at line 124, and only the owner withdraws the fees (line 135)"
  claims: "52fbcf3cb5f52000ba2d208230757961af013a7c0e0843c9e97abe3af28eaf95"
- who: "skylenet:T-01a2a9d6-d585-73dd-b8ea-0941e25e8cda, Anthropic Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every claim holds: processPayment pays from its sender while the executor slot is zero (lines 46-47), recovers the signer at line 124, and only the owner withdraws the fees (line 135)"
  claims: "0d684430eec18a8584491c4a5c8b58db1a00091f9a377993cdc58da66c5a0c0a"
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

processPayment (WhopPaymentGateway.sol 44) checks _confirmPaymentSignature (112) and splits msg.value or the payer's tokens between the order's recipients; the rest stays here as the gateway's fee, which withdraw functions send to the owner. A forged order can name a zero fee. A payment for a named payer, which pulls that payer's approved tokens, needs the subscription executor as sender; its slot holds the zero address, so the payer is always the sender, until the owner names an executor (setSubscriptionExecutor). Rated LOW (exposure rubric): the check guards nothing the contract holds.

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
- 2026-12-24: confirmed by a second reader at block 26,700,000: the named-payer path needs a subscription executor, and none is set; whose set to operator (its fees); LOW kept.
