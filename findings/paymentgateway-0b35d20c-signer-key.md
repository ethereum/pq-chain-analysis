---
id: paymentgateway-0b35d20c-signer-key
format: 2
title: "Payment gateway accepts orders one ECDSA key signs"
status: confirmed
severity: LOW
justification: "A forged signature only sets the terms of the payer's own payment; the owner can replace the key."
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0x0b35d20c9b45f1312f408768bee75150b2b8a80e"
  name: "PaymentGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0b35d20c9b45f1312f408768bee75150b2b8a80e#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xef16618254340dcdbba23540dc58938b96616893"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: liveness
action: "Check a post-quantum signature on orders in the next version."
evidence_level: source
checks:
- id: "recover"
  source: "0x0b35d20c9b45f1312f408768bee75150b2b8a80e"
  file: "src/PaymentGateway.sol"
  line: 250
  has: "address recovered = ECDSA.recover(digest, signature);"
  says: "_verifyPayment recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x0b35d20c9b45f1312f408768bee75150b2b8a80e"
  file: "src/PaymentGateway.sol"
  line: 251
  has: "if (recovered == address(0)) revert InvalidSignature();"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x0b35d20c9b45f1312f408768bee75150b2b8a80e"
  file: "src/PaymentGateway.sol"
  line: 167
  has: "function updateSigner"
  says: "updateSigner changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x0b35d20c9b45f1312f408768bee75150b2b8a80e"
  fn: "getSigner()(address)"
  is: "0x0986ad674f9d0b9af3e6895bdceeb3c7a71e4007"
  says: "The signer it keeps in storage is 0x0986ad674f9d0b9af3e6895bdceeb3c7a71e4007 at the block"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x0b35d20c9b45f1312f408768bee75150b2b8a80e"
  fn: "owner()(address)"
  is: "0xef16618254340dcdbba23540dc58938b96616893"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "signer-code"
  code: "0x0986ad674f9d0b9af3e6895bdceeb3c7a71e4007"
  is: "empty"
  says: "the signer's account has no code: an ECDSA key controls it"
  for:
  - notes
- id: "payer-pays"
  source: "0x0b35d20c9b45f1312f408768bee75150b2b8a80e"
  file: "src/PaymentGateway.sol"
  line: 86
  has: "IERC20(token).safeTransferFrom(msg.sender, receiver, amount);"
  says: "pay moves the caller's own tokens to the signed receiver"
  for:
  - justification
- id: "payer-pays-eth"
  source: "0x0b35d20c9b45f1312f408768bee75150b2b8a80e"
  file: "src/PaymentGateway.sol"
  line: 121
  has: "receiver.call{value: msg.value}"
  says: "payETH forwards the ETH the caller sends to the signed receiver"
  for:
  - justification
- id: "owner-live"
  nonce: "0xef16618254340dcdbba23540dc58938b96616893"
  min: 76
  says: "the owner account has sent 76 transactions: a live key"
  for:
  - justification
  - notes
sources:
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2aa6c-fa11-722c-9c9b-9765603d93a4, Anthropic Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _verifyPayment requires the stored codeless signer; pay and payETH move only the caller's own funds; live owner replaces the key"
  claims: "b11b907b924cafe908a550cb69af5204621e74af476d3edb3bfb163274987aee"
related:
- paymentgateway-0b35d20c-rotate-signer-before-migrating
---

## What happens

This gateway passes a customer's payment to a receiver when one stored key has signed the order with ECDSA. A quantum attacker who derives that key can make its own orders look genuine. A customer still has to send each payment.

## Evidence

- [_verifyPayment](https://etherscan.io/address/0x0b35d20c9b45f1312f408768bee75150b2b8a80e#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [updateSigner](https://etherscan.io/address/0x0b35d20c9b45f1312f408768bee75150b2b8a80e#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_verifyPayment (src/PaymentGateway.sol, line 223) recovers a signer on line 250 and tests it on line 251 against the signer it keeps in storage (getSigner() returns 0x0986ad674f9d0b9af3e6895bdceeb3c7a71e4007). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (src/PaymentGateway.sol, line 167) writes it. Rated LOW (exposure rubric): the signature only sets the terms of a payment that its sender makes with its own money. The path is live at the block: its guards are the deadline, a signature used once, a non-zero receiver and, for pay, the owner's token list; there is no pause, the signer has no code and the owner key that replaces it has sent transactions. The contract holds nothing between payments.

### Checks

- eth_getCode at block 26,700,000: 8,302 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xef16618254340dcdbba23540dc58938b96616893
- Sourcify for 0x0b35d20c9b45f1312f408768bee75150b2b8a80e: verified, name PaymentGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the guards of pay and payETH and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and nothing held can be taken).