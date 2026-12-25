---
id: paymentgateway-0dab3c67-signer-key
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
  address: "0x0dab3c67829223f0293112abd9c07cb5b2141062"
  name: "PaymentGateway"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x0dab3c67829223f0293112abd9c07cb5b2141062#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xa3f18cd89ef2f5b6dc4fbf547df393ec53ec97ab"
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
  source: "0x0dab3c67829223f0293112abd9c07cb5b2141062"
  file: "mvp-solidity-contracts/src/PaymentGateway.sol"
  line: 194
  has: "address recovered = ECDSA.recover(digest, signature);"
  says: "_verifyPayment recovers a signer with ECDSA"
  for:
  - evidence-1
  - what
- id: "match"
  source: "0x0dab3c67829223f0293112abd9c07cb5b2141062"
  file: "mvp-solidity-contracts/src/PaymentGateway.sol"
  line: 195
  has: "if (recovered == address(0)) revert InvalidSignature();"
  says: "the recovered address must be the signer it keeps in storage"
  for:
  - evidence-1
  - what
- id: "setter"
  source: "0x0dab3c67829223f0293112abd9c07cb5b2141062"
  file: "mvp-solidity-contracts/src/PaymentGateway.sol"
  line: 127
  has: "function updateSigner"
  says: "updateSigner changes the signer"
  for:
  - evidence-2
  - what
  - justification
  - action
- id: "signer"
  call: "0x0dab3c67829223f0293112abd9c07cb5b2141062"
  fn: "getSigner()(address)"
  is: "0x375de46e940089333639a2f6f8cd8d0ae0e082df"
  says: "The signer it keeps in storage is 0x375de46e940089333639a2f6f8cd8d0ae0e082df at the block"
  for:
  - what
  - justification
  - action
- id: "owner-now"
  call: "0x0dab3c67829223f0293112abd9c07cb5b2141062"
  fn: "owner()(address)"
  is: "0xa3f18cd89ef2f5b6dc4fbf547df393ec53ec97ab"
  says: "the owner at the block, one account"
  for:
  - justification
  - notes
- id: "signer-code"
  code: "0x375de46e940089333639a2f6f8cd8d0ae0e082df"
  is: "empty"
  says: "the signer's account has no code: an ECDSA key controls it"
  for:
  - notes
- id: "payer-pays"
  source: "0x0dab3c67829223f0293112abd9c07cb5b2141062"
  file: "mvp-solidity-contracts/src/PaymentGateway.sol"
  line: 70
  has: "IERC20(token).safeTransferFrom(msg.sender, receiver, amount);"
  says: "pay moves the caller's own tokens to the signed receiver"
  for:
  - justification
- id: "payer-pays-eth"
  source: "0x0dab3c67829223f0293112abd9c07cb5b2141062"
  file: "mvp-solidity-contracts/src/PaymentGateway.sol"
  line: 95
  has: "receiver.call{value: msg.value}"
  says: "payETH forwards the ETH the caller sends to the signed receiver"
  for:
  - justification
- id: "owner-live"
  nonce: "0xa3f18cd89ef2f5b6dc4fbf547df393ec53ec97ab"
  min: 9
  says: "the owner account has sent 9 transactions: a live key"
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
  claims: "a45969f5b7ad1ca5a1dc831ea705db4ffd2b43f6459d6f450e10d201e2057d30"
related:
- paymentgateway-0dab3c67-rotate-signer-before-migrating
---

## What happens

This gateway passes a customer's payment to a receiver when one stored key has signed the order with ECDSA. A quantum attacker who derives that key can make its own orders look genuine. A customer still has to send each payment.

## Evidence

- [_verifyPayment](https://etherscan.io/address/0x0dab3c67829223f0293112abd9c07cb5b2141062#code) recovers the signature with ECDSA and accepts only the signer it keeps in storage.
- [updateSigner](https://etherscan.io/address/0x0dab3c67829223f0293112abd9c07cb5b2141062#code) changes the signer; only the owner can call it.

## Reviewer notes

### Mechanism

_verifyPayment (mvp-solidity-contracts/src/PaymentGateway.sol, line 164) recovers a signer on line 194 and tests it on line 195 against the signer it keeps in storage (getSigner() returns 0x375de46e940089333639a2f6f8cd8d0ae0e082df). Neither isValidSignature selector is in the code, so that account is never asked. updateSigner (mvp-solidity-contracts/src/PaymentGateway.sol, line 127) writes it. Rated LOW (exposure rubric): the signature only sets the terms of a payment that its sender makes with its own money. The path is live at the block: its guards are the deadline, a signature used once, a non-zero receiver and, for pay, the owner's token list; there is no pause, the signer has no code and the owner key that replaces it has sent transactions. The contract holds nothing between payments.

### Checks

- eth_getCode at block 26,700,000: 9,970 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xa3f18cd89ef2f5b6dc4fbf547df393ec53ec97ab
- Sourcify for 0x0dab3c67829223f0293112abd9c07cb5b2141062: verified, name PaymentGateway
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Ruled out: a way to pass the check without the key: each path above compares the recovered address.
- Checks taken over from the PQ-17 card on the same address, re-read at block 26,700,000.

### History

- 2026-12-24: scaffolded by tools/new_finding.py at block 26700000.

- 2026-12-24: confirmed by a second reader: the guards of pay and payETH and the owner read at the block; LOW kept (exposure rubric, step 3: one known operator changes a setting, and nothing held can be taken).