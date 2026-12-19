---
id: asc20market-24e24277-rotate-signer-before-migrating
format: 2
title: ASC20 market cancellations stop if its verifier account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the verifier's account moves to real code; the owner can name a new verifier first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x24e24277e2ff8828d5d2e278764ca258c22bd497'
  name: ASC20Market
  code: verified
  code_url: https://etherscan.io/address/0x2ea7c51eceec90b77303297b835b4aedfdef4914#code
  proxy_of: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  copies: 2
  family: 420fe62f88f739479858daeb2e87e746
  upgradeable: 'yes'
  admin: '0x027384b054c28eb36cdfa786b5b10e14b3896a60'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Name a new verifier with updateTrustedVerifier before the owner account, which signs cancellations, moves
  to real code.
evidence_level: source
checks:
- id: cancel
  source: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  file: contracts/ASC20Market.sol
  has: bytes32 verifyHash = _verifyOrderHash(order, false);
  says: cancelOrder checks the order with verifySeller false, so against the trusted verifier
  line: 107
  for:
  - evidence-1
  - what
- id: cancels
  source: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  file: contracts/ASC20Market.sol
  has: bytes32 verifyHash = _verifyOrderHash(orders[i], false);
  says: cancelOrders checks each order against the trusted verifier too
  line: 119
  for:
  - notes
- id: pick
  source: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  file: contracts/ASC20Market.sol
  has: 'address singer = verifySeller ? order.seller : trustedVerifier;'
  says: a cancel is checked against the stored trustedVerifier
  line: 154
  for:
  - evidence-1
  - justification
  - what
- id: fail
  source: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  file: contracts/ASC20Market.sol
  has: revert SignatureInvalid();
  says: a signature that does not match reverts the cancel
  lines:
  - 164
  - 166
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  file: contracts/ASC20Market.sol
  has: address recoveredSigner = ecrecover(digest, v, r, s);
  says: _verify recovers with ecrecover, returns false on a zero recovery and otherwise compares with the expected
    signer; it has no ERC-1271 branch
  lines:
  - 248
  - 259
  for:
  - evidence-1
  - what
- id: rotate
  source: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  file: contracts/ASC20Market.sol
  has: function updateTrustedVerifier(address _trustedVerifier) external onlyOwner {
  says: the owner can replace the trusted verifier
  lines:
  - 59
  - 62
  for:
  - action
  - evidence-2
  - justification
- id: upgrade
  source: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  file: contracts/ASC20Market.sol
  has: function _authorizeUpgrade(address) internal override onlyOwner {}
  says: the owner can upgrade the code
  line: 49
  for:
  - notes
- id: cancelall
  source: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  file: contracts/ASC20Market.sol
  has: require(allowCancelAll, "Do not allow all orders to be canceled");
  says: cancelAllOrders runs only while allowCancelAll is set
  lines:
  - 127
  - 133
  for:
  - notes
- id: owner
  call: '0x24e24277e2ff8828d5d2e278764ca258c22bd497'
  fn: owner()(address)
  is: '0x027384b054C28eb36CDfA786B5b10e14b3896A60'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  code: '0x027384b054c28eb36cdfa786b5b10e14b3896a60'
  is: empty
  says: the owner's account has no code at the block
  for:
  - evidence-2
- id: verifier
  storage: '0x24e24277e2ff8828d5d2e278764ca258c22bd497'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000163'
  is: '0x000000000000000000000000027384b054c28eb36cdfa786b5b10e14b3896a60'
  says: slot 355 holds trustedVerifier, set to the owner's account, with allowCancelAll (the byte above it) false
  for:
  - action
  - evidence-2
  - what
- id: sim-now
  call: '0x24e24277e2ff8828d5d2e278764ca258c22bd497'
  data: '0xa3e37b4f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000001111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000001baf3ad404dbfda61896a7550b6d0666f12c798f9635c46a1a9432fe1c843fc9a572ad775db04180f3295f14cd90111a40e0307a53bd42e2db2e97d37af43082ba000000000000000000000000000000000000000000000000000000000000000474657374000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0x37e8456b'
  says: a cancel signed by another key reverts SignatureInvalid at the block
  for:
  - notes
- id: sim-key
  call: '0x24e24277e2ff8828d5d2e278764ca258c22bd497'
  data: '0xa3e37b4f000000000000000000000000000000000000000000000000000000000000002000000000000000000000000011111111111111111111111111111111111111110000000000000000000000001111111111111111111111111111111111111111222222222222222222222222222222222222222222222222222222222222222200000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000077359400000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000220000000000000000000000000000000000000000000000000000000000000001baf3ad404dbfda61896a7550b6d0666f12c798f9635c46a1a9432fe1c843fc9a572ad775db04180f3295f14cd90111a40e0307a53bd42e2db2e97d37af43082ba000000000000000000000000000000000000000000000000000000000000000474657374000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x24e24277e2ff8828d5d2e278764ca258c22bd497':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000163': '0x000000000000000000000000f39fd6e51aad88f6f4ce6ab8827279cfffb92266'
  is: 0x
  says: the same cancel succeeds once slot 355 names its signing key, so slot 355 is the verifier the cancel checks
  for:
  - what
- id: paused
  call: '0x24e24277e2ff8828d5d2e278764ca258c22bd497'
  fn: paused()(bool)
  is: false
  says: the market is not paused at the block
  for:
  - what
- id: handback
  source: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  file: contracts/ASC20Market.sol
  lines:
  - 209
  - 214
  has: emit avascriptions_protocol_TransferASC20TokenForListing(order.seller, order.seller, order.listId);
  says: a cancel marks the listing cancelled and emits the event that hands it back to the seller
  for:
  - notes
- id: bump
  source: '0x2ea7c51eceec90b77303297b835b4aedfdef4914'
  file: contracts/ASC20Market.sol
  line: 130
  has: userNonces[msg.sender] += 1;
  says: cancelAllOrders only bumps the caller's nonce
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
- who: r-24e24277, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: ASC20Market behind UUPS proxy 0x24e24277 (impl 0x2ea7c51e). cancelOrder/cancelOrders check an
    EIP-712 order signature with ecrecover against the stored trustedVerifier; a zero recovery or a mismatch reverts
    SignatureInvalid. There is no ERC-1271 branch. At block 26438999 slot 355 holds a trustedVerifier equal to owner()
    0x027384b0, an account with no code. A stateDiff simulation confirmed that slot 355 is the verifier. updateTrustedVerifier
    (onlyOwner) can replace it, and the owner can also upgrade. The contract is live: not paused, and allowCancelAll
    is false. If the verifier account moves to real code, cancels stop. Rated INFORMATIONAL, PQ-17 rotate-signer-before-migrating,
    impact liveness, whose empty (holds 0 ETH). The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified source and pinned-block checks establish live verifier-signed cancellations, disabled cancelAllOrders, and owner-controlled verifier rotation; no duplicate is filed."
  claims: "5d812d9976c04fe894cfe22c1020982805986dfddfecad489f99ae00daba969e"
related: []
---

## What happens

This ASC20 market, not paused at the block, cancels a seller's listing when its stored trusted verifier signs the order with ECDSA; the verifier is the owner's account. If that account moves to real code without a new verifier, cancellations stop; an EIP-7702 delegation keeps working.

## Evidence

- The [verified code](https://etherscan.io/address/0x2ea7c51eceec90b77303297b835b4aedfdef4914#code) checks each cancel against the stored trusted verifier with ecrecover and reverts on a mismatch.
- The [owner](https://etherscan.io/address/0x027384b054c28eb36cdfa786b5b10e14b3896a60), an account without code, is the verifier and can replace it with updateTrustedVerifier.

## Reviewer notes

### Mechanism

cancelOrder and cancelOrders call _verifyOrderHash with verifySeller false, which picks the stored trustedVerifier as the expected signer. _verify recovers the EIP-712 digest with ecrecover, returns false on a zero recovery and otherwise compares with that signer; a mismatch reverts SignatureInvalid. Under EIP-8151 a verifier account with real code recovers to zero, so every cancel reverts. A cancel marks the listing cancelled and emits the event that hands the listing back to the seller. updateTrustedVerifier (onlyOwner) replaces the verifier. At block 26,438,999 the proxy runs ASC20Market, is not paused, and slot 355 holds trustedVerifier equal to owner(), an account without code; a call with that slot replaced by a test key and a cancel signed by it succeeds, while the same call at the block reverts SignatureInvalid. The owner can also upgrade the code (UUPS, onlyOwner).

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a verifier with code: _verify has none (lines 248-259).
- Ruled out: a direct cancel by the verifier or the owner: cancelOrder and cancelOrders check the verifier's signature whoever sends them, and no owner function cancels a listing.
- Ruled out: cancelAllOrders as the same act: it bumps the caller's nonce without handing a listing back, and allowCancelAll is false at the block (slot 355).
- Ruled out: a rated issue: the verifier's signature is checked in the same call that cancels. Sellers' own order signatures (executeOrder, verifySeller true) are a separate notice for sellers, not this one.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
