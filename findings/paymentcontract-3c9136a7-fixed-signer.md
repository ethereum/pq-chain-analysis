---
id: paymentcontract-3c9136a7-fixed-signer
format: 2
title: Subscription payments stop if the fixed signing key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, subscribers lose the subscription and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3c9136a716e0eafa74a61abddac076811860874c'
  name: PaymentContract
  code: verified
  code_url: https://etherscan.io/address/0x3c9136a716e0eafa74a61abddac076811860874c#code
  copies: 1
  upgradeable: 'no'
  admin: '0x405c2b24bf0a9b977c0ff61a27782020c1a6c1ac'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the payment signing key's account free of real code, or deploy a new payment contract with a new key
  before it migrates.
evidence_level: source
checks:
- id: recover
  source: '0x3c9136a716e0eafa74a61abddac076811860874c'
  file: PaymentContract.sol
  lines:
  - 1306
  - 1307
  has: require(restoredSigner == _signer, "Invalid signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: create
  source: '0x3c9136a716e0eafa74a61abddac076811860874c'
  file: PaymentContract.sol
  lines:
  - 1403
  - 1415
  has: _verifyPaymentSignature(signature, subscriptionId, amount, deadline);
  says: createSubscription verifies the signature before pulling the buyer's tokens
  for:
  - what
- id: signer-set
  source: '0x3c9136a716e0eafa74a61abddac076811860874c'
  file: PaymentContract.sol
  lines:
  - 1283
  - 1285
  has: _signer = signer;
  says: the signer is written in the constructor
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0x3c9136a716e0eafa74a61abddac076811860874c'
  slot: '0x3'
  is: '0x00000000000000000000000077b7468f6aa3b35df23d11335b209665db160d38'
  says: the stored signer at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-eoa
  code: '0x77b7468f6aa3b35df23d11335b209665db160d38'
  is: empty
  says: the signing key's account has no code at the block
  for:
  - what
- id: token-bal
  call: '0xc8807f0f5ba3fa45ffbdc66928d71c5289249014'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3c9136a716e0eafa74a61abddac076811860874c'
  is: '0'
  says: the contract holds none of its current payment token
  for:
  - notes
- id: "who-sends"
  source: "0x3c9136a716e0eafa74a61abddac076811860874c"
  file: "PaymentContract.sol"
  line: 1415
  has: "bool success = _token.transferFrom(msg.sender, address(this), amount);"
  says: "createSubscription acts for its sender: subscribers send it with the signature"
  for:
  - what
  - justification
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
- who: r-3c9136a7, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-126, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: PaymentContract, used alone: createSubscription accepts only an ECDSA payment signature from _signer
    (slot 3), which only the constructor writes; no setter, upgrade or ERC-1271 path. Moved from rotate-signer to
    fixed-signer (PQ-17, INFORMATIONAL, re-rated from LOW): if the key''s account takes real code, new payments
    stop until a new contract is deployed. Path live, holds 0 of its payment token. The refuter agreed with no objections;
    no corrections.'
- who: "reader-126"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Checks back each claim: ECDSA recover must equal _signer, written only in the constructor; signer has no code; holds no ISP. Fixed-signer PQ-17 INFORMATIONAL fits."
  claims: "08ce7c492cce90164de73d66bd5cfb77562dc43e3bccb175061f88f07e7d111a"
- who: "CPerezz:census-01a28342-StampG, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Signer written only in the constructor; a refused subscription payment reverts before tokens move, and the contract holds none of its token. No funds behind the signature."
  claims: "fcfa946910d6ad70f98a222d0187957b5719f1591458e30409f7622b9bb800f5"
related: []
---

## What happens

Buyers pay for a subscription with createSubscription, which accepts only a payment signed with ECDSA by one signing key set at deployment. No function replaces that key. If its account takes real code, every new payment is refused. Subscribers cannot make it vouch; a 7702 delegation still works.

## Evidence

- [_verifyPaymentSignature](https://etherscan.io/address/0x3c9136a716e0eafa74a61abddac076811860874c#code) recovers the signer with ECDSA and requires it to equal the stored signer.
- [The constructor](https://etherscan.io/address/0x3c9136a716e0eafa74a61abddac076811860874c#code) is the only place that writes the signer key.

## Reviewer notes

### Mechanism

createSubscription (lines 1403-1427) checks the ID length and the deadline, then calls _verifyPaymentSignature (lines 1297-1308), which builds an EIP-712 digest of msg.sender, the subscription ID, amount and deadline, recovers it with OpenZeppelin ECDSA.recover and requires the result to equal _signer. It then pulls the tokens from the buyer with transferFrom. _signer (slot 3, 0x77b7468f6aa3b35df23d11335b209665db160d38 at the block, no code, nonce 0) is written only in the PaymentVerifier constructor (line 1284). The owner (0x405c2b24bf0a9b977c0ff61a27782020c1a6c1ac) can only withdrawAll the current token and setTokenAddress; neither touches the signer. There is no pause, so the path is live at the block for anyone holding a valid signature. Amended text: subscribers need the key's signature and lose the subscription when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: a setter for the signer: the contract's functions are withdrawAll, setTokenAddress, createSubscription, getSubscription, getTokenAddress and the Ownable ones; none writes _signer, so the old root issue (a key a function can replace) is wrong and the key is fixed.
- Ruled out: an ERC-1271 path for a signer with code: _verifyPaymentSignature calls only ECDSA.recover (line 1306).
- Ruled out: a gas fault: OpenZeppelin ECDSA.recover uses the ecrecover builtin, which forwards all gas.
- Ruled out: a direct path: createSubscription has no unsigned alternative; the owner cannot record a subscription.
- Ruled out: funds at stake: the contract holds 0 of the current payment token (ISP) at the block; the owner can withdraw it with withdrawAll.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
