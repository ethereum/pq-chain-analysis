---
id: thusdminter-57d8fc29-entry-by-own-signature-only
format: 2
title: ThUSDMinter orders need the signer's own ECDSA signature
status: candidate
severity: INFORMATIONAL
justification: Orders need the signer's ECDSA signature; the contract's mint and redeem recover and compare it.
category: migration-notice
pattern: PQ-21
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  name: ThUSDMinter
  code: verified
  code_url: https://etherscan.io/address/0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
evidence_level: source
checks:
- id: name
  source: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  file: contracts/thusd/ThUSDMinter.sol
  line: 16
  has: contract ThUSDMinter is AccessControl
  says: the contract is named ThUSDMinter
  for:
  - name
- id: mint-hdr
  source: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  file: contracts/thusd/ThUSDMinter.sol
  line: 74
  has: function mint(Order calldata order, bytes calldata signature) external nonReentrant whenNotPaused onlyRole(MINTER_ROLE)
  says: mint takes an order and a signature and needs the minter role
  for:
  - what
- id: redeem-hdr
  source: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  file: contracts/thusd/ThUSDMinter.sol
  line: 89
  has: function redeem(Order calldata order, bytes calldata signature) external nonReentrant whenNotPaused onlyRole(MINTER_ROLE)
  says: redeem takes an order and a signature and needs the minter role
  for:
  - what
- id: mint-validate
  source: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  file: contracts/thusd/ThUSDMinter.sol
  line: 79
  has: _validateOrder(order, signature);
  says: mint calls _validateOrder with the signature
  for:
  - what
- id: redeem-validate
  source: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  file: contracts/thusd/ThUSDMinter.sol
  line: 94
  has: _validateOrder(order, signature);
  says: redeem calls _validateOrder with the signature
  for:
  - what
- id: recover
  source: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  file: contracts/thusd/ThUSDMinter.sol
  line: 207
  has: address recovered = ECDSA.recover(orderHash, signature);
  says: the order's signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  file: contracts/thusd/ThUSDMinter.sol
  line: 208
  has: if (recovered != order.signer) revert InvalidSignature();
  says: the recovered address is compared with the order's signer
  for:
  - evidence-1
  - justification
  - what
- id: thusd-decl
  source: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  file: contracts/thusd/ThUSDMinter.sol
  line: 35
  has: address public immutable thusd;
  says: this contract stores the token it mints as an immutable
  for:
  - notes
- id: thusd-getter
  call: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  fn: thusd()(address)
  is: '0xbb26a8d07f526f2d86697825f782a2d76d99b5ba'
  says: this contract's token is 0xbb26a8d0...
  for:
  - what
- id: paused
  call: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  fn: paused()(bool)
  is: false
  says: the minter contract is not paused
  for:
  - notes
- id: no-1271
  selector: '0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the ERC-1271 selector is absent from the runtime code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-21
reviews:
- who: r-0x57d8fc29, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-141, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-21 INFORMATIONAL: Orders need the signer''s ECDSA signature; the contract''s mint and redeem
    recover and compare it. (candidate); the refuter was agree, with no objections.'
- who: "reader-141"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mint/redeem headers (minter role, order+signature), both call _validateOrder, which recovers with ECDSA and compares with order.signer (source read, lines 207-208); thusd() getter value matches. Unread points (token acceptance, minter role holder, signature-free entry) are stated as open questions of a candidate."
  claims: "efa2bae4640ebbe4b2deb645c5bf80fc34aa33b44d09bf29e528259e90717927"
related: []
---

## What happens

ThUSDMinter's mint and redeem take an order and a signature, and the caller must hold the minter role. Both recover the signer with ECDSA and revert unless it equals the order's signer. This contract's thusd() getter reads 0xbb26a8d0…; whether that token accepts its mint calls is not read.

## Evidence

- [_validateOrder](https://etherscan.io/address/0x57d8fc29b42cc41f6b1e31d6a6198e5af232bb72#code) recovers the order's signature with ECDSA and compares it with the order's signer.

## Reviewer notes

### Mechanism

mint-hdr and redeem-hdr are the two order entries; mint-validate and redeem-validate show each calls _validateOrder, whose recover and compare lines are the signature check. thusd-decl and thusd-getter read the immutable thusd.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The selector 1626ba7e is absent from the runtime code (no-1271).
- Ruled out: paused reads false (paused).

### Questions

- Whether the deployed token at 0xbb26a8d07f526f2d86697825f782a2d76d99b5ba accepts mint calls from this contract was not read here.
- Who holds the minter role, which assets are supported, and which signers the whitelist admits are not read here.
- Whether a signature-free entry exists is not read.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.
