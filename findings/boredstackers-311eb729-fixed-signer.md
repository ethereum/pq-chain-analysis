---
id: boredstackers-311eb729-fixed-signer
format: 2
title: 'BoredStackers: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the mint and cannot make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  name: BoredStackers
  code: verified
  code_url: https://etherscan.io/address/0x311eb72906c65d1b11432e9ec862a084a9b397d4#code
  copies: 1
  upgradeable: 'no'
  admin: '0x3f7f3f0ee27236c1d3f869f93b55014900f18c1b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  file: BoredStackers.sol
  line: 1659
  has: address signer = ecrecover(digest, coupon.v, coupon.r, coupon.s);
  says: _isVerifiedCoupon recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  file: BoredStackers.sol
  line: 1660
  has: 'require(signer != address(0), "ECDSA: invalid signature");'
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  file: BoredStackers.sol
  line: 1454
  has: address private constant _adminSigner = 0x948C509D377b94e500d1ed97a4E28d4DF3289d14;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  fn: getAdminSigner()(address)
  is: '0x948c509d377b94e500d1ed97a4e28d4df3289d14'
  says: A signer fixed at deployment is 0x948c509d377b94e500d1ed97a4e28d4df3289d14 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x948c509d377b94e500d1ed97a4e28d4df3289d14'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: cap-condition
  source: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  file: BoredStackers.sol
  lines: [1627, 1628]
  has: require(totalSupply() + amount < maxSupply + 1,
  says: Every signed mint reverts once the supply reaches the cap
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: zero-mint
  source: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  file: BoredStackers.sol
  line: 809
  has: if (quantity == 0) revert MintZeroQuantity();
  says: A mint of zero tokens reverts
  for:
  - notes
- id: total-supply
  call: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  fn: totalSupply()(uint256)
  is: 2000
  says: 2,000 tokens exist at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: max-supply
  call: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  fn: maxSupply()(uint256)
  is: 2000
  says: The cap is 2,000 at the block
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: cap-setter
  source: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  file: BoredStackers.sol
  lines: [1489, 1493]
  has: 'require(newMaxSupply > totalSupply(), "Invalid max supply");'
  says: The owner can raise the cap above the supply
  for:
  - what
  - evidence-2
  - justification
  - notes
- id: cap-setter-owner
  source: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  file: BoredStackers.sol
  line: 1491
  has: onlyOwner {
  says: Only the owner can change the cap
  for:
  - evidence-2
  - notes
- id: owner
  call: '0x311eb72906c65d1b11432e9ec862a084a9b397d4'
  fn: owner()(address)
  is: '0x3f7f3f0ee27236c1d3f869f93b55014900f18c1b'
  says: The owner is 0x3f7f…8c1b
  for:
  - evidence-2
  - notes
- id: owner-code
  code: '0x3f7f3f0ee27236c1d3f869f93b55014900f18c1b'
  is: empty
  says: The owner is an account without code
  for:
  - evidence-2
  - notes
- id: owner-live
  nonce: '0x3f7f3f0ee27236c1d3f869f93b55014900f18c1b'
  is: 232
  says: The owner has sent 232 transactions, so it can act
  for:
  - evidence-2
  - notes
- id: "who-sends"
  source: "0x311eb72906c65d1b11432e9ec862a084a9b397d4"
  file: "BoredStackers.sol"
  line: 1582
  has: "abi.encode(couponType, msg.sender)"
  says: "mint acts for its sender: the user sends it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _isVerifiedCoupon (line 1661) compares ecrecover to constant _adminSigner (line 1454); supply 2000 = cap 2000; live EOA owner can raise it via setMaxSupply"
  claims: "667167e123d8d8ad22ee18195685dfe9b9e87d3cdda00f7708773fee509b0df6"
- who: "parithosh:01a25a43-beea, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: buyers hold the key's signature and lose the mint; the who-sends check shows the sender is not the key; no direct call replaces the key; liveness: impact read at the block"
  claims: "e80023405e46b74b9de5a0300cc744adb403ddad1a2f39a2d13290de27336115"
related: []
---

## What happens

BoredStackers mints only with a coupon signed by a signer fixed at deployment, but the supply has reached the cap, so every mint reverts. The owner can raise the cap; then a signer with real code breaks the mint. Buyers cannot make it vouch; an EIP-7702 delegation keeps working.

## Evidence

- [mint](https://etherscan.io/address/0x311eb72906c65d1b11432e9ec862a084a9b397d4#code) recovers the coupon's signature with ECDSA and accepts only a signer fixed at deployment; no function replaces it. A mint past the cap reverts.
- [setMaxSupply](https://etherscan.io/address/0x311eb72906c65d1b11432e9ec862a084a9b397d4#code) raises the cap above the supply; only the owner [0x3f7f…8c1b](https://etherscan.io/address/0x3f7f3f0ee27236c1d3f869f93b55014900f18c1b), an account without code that has sent transactions, can call it.
- At the block [2,000 tokens exist and the cap is 2,000](https://etherscan.io/address/0x311eb72906c65d1b11432e9ec862a084a9b397d4#readContract), so every mint reverts.

## Reviewer notes

### Mechanism

_isVerifiedCoupon (BoredStackers.sol, line 1655) recovers a signer on line 1659 and tests it on line 1660 against a signer fixed at deployment (getAdminSigner() returns 0x948c509d377b94e500d1ed97a4e28d4df3289d14). Neither isValidSignature selector is in the code, so that account is never asked. _adminSigner is written on line 1454 of BoredStackers.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: buyers send the key's signature and lose the mint when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: every phase of mint runs _checkMint, whose require (BoredStackers.sol:1627) fails for any positive amount while totalSupply() 2000 equals maxSupply() 2000; a zero amount reverts in _mint (line 809). The owner 0x3f7f3f0ee27236c1d3f869f93b55014900f18c1b, an account without code with nonce 232, can raise the cap with setMaxSupply (line 1489, onlyOwner). The path is not closed for good. It last recovered a signature on record on 2022-07-13; 6 transactions called the address in the 90 days before the block.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states the supply has reached the cap and the owner can raise it; migration notice and rating stand.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
