---
id: radareumsubscriptionpayments-7ab83546-rotate-signer-before-migrating
format: 2
title: Subscription payment signer must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account moves to real code; the owner can set a new signer with setPaymentSigner
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7ab8354692e126f4585b88c2ac5615b08557b452'
  name: RadareumSubscriptionPayments
  code: verified
  code_url: https://etherscan.io/address/0x7ab8354692e126f4585b88c2ac5615b08557b452#code
  copies: 2
  family: 58e3f0317d92fb643125361210bcbb39
  upgradeable: 'no'
  admin: '0x056105e17f747d6006191bc401968a95d19e7f62'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Set a new payment signer with setPaymentSigner before moving the current signer's account to real code.
evidence_level: source
checks:
- id: pay
  source: '0x7ab8354692e126f4585b88c2ac5615b08557b452'
  file: radareum.sol
  lines:
  - 105
  - 114
  has: _validateAndConsume(intent, signature);
  says: paySubscription validates the signed intent before collecting the payment
  for:
  - what
- id: verify
  source: '0x7ab8354692e126f4585b88c2ac5615b08557b452'
  file: radareum.sol
  line: 257
  has: if (ECDSA.recover(hashPaymentIntent(intent), signature) != paymentSigner) {
  says: the recovered address must equal the stored paymentSigner
  for:
  - evidence-1
  - justification
  - what
- id: rec
  source: '0x7ab8354692e126f4585b88c2ac5615b08557b452'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.2.0/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: ECDSA.recover uses the ecrecover builtin
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x7ab8354692e126f4585b88c2ac5615b08557b452'
  file: radareum.sol
  lines:
  - 128
  - 133
  has: paymentSigner = newSigner;
  says: setPaymentSigner, onlyOwner, stores a new signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyowner
  source: '0x7ab8354692e126f4585b88c2ac5615b08557b452'
  file: https://github.com/OpenZeppelin/openzeppelin-contracts/blob/v5.2.0/contracts/access/Ownable.sol
  line: 64
  has: if (owner() != _msgSender()) {
  says: onlyOwner admits the owner by msg.sender
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x7ab8354692e126f4585b88c2ac5615b08557b452'
  fn: owner()(address)
  is: '0x056105e17f747d6006191bc401968a95d19e7f62'
  says: owner() returns 0x056105e17f747d6006191bc401968a95d19e7f62
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x7ab8354692e126f4585b88c2ac5615b08557b452'
  fn: paymentSigner()(address)
  is: '0x056105e17f747d6006191bc401968a95d19e7f62'
  says: paymentSigner() returns the same address as owner()
  for:
  - action
  - justification
  - what
- id: signercode
  code: '0x056105e17f747d6006191bc401968a95d19e7f62'
  is: empty
  says: the signer and owner account has no code
  for:
  - notes
- id: signernonce
  nonce: '0x056105e17f747d6006191bc401968a95d19e7f62'
  is: 4
  says: the signer and owner account has sent 4 transactions
  for:
  - notes
- id: paused
  call: '0x7ab8354692e126f4585b88c2ac5615b08557b452'
  fn: paused()(bool)
  is: 'false'
  says: the contract is not paused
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
- who: r-7ab83546, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-112, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Radareum subscription payments: every payment needs an ECDSA signature from the stored paymentSigner
    (OpenZeppelin ECDSA, no ERC-1271). Owner, signer and treasury are one account without code (nonce 4). Nothing
    breaks unless that key holder moves to code: migration notice, LOW to INFORMATIONAL, PQ-17, impact liveness;
    the owner can call setPaymentSigner first, or even after migrating since onlyOwner checks msg.sender. A second
    copy at 0x391b8835… (same code hash) is listed on the task. Refuter agrees; no corrections.'
- who: "reader-112"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim is backed by a check that re-ran ok at the block; header facts match the node; severity INFORMATIONAL fits a migration notice (nothing breaks unless the key holder moves to code) and the action names a live path."
  claims: "a117b1aeea0e4e465a86e1bebe820d65add955fa0a1db81c2c654977768cf721"
related: []
---

## What happens

This contract takes a subscription payment only with an ECDSA signature from its stored payment signer. If the signer's account takes real code, every payment reverts; an EIP-7702 delegation keeps working. The owner, the same account as the signer, can set a new signer by a direct call.

## Evidence

- [_verifyIntent](https://etherscan.io/address/0x7ab8354692e126f4585b88c2ac5615b08557b452#code) reverts unless the ECDSA-recovered address equals the stored paymentSigner.
- [setPaymentSigner](https://etherscan.io/address/0x7ab8354692e126f4585b88c2ac5615b08557b452#code) lets the owner store a new signer.

## Reviewer notes

### Mechanism

paySubscription (radareum.sol 105-114, whenNotPaused) calls _validateAndConsume (180-190), which requires msg.sender to be the intent's payer and calls _verifyIntent (256-260): ECDSA.recover of the EIP-712 hash must equal paymentSigner, else InvalidSignature. ECDSA.recover uses the ecrecover builtin (OZ ECDSA.sol 148), which forwards all gas. setPaymentSigner (128-133) is onlyOwner; _checkOwner (Ownable.sol 63-67) compares msg.sender, so the owner acts by a direct call, also after its account takes real code. At the block owner(), paymentSigner() and treasury() all return 0x056105e17f747d6006191bc401968a95d19e7f62, an account with no code; the contract is not paused and pendingOwner is zero. If that account moves to real code without a new signer, payments revert until the owner calls setPaymentSigner.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: _verifyIntent calls only ECDSA.recover (256-260).
- Ruled out: a fixed gas amount: ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: a signature another party holds and the contract rechecks later: the intent is checked once, at payment, with the payer as sender; the payer can simply not pay.
- Ruled out: a dead owner: owner() is an account with nonce 4 and no code, presumed live.
- Ruled out: other copies: the row names one more address with this code; this card is this address only.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.
