---
id: checkoutx-a81e4aef-rotate-signer-before-migrating
format: 2
title: Uninitialized CheckoutX would refuse invoices once its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'Nothing breaks today: no signer is set. Once set up, a signer moving to real code stops counting
  until replaced.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  name: CheckoutX
  code: verified
  code_url: https://etherscan.io/address/0xa81e4aef8748b26cb58dcb4167595974c7e534b4#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the invoice signer with setInvoiceSigner before that account moves to real code, if this contract
  is ever initialized.
evidence_level: source
checks:
- id: entry
  source: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  file: src/CheckoutX.sol
  line: 59
  has: _payWithInvoice(invoiceId, merchantId, invoiceType, amount, minAmount, maxAmount, expiresAt, signature);
  says: payWithInvoice passes the invoice and signature to _payWithInvoice
  for:
  - what
- id: verify-call
  source: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  file: src/core/CheckoutXOrchestrator.sol
  line: 34
  has: _verifyInvoice(invoiceId, merchantId, invoiceType, amount, minAmount, maxAmount, expiresAt, signature);
  says: the payment checks the invoice signature before any transfer
  for:
  - what
- id: recover
  source: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  file: src/modules/InvoiceAuth/InvoiceAuthModule.sol
  line: 51
  has: address recovered = hash.toEthSignedMessageHash().recover(signature);
  says: the invoice signature is recovered with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  file: src/modules/InvoiceAuth/InvoiceAuthModule.sol
  line: 53
  has: if (recovered != _invoiceSigner) {
  says: the recovered address must equal the stored invoice signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: no1271
  bytecode: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  has: 1626ba7e
  absent: true
  says: the runtime code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - justification
  - what
- id: no1271-legacy
  bytecode: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  has: 20c13b0b
  absent: true
  says: nor the legacy isValidSignature(bytes,bytes) selector
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  file: src/CheckoutX.sol
  line: 72
  has: function setInvoiceSigner(address signer) external onlyOwner {
  says: setInvoiceSigner replaces the signer and only the owner can call it
  for:
  - action
  - evidence-2
  - justification
  - what
- id: writer
  source: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  file: src/modules/InvoiceAuth/InvoiceAuthModule.sol
  line: 17
  has: _invoiceSigner = signer;
  says: _setInvoiceSigner writes the stored invoice signer
  for:
  - action
  - evidence-2
  - justification
- id: signer
  call: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  fn: invoiceSigner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no invoice signer is set at the block
  for:
  - evidence-3
  - justification
  - what
- id: owner
  call: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  fn: owner()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no owner is set at the block
  for:
  - evidence-2
  - justification
  - what
- id: init-slot
  storage: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the Initializable flag is zero: initialize has never run'
  for:
  - evidence-3
  - justification
  - what
- id: init-open
  call: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  data: '0xbe2030940000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001'
  from: '0x000000000000000000000000000000000000dead'
  is: 0x
  says: initialize succeeds for an arbitrary caller at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: init-owner
  source: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  file: src/CheckoutX.sol
  line: 17
  has: __Ownable_init(msg.sender);
  says: initialize makes its caller the owner
  for:
  - action
- id: init-signer
  source: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  file: src/CheckoutX.sol
  line: 22
  has: _invoiceSigner = invoiceSigner;
  says: initialize sets the invoice signer from its argument
  for:
  - action
- id: pay-reverts
  call: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  data: '0x4ed4008e000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x000000000000000000000000000000000000dead'
  reverts_with: '0x2f34e156'
  says: an invoice payment call reverts with MerchantNotActive at the block
  for:
  - what
- id: ecrecover-src
  source: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the library calls the ecrecover precompile with all gas
  for:
  - notes
- id: transfer-after
  source: '0xa81e4aef8748b26cb58dcb4167595974c7e534b4'
  file: src/core/CheckoutXOrchestrator.sol
  line: 49
  has: _transferFrom(msg.sender, merchantWallet, payout);
  says: the token payout happens after the signature check
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-a81e4aef, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-130, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated INFORMATIONAL (PQ-17, migration-notice): CheckoutX at this address is dormant and never
    initialized. At block 26,438,999 the Initializable slot, owner and invoiceSigner are zero and initialize succeeds
    from any caller; payWithInvoice checks ECDSA.recover against the stored invoice signer with no ERC-1271 path,
    and setInvoiceSigner is owner-only. A signer account taking real code stops recovering until replaced, an EIP-7702
    delegation keeps working; payWithInvoice currently reverts MerchantNotActive. Refuter agreed; no correction.'
- who: "reader-130"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All claims hold: CheckoutX is uninitialized with open initialize; payWithInvoice recovers ECDSA against stored invoiceSigner, setInvoiceSigner is onlyOwner, no ERC-1271 selector; dormant."
  claims: "3a8b753733add9469d55a1d224f2581e2efe1e4906a11b42189cb97c8c300a22"
related: []
---

## What happens

CheckoutX takes invoice payments with an ECDSA signature matched to its stored signer. It was never initialized: no signer or owner is set, initialize is open, and a payment reverts. If set up, a signer whose account takes real code is refused until replaced; an EIP-7702 delegation still works.

## Evidence

- The [source](https://etherscan.io/address/0xa81e4aef8748b26cb58dcb4167595974c7e534b4#code) recovers the invoice signature with ECDSA and requires the stored signer; it never asks that account.
- [setInvoiceSigner](https://etherscan.io/address/0xa81e4aef8748b26cb58dcb4167595974c7e534b4#code) replaces the stored signer and only the owner can call it; at the block the owner is zero.
- The contract was never initialized: [invoiceSigner](https://etherscan.io/address/0xa81e4aef8748b26cb58dcb4167595974c7e534b4#readContract) returns zero and initialize is still open to any caller.

## Reviewer notes

### Mechanism

payWithInvoice (CheckoutX.sol, line 49) calls _payWithInvoice (CheckoutXOrchestrator.sol, line 11), which checks the pause flag and that the merchant is active, then calls _verifyInvoice (line 34). _verifyInvoice (InvoiceAuthModule.sol, line 21) hashes the invoice fields with this address and chain id, recovers the signature through OZ ECDSA (hash.toEthSignedMessageHash().recover, line 51) and reverts InvalidInvoiceSignature unless recovered == _invoiceSigner (line 53). _invoiceSigner is written by _setInvoiceSigner (InvoiceAuthModule.sol, line 17), called only by setInvoiceSigner (CheckoutX.sol, line 72, onlyOwner); initialize (CheckoutX.sol, lines 12-24) also writes it directly. Neither ERC-1271 selector is in the runtime code. At block 26,438,999 the Initializable slot reads 0, owner() and invoiceSigner() return zero, initialize succeeds for any caller, and payWithInvoice reverts MerchantNotActive (no merchant can be registered while owner is zero). Under EIP-8151 ecrecover returns nothing for an account with real code, so a signer that moves to real code stops matching until replaced with setInvoiceSigner; an EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with real code: neither selector is in the runtime code and _verifyInvoice compares the recovered address without testing its code.
- Ruled out: a fixed signer with no way to replace it: setInvoiceSigner (onlyOwner) calls _setInvoiceSigner, which writes _invoiceSigner.
- Ruled out: a live owner who can rotate the signer at the block: owner() is zero; the other writer is initialize, which has never run and is still open to any caller.
- Ruled out: a fixed gas amount in the code: the recovery goes through OZ ECDSA.recover, which calls the ecrecover precompile with no gas limit.
- Ruled out: a direct payment path around the signature check: _verifyInvoice runs before the token transfers in _payWithInvoice, and no other external function transfers tokens.
- Ruled out: removal as an unused implementation: the address is not a proxy, the row records one copy, and the study's tables list no other copy; this is the full standalone contract, not implementation-only code, and its initialize is still open, so it is dormant here rather than closed.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
