---
id: trade-db1cbdab-fixed-signer
format: 2
title: Owner-signed mints stop if the stored signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the signed trade and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  name: Trade
  code: verified
  code_url: https://etherscan.io/address/0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c#code
  copies: 1
  upgradeable: 'no'
  admin: '0xce1d1c1a1cf587e2b565f515c508b27b7927753f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the stored signer's account free of real code.
evidence_level: source
checks:
- id: name
  source: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  file: contracts/Trade.sol
  has: contract Trade is AccessControl {
  says: the contract is declared Trade
  line: 8
  for:
  - name
- id: ctor
  source: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  file: contracts/Trade.sol
  has: signer = msg.sender;
  says: the stored signer is written in the constructor
  line: 106
  for:
  - justification
  - what
- id: cmp
  source: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  file: contracts/Trade.sol
  has: signer == getSigner(hash, sign),
  says: verifyOwnerSign compares the recovered address with the stored signer
  line: 371
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  file: contracts/Trade.sol
  has: ecrecover(
  says: getSigner recovers with ecrecover
  lines:
  - 316
  - 331
  for:
  - evidence-1
  - what
- id: buy
  source: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  file: contracts/Trade.sol
  has: function mintAndBuyAsset(
  says: mintAndBuyAsset takes an owner signature
  line: 244
  for:
  - notes
- id: buy-owner
  source: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  file: contracts/Trade.sol
  has: verifyOwnerSign(
  says: mintAndBuyAsset verifies the owner signature
  line: 257
  for:
  - what
- id: buy-nonce
  source: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  file: contracts/Trade.sol
  has: 'require(!usedNonce[sign.nonce], "Nonce : Invalid Nonce");'
  says: mintAndBuyAsset requires an unused nonce
  line: 248
  for:
  - notes
- id: buy-price
  source: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  file: contracts/Trade.sol
  has: (fee.price >= order.unitPrice * order.qty),
  says: mintAndBuyAsset requires the payment to cover the price
  line: 254
  for:
  - notes
- id: bid
  source: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  file: contracts/Trade.sol
  has: function mintAndExecuteBid(
  says: mintAndExecuteBid takes an owner signature
  line: 283
  for:
  - notes
- id: bid-owner
  source: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  file: contracts/Trade.sol
  has: verifyOwnerSign(
  says: mintAndExecuteBid verifies the owner signature
  line: 292
  for:
  - what
- id: signer
  call: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  fn: signer()(address)
  is: '0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476'
  says: the stored signer reads this address
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476'
  is: empty
  says: the stored signer has no code
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-nonce
  nonce: '0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476'
  min: 1
  says: the stored signer has sent transactions
  for:
  - evidence-2
- id: no-1271
  bytecode: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 isValidSignature selector in the code
  for:
  - justification
  - what
- id: no-1271-legacy
  bytecode: '0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c'
  has: 20c13b0b
  absent: true
  says: no legacy isValidSignature selector in the code
  for:
  - what
- id: "who-sends"
  source: "0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c"
  file: "contracts/Trade.sol"
  line: 202
  has: "address buyer = msg.sender;"
  says: "buyAsset acts for its sender: buyers send it with the signature"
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
- who: r-0xdb1cbdab, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The stored signer has no code; if it takes real code, owner-signed calls
    stop accepting it. (candidate); the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: ctor (line 106) writes signer, cmp (371) compares it with the ecrecover result, buy-owner/bid-owner call verifyOwnerSign, signer() returns an EOA with no code and nonce 9 (live key, path open). Rule 6: the card states the key is live from the reads and the guards read (nonce, price); remaining unknown (signer replacement) is a stated open question of a candidate."
  claims: "13330e78a95a962d0bb9666fa2c27c348c1af63e8c9a22a515a39ebbe9ca8670"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover checks show the fixed ECDSA signer with no ERC-1271 path; the card reads its signed path's state at the block; those who lose can't vouch and nothing is held behind it: liveness"
  claims: "7857b8ae11e83b2ea83e98ebc814cd81f3f4a46c11d9ecb767bf38b7ecf4daa5"
related: []
---

## What happens

Trade's mintAndBuyAsset and mintAndExecuteBid recover an owner signature with ECDSA and compare it with the signer stored at construction. That signer is an account without code. If it takes real code, those calls stop accepting its signatures. Buyers cannot make it vouch.

## Evidence

- [verifyOwnerSign](https://etherscan.io/address/0xdb1cbdabff71b6e72318b9b67fcb56253c775f2c#code) compares the recovered address with the stored signer.
- [The stored signer](https://etherscan.io/address/0xf6f3889a03e628bfd43875a65e0fd24c5c5f1476) has no code and has sent transactions.

## Reviewer notes

### Mechanism

ctor writes the stored signer; cmp compares it with the address recovered by recover; buy-owner and bid-owner call it, buy-nonce and buy-price are the guards read on mintAndBuyAsset. Amended text: buyers need the key's signature and lose the signed trade when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 branch: no-1271 and no-1271-legacy find neither selector in the code.
- The signer is written once, in the constructor (line 106); a search of every line of the verified Trade.sol finds no other write.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ as a candidate, unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: the open question is answered or shown not to bear on the finding (#6011).
