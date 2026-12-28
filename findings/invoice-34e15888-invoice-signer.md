---
id: invoice-34e15888-invoice-signer
format: 2
title: BitPay Invoice trusts one ECDSA quote key a quantum attacker could forge
status: confirmed
severity: MEDIUM
justification: "One forged key marks invoices as paid on any terms; the code can't change, so the fix is a new deployment."
category: quantum-exposure
pattern: PQ-4
study: top-callers-classification
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x34e158883efc81c5d92fde785fba48db738711ee'
  name: Invoice
  project: bitpay
  code: verified
  code_url: https://etherscan.io/address/0x34e158883efc81c5d92fde785fba48db738711ee#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2730ef3c0c180e7f7bcfca249c757421b208e333'
value:
  usd: 13
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
action: Retire the contract, or deploy a replacement verifying quotes via ERC-1271 or a post-quantum scheme with
  a post-quantum owner.
evidence_level: source
checks:
- id: c2
  source: '0x34e158883efc81c5d92fde785fba48db738711ee'
  file: Invoice.sol
  line: 59
  has: require(ecrecover(payloadHash, v, r, s) == quoteSigner, "Signature mismatch for quote");
  says: validatePayment requires the quote to ECDSA-recover to quoteSigner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: c3
  source: '0x34e158883efc81c5d92fde785fba48db738711ee'
  file: Invoice.sol
  line: 102
  has: function setSigner(address newQuoteSigner) public isAdmin {
  says: owner can replace the quote signer
  for:
  - action
  - evidence-3
  - justification
  - what
- id: p1
  source: '0x34e158883efc81c5d92fde785fba48db738711ee'
  file: Invoice.sol
  has: require(token.safeTransferFrom(msg.sender, address(this), value), "Transfer must succeed");
  line: 81
  says: pay pulls the payer's tokens into the contract
  for:
  - what
  - whose
- id: w1
  source: '0x34e158883efc81c5d92fde785fba48db738711ee'
  file: Invoice.sol
  has: function withdraw(address tokenContract) public isAdmin {
  line: 92
  says: withdraw is owner-only
  for:
  - evidence-2
  - justification
  - what
- id: m1
  source: '0x34e158883efc81c5d92fde785fba48db738711ee'
  file: Invoice.sol
  has: require(msg.sender == owner, "Must be the contract owner");
  line: 88
  says: isAdmin checks the caller is the owner
  for:
  - evidence-2
- id: a1
  source: '0x34e158883efc81c5d92fde785fba48db738711ee'
  file: Invoice.sol
  has: function setAdmin(address newAdmin) public isAdmin {
  line: 105
  says: owner can transfer ownership
  for:
  - what
- id: team
  ref: "https://github.com/bitpay/bitcore/blob/c46fe994c7f7f18ffc03b0bbdae1cb797dd49740/packages/bitcore-node/src/providers/chain-state/evm/abi/invoice.ts"
  says: "BitPay's own bitcore repository publishes the interface of this Invoice contract, quoteSigner and pay included"
  for: [project, what, notes]
- id: owner
  call: "0x34e158883efc81c5d92fde785fba48db738711ee"
  fn: "owner()(address)"
  is: "0x2730ef3c0c180e7f7bcfca249c757421b208e333"
  says: "the owner"
  for: [notes]
- id: quote-signer
  call: "0x34e158883efc81c5d92fde785fba48db738711ee"
  fn: "quoteSigner()(address)"
  is: "0x2730ef3c0c180e7f7bcfca249c757421b208e333"
  says: "the quote signer is the same account"
  for: [notes]
- id: signer-code
  code: "0x2730ef3c0c180e7f7bcfca249c757421b208e333"
  is: "empty"
  says: "that account has no code"
  for: [notes]
- id: no-upgrade
  selector: "0x34e158883efc81c5d92fde785fba48db738711ee"
  fn: "upgradeToAndCall(address,bytes)"
  absent: true
  says: "the code has no upgrade function"
  for: [justification, action, notes]
sources:
- study: top-callers-classification
  who: hand classification (Claude Opus agents reading verified source and bytecode)
  date: 2026-11-04
  by: ai-assisted
  verdict: reported
  rating: ''
- study: top-callers-classification
  who: Review07 (registry review)
  date: 2026-11-17
  by: ai-assisted
  verdict: confirmed
  rating: LOW
reviews:
- who: "skylenet:T-01a26d6e-b342-73c9-916e-f51c5f3dc32d, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: whose=users holds: pay pulls the payer's tokens into the contract, and the new check re-ran ok at the block; the rest of the card is unchanged and its checks re-ran ok."
  claims: "a0a3430731521af1abfdf4053cd0b6d2b1e594e7f9b86a83b7f72ac95f8403f6"
- who: "CPerezz:census-01a28342-StampF, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Fixes landed: project check (BitPay's repo ref), owner/quoteSigner/signer-code and no-upgrade checks ok; July sentence dropped; setSigner takes only an ECDSA key, so MEDIUM (new deployment) holds"
  claims: "d7209cee560a4c7c3828f5189d3a98c01c848e2bb274c6aeb99ad947b7c15c7f"
related: []
---

## What happens

The contract takes ETH or token payments for BitPay invoices and marks an invoice paid only with a quote that ECDSA recovers to quoteSigner. A quantum attacker who recovers the signer key forges quotes; holding the owner key, it calls withdraw, setSigner and setAdmin.

## Evidence

- [validatePayment](https://etherscan.io/address/0x34e158883efc81c5d92fde785fba48db738711ee#code) requires ecrecover of the quote hash to equal quoteSigner.
- [withdraw](https://etherscan.io/address/0x34e158883efc81c5d92fde785fba48db738711ee#code) is guarded by isAdmin, which checks msg.sender against the owner.
- [setSigner](https://etherscan.io/address/0x34e158883efc81c5d92fde785fba48db738711ee#code) lets the owner replace the quote signer.

## Reviewer notes

### Mechanism

pay (lines 64-85) calls validatePayment (lines 42-61), which requires an unpaid payload (53), an unexpired quote (54), a hash match (58) and ecrecover(prefixed keccak(value, gasPrice, expiration, payload, tokenContract)) == quoteSigner (59). Then the token is pulled with safeTransferFrom (81) or msg.value is used, isPaid[payload] is set (83) and PaymentAccepted emitted. isValidPayment (38) has the same check as a view. withdraw (92-100) sends the contract's whole ETH or token balance to owner under the isAdmin modifier (88). setSigner (102) and setAdmin (105) are also owner-only. On-chain, owner() equals quoteSigner(), an EOA, so one ECDSA key controls both quotes and funds. One forged key therefore reaches both. Rated MEDIUM (exposure rubric, step 3): pay still accepts any quote its signer signs, and the fix is a new deployment.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A forged quote moves only the payer's own funds into the contract; it cannot take third-party funds.
- Ruled out: Not upgradeable; only signer and owner are configurable.

### History

- 2026-11-04: reported by study top-callers-classification.
- 2026-11-22: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: whose: users (task #2283).
- 2026-12-28: LOW to MEDIUM at step 3 (#5908): LOW had rested on the path being dormant.
