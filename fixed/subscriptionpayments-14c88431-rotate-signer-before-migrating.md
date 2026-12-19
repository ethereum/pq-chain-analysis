---
id: subscriptionpayments-14c88431-rotate-signer-before-migrating
format: 2
title: Subscription collections stop if the invoice signer moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing changes unless the invoice signer's account takes real code; the owner can set a new signer
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  name: SubscriptionPayments
  code: verified
  code_url: https://etherscan.io/address/0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b#code
  copies: 2
  family: d1709b2338aff7d2cb2fa0828624b75a
  upgradeable: 'no'
  admin: '0x408444aa9a0a51da8f267937422b60b17b9ef7e8'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 10
impact: liveness
action: Set a new invoice signer, an account without real code, with updateInvoiceSigner before the current signer's
  account takes real code.
evidence_level: source
checks:
- id: caller
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 148
  - 150
  has: if (msg.sender != invoiceSigner) { revert UnauthorizedCollector(); }
  says: collect reverts unless its caller is the stored invoice signer
  for:
  - action
  - evidence-1
  - what
- id: recover
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 192
  - 197
  has: if ( ECDSA.recover(digest, signature) != invoiceSigner ) { revert InvalidSignature(); }
  says: collect reverts unless the signature recovers with ECDSA to the stored invoice signer
  for:
  - action
  - evidence-1
  - justification
  - what
- id: pure
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: ECDSA.sol
  line: 91
  has: function recover(bytes32 hash, bytes memory signature) internal pure returns (address) {
  says: the library's recover is a pure function, so it cannot read or call the signer's account
  for:
  - what
- id: ecrecover
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the library recovers the signer with the ecrecover precompile, with no gas amount set
  for:
  - notes
- id: pay
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 201
  - 207
  has: IERC20(token).safeTransferFrom( subscriber, paymentTreasury, amount );
  says: a collection moves the amount from the subscriber straight to the treasury
  for:
  - what
  - whose
- id: rotate
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 240
  - 242
  has: function updateInvoiceSigner( address newSigner ) external onlyOwner {
  says: updateInvoiceSigner is an owner-only function
  for:
  - action
  - evidence-2
  - justification
  - what
- id: rotate-store
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 244
  - 252
  has: invoiceSigner = newSigner; ++signerEpoch;
  says: updateInvoiceSigner stores the new signer, which cannot be zero, and raises the signer epoch
  for:
  - action
  - evidence-2
  - justification
  - what
- id: only-owner
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: Ownable.sol
  lines:
  - 63
  - 67
  has: if (owner() != _msgSender()) { revert OwnableUnauthorizedAccount(_msgSender()); }
  says: an onlyOwner function reverts unless the caller is the owner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: token-flag
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 156
  - 161
  has: '!supportedTokens[token]'
  says: collect reverts for a token whose support flag is not set
  for:
  - notes
- id: set-token
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 263
  - 275
  has: supportedTokens[token] = supported;
  says: setTokenSupport, owner-only, sets or clears a token's support flag
  for:
  - notes
- id: bps-range
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 289
  - 294
  has: newPaymentBps == 0 || newPaymentBps > 10_000
  says: setPaymentBps refuses zero and anything above 10,000, so the rate cannot switch collections off
  for:
  - notes
- id: no-renounce
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 308
  - 315
  has: revert RenounceDisabled();
  says: renounceOwnership always reverts
  for:
  - notes
- id: signer
  call: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  fn: invoiceSigner()(address)
  is: '0x5cd4b1ea51a0904433843ea42c30ae56ade90fee'
  says: the stored invoice signer at the block
  for:
  - evidence-2
  - what
- id: signer-code
  code: '0x5cd4b1ea51a0904433843ea42c30ae56ade90fee'
  is: empty
  says: the invoice signer is an account without code, so its ECDSA signature recovers
  for:
  - evidence-2
  - what
- id: owner
  call: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  fn: owner()(address)
  is: '0x408444aa9a0a51da8f267937422b60b17b9ef7e8'
  says: the owner that can call updateInvoiceSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-code
  code: '0x408444aa9a0a51da8f267937422b60b17b9ef7e8'
  is: empty
  says: the owner is an account without code at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: f-supported
  call: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  fn: supportedTokens(address)(bool)
  args:
  - '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  is: true
  says: the token of the cited collection has its support flag set at the block
  for:
  - what
- id: token-arg
  source: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  file: contracts/SubscriptionPayments.sol
  lines:
  - 129
  - 131
  has: function collect( address subscriber, address token,
  says: the second argument of collect is the token it moves
  for:
  - notes
- id: tx-collect
  tx: '0x32dcde41871c93e279f6b65b314f882d41d649d8decda4c4f4d30225768b63e1'
  to: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  ok: true
  says: a real transaction sent to this address, the replayed collection, succeeded
  for:
  - evidence-3
  - what
- id: tx-tight
  tx: '0x39d8b276afdb0c16d6020f7ad5cf529e6fd529f0be3b58a8a493291ab0fe88ec'
  to: '0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b'
  ok: true
  says: the transaction of the tight-gas replay was sent to this address and succeeded
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14c88431, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A subscription contract whose collect needs the stored invoice signer to send and sign each invoice;
    collections are live at the block (USDC supported, signer and owner with no code). Re-rated from LOW to INFORMATIONAL
    (PQ-17), a migration notice. Fix: the owner sets a new invoice signer with updateInvoiceSigner first. The refuter
    agreed; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collect needs the stored signer as caller and ECDSA signer (caller, recover); owner-only updateInvoiceSigner (rotate); live: USDC flag set"
  claims: "ed6040d6902a3ddabe6f9569aaff9dfd28c028b87fe3fb065c1bd6d1c3811039"
- who: "skylenet:T-01a26db3-3a2b-7484-bd42-469e218eec0b, DeepSeek"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: collect requires the invoice signer's ECDSA signature (SubscriptionPayments.sol:192); the real collection succeeded and the unrecorded replay claims are gone."
  claims: "6cae96f5fb19ac523784daa30c2c6417c85af82531e1d27f00fd7102ecae3d80"
related: []
---

## What happens

The invoice signer collects subscribers' token payments for the treasury; each collection must be sent by it and carry its ECDSA signature. Collections are live at the block. If the signer's account takes real code, they stop until the owner sets a new signer. An EIP-7702 delegation keeps working.

## Evidence

- [collect](https://etherscan.io/address/0x14c88431d0f0d487c807c3c2e1c0ad09e8349f6b#code) reverts unless the caller is the stored invoice signer and the signature recovers with ECDSA to that same address.
- The [owner](https://etherscan.io/address/0x408444aa9a0a51da8f267937422b60b17b9ef7e8) can replace the signer with updateInvoiceSigner; owner and [signer](https://etherscan.io/address/0x5cd4b1ea51a0904433843ea42c30ae56ade90fee) have no code.
- This [collection](https://etherscan.io/tx/0x32dcde41871c93e279f6b65b314f882d41d649d8decda4c4f4d30225768b63e1) succeeded at block 26,421,146.

## Reviewer notes

### Mechanism

collect (lines 129-216) reverts unless msg.sender is the stored invoiceSigner (148), the deadline has not passed (152), the token has code and its supportedTokens flag is set (156-161), the subscriber's nonce is unused (163) and amount equals the subscriber's balance times paymentBps over 10,000 (167-175). It builds an EIP-712 Invoice digest that includes treasury and signerEpoch and requires ECDSA.recover(digest, signature) == invoiceSigner (190-197). OpenZeppelin's recover is a pure library function that calls ecrecover (ECDSA.sol, 91 and 148), so an account with real code is never asked. On success it marks the nonce and pulls amount from the subscriber to treasury (199-207): the subscriber signs nothing, and the contract keeps no tokens on this path. One key is both caller and signer; with real code at invoiceSigner the recovery returns nothing and collect reverts. updateInvoiceSigner (240-259, onlyOwner) stores a new signer and raises signerEpoch. There is no pause. The owner-set guards are the token flag (setTokenSupport, 263-281) and paymentBps, which the constructor and setPaymentBps keep between 1 and 10,000 (115-120, 289-294). renounceOwnership always reverts (308-315). At the block the path is live: invoiceSigner is 0x5cd4b1ea…, an account without code; the owner 0x408444aa…, also without code, can rotate it; supportedTokens is true for 0xa0b86991…, the token (second argument) of the collection 0x32dcde41…, sent by that signer 17,853 blocks earlier.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-size branch for a signer with real code: collect calls ECDSA.recover alone (line 193), a pure function.
- Ruled out: a direct call without a signature: collect is the one function that moves tokens and it always checks the signature; the owner functions change settings and move nothing.
- Ruled out: a break with nobody migrating: the recovery calls the precompile with no gas amount set (ECDSA.sol line 148).
- Ruled out: a signature another party relies on later: the invoice is signed by the key that sends the call and is used in that same call.
- Ruled out: an unused implementation: not a proxy, the scan lists no proxy that points here, and its own collect transactions succeed.
- Ruled out: the other copy: the dossier does not name the second address with this code; none of its state is read here.
- Ruled out: whose: users; a collection moves a subscriber's tokens to the treasury, and the contract holds nothing.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.
- 2026-12-13: audit by another family: evidence-3 and a ruled-out note rested on replay runs the published record does not hold; they now rest on the real call and the source, and whose is users, backed by the collection's transfer from the subscriber.
