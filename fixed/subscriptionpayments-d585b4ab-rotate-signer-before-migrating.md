---
id: subscriptionpayments-d585b4ab-rotate-signer-before-migrating
format: 2
title: Subscription payments stop when the invoice signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Payments stop once the signer key's account holds real code; the owner can install a new key before
  that.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  name: SubscriptionPayments
  code: verified
  code_url: https://etherscan.io/address/0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5#code
  copies: 3
  family: 3d3b16b8aa8e255f5e0d0ca2d28104a2
  upgradeable: 'no'
  admin: '0x408444aa9a0a51da8f267937422b60b17b9ef7e8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Install a fresh invoice signer key with updateInvoiceSigner before the signer's account takes real code.
evidence_level: source
checks:
- id: collect-sig
  source: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 184
  - 189
  has: ECDSA.recover(digest, signature)
  says: the token payment path recovers the signature with ECDSA and compares it with the stored invoice signer
    key
  for:
  - evidence-1
  - justification
  - what
- id: eth-sig
  source: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 259
  - 264
  has: ECDSA.recover(digest, signature)
  says: the ETH payment path recovers the signature with ECDSA and compares it with the stored invoice signer key
  for:
  - evidence-1
  - justification
  - what
- id: rotate
  source: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 308
  - 327
  has: function updateInvoiceSigner(
  says: the owner-only updateInvoiceSigner installs a new invoice signer key and bumps the epoch inside the signed
    digest
  for:
  - action
  - justification
  - what
- id: collect-caller
  source: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 144
  - 146
  has: msg.sender != invoiceSigner
  says: token invoices are collected by the signer's own account, so no third party relays that path
  for:
  - notes
- id: who-pays
  source: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 195
  - 199
  has: safeTransferFrom(
  says: the token payment moves from the subscriber's own balance to the treasury
  for:
  - whose
- id: eth-takes
  source: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 236
  - 238
  has: msg.value != amount
  says: the ETH payment is the subscriber's own sent ETH, not contract-held funds
  for:
  - whose
- id: eth-forward
  source: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 270
  - 275
  has: payable(paymentTreasury).call
  says: the ETH payment is forwarded straight to the stored treasury
  for:
  - notes
- id: signer-key
  call: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  fn: invoiceSigner()(address)
  is: '0x5cd4b1ea51a0904433843ea42c30ae56ade90fee'
  says: the stored invoice signer at the block is the address the real payment's signature recovered
  for:
  - what
- id: owner-key
  call: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  fn: owner()(address)
  is: '0x408444aa9a0a51da8f267937422b60b17b9ef7e8'
  says: only this owner account may install a new invoice signer key
  for:
  - action
  - justification
  - what
- id: owner-code
  code: '0x408444aa9a0a51da8f267937422b60b17b9ef7e8'
  is: empty
  says: the owner is an ordinary account, not a contract nobody can reach
  for:
  - notes
- id: owner-nonce
  nonce: '0x408444aa9a0a51da8f267937422b60b17b9ef7e8'
  min: 1
  says: the owner has sent transactions, so the rotation path is open today
  for:
  - action
- id: signer-code
  code: '0x5cd4b1ea51a0904433843ea42c30ae56ade90fee'
  is: empty
  says: the signer key's account is an ordinary account today, so the notice is about a future migration
  for:
  - notes
- id: signer-nonce
  nonce: '0x5cd4b1ea51a0904433843ea42c30ae56ade90fee'
  min: 1
  says: the signer key is a live account that signs invoices today
  for:
  - notes
- id: epoch
  call: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  fn: signerEpoch()(uint256)
  is: 0
  says: the epoch reads 0, and only a rotation bumps it, so the deployment key is still the one in place
  for:
  - notes
- id: bps
  call: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  fn: paymentBps()(uint16)
  is: 10000
  says: the payment rate parameter reads 10,000 of 10,000 at the block, so a token invoice can cover a whole balance
  for:
  - notes
- id: treasury
  call: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  fn: treasury()(address)
  is: '0x3f148e742feb89b6b689f3b58cf418ac57eb6605'
  says: payments are forwarded to this stored treasury address
  for:
  - notes
- id: last-payment
  tx: '0x7952284e7aedd9a2ecd3a65625a03f10e95c1a6e6a37f4fb407a98554ae30751'
  to: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  ok: true
  says: a real payment transaction called this contract and succeeded
  for:
  - evidence-2
- id: payment-event
  logs: '0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5'
  topic: '0x5300676a38cf1038ce16bd5a195193aecb910fa028dc39f38277b76c91b6151a'
  from: 26415691
  to: 26415691
  count: 1
  says: the contract emitted its payment event in that transaction's block
  for:
  - evidence-2
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d585b4ab, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-88, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: SubscriptionPayments (verified source): both payment collection paths (collect, collectETH) require
    a signature whose plain ECDSA recovery equals the stored invoiceSigner, with no ERC-1271 selector in the runtime
    code and updateInvoiceSigner (owner-only, renounce disabled, signerEpoch 0) as the only key writer. Re-rated
    LOW to INFORMATIONAL: PQ-17 migration notice — payments stop once the signer key''s account takes real code,
    until the owner (a distinct live EOA, 22 transactions) installs a new key; an EIP-7702 delegation keeps working.
    Path open: the only 90-day call is a collectETH payment (block 26,415,691, PaymentCollected) sent by the owner
    address as its own subscriber; the ERC-20 collect path''s live use is unproven (the owner-set supportedTokens
    mapping is log-only — stated). The row stands for 3 same-code addresses (no other copy named in the dossier;
    noted in the card). 0 ETH held. Author and refuter agree (23 re-run checks); no correction to the draft.'
- who: "reader-88"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Both paths revert unless ECDSA.recover(digest,sig) equals the stored invoiceSigner, with no ERC-1271 branch; only owner updateInvoiceSigner can rotate the key; a real payment shows the path live."
  claims: "4b528b03fe546d6b0eb6c0a6b2a3709ba1ba95de5067af233f4308e1a4f7ceac"
related: []
---

## What happens

This contract collects subscription payments: both collection paths need a signature from the stored invoice signer key. When that key's account takes real code, the signature check fails and payments stop; an EIP-7702 delegation keeps working. Only the contract's owner can install a new key.

## Evidence

- [Both collection paths](https://etherscan.io/address/0xd585b4ab9d002a9b2e44ef0a40e914fef6c06ca5#code) require a signature that recovers to the stored invoice signer key and revert otherwise.
- [A real payment through this contract succeeded](https://etherscan.io/tx/0x7952284e7aedd9a2ecd3a65625a03f10e95c1a6e6a37f4fb407a98554ae30751).

## Reviewer notes

### Mechanism

collect and collectETH hash the invoice with EIP-712, signerEpoch included, and revert unless the signature recovers to the stored invoiceSigner (lines 184-189, 259-264). collect may only be called by the invoice signer's own account (lines 144-146); collectETH is called by the subscriber, who sends the ETH with the invoice. Both move the money straight to the stored treasury (lines 195-199, 270-275), so payments do not rest in the contract. updateInvoiceSigner (lines 308-327) is owner-only: it installs a new key and bumps signerEpoch, so invoices pending across a rotation stop verifying. At the pinned block the stored key is 0x5cd4b1ea51a0904433843ea42c30ae56ade90fee (an ordinary account, 12 transactions sent) and the owner is 0x408444aa9a0a51da8f267937422b60b17b9ef7e8 (also an ordinary account, 22 transactions sent, renounceOwnership disabled, no pending owner change), so a live owner can rotate; the epoch reads 0, so the deployment key is still in place. Under EIP-8151, once that key's account takes real code, the recovery comes back empty and both paths revert; an EIP-7702 delegation still recovers. Other guards on the path, read at the block: the invoice deadline, a per-subscriber nonce, the owner-set token list and an amount fixed at paymentBps of the subscriber's balance (the rate reads 10,000 of 10,000); none closes the signed path. The one payment in the 90 days before the block was collectETH, sent by the owner address as its own subscriber.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: No second way to ask a signer with code: the only recovery is the precompile call inside the ECDSA library, which has no ERC-1271 branch, and no signature-registry helper is imported.
- Ruled out: No payment moves without the signature: the only money-moving functions are collect and collectETH, and each checks the signature in the same call that moves the money, so no signature is re-checked later on chain.
- Ruled out: The signed path is open: a real payment succeeded shortly before the block, and no pause, flag or closed window stands on either path.
- Ruled out: The stored key is not unset and not already code: it reads as a live ordinary account at the block, the same address the real payment's signature recovered.
- Ruled out: The row stands for 3 addresses running this code; the header facts and every state read here are this address's own, and the dossier names no other copy, so no other address is judged on this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
