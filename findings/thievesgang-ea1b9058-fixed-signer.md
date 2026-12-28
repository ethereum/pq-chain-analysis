---
id: thievesgang-ea1b9058-fixed-signer
format: 2
title: 'ThievesGang: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, allowlisted buyers lose the early mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xea1b905898dccb2996f60447692cc4d6156e55fb'
  name: ThievesGang
  code: verified
  code_url: https://etherscan.io/address/0xea1b905898dccb2996f60447692cc4d6156e55fb#code
  copies: 1
  upgradeable: 'no'
  admin: '0x7f092f18782da93c0a6ca550effc02ed07867b02'
value:
  usd: 54
  whose: operator
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0xea1b905898dccb2996f60447692cc4d6156e55fb'
  file: ThievesGang.sol
  line: 1577
  has: return ECDSA.recover(prefixedHash, signature) == signer;
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xea1b905898dccb2996f60447692cc4d6156e55fb'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xea1b905898dccb2996f60447692cc4d6156e55fb'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0xea1b905898dccb2996f60447692cc4d6156e55fb'
  file: ThievesGang.sol
  line: 1171
  has: address private signer = 0x2c48175f003DBc089d82D63714420677D2C93018;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x2c48175f003dbc089d82d63714420677d2c93018'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: dormant-condition
  source: '0xea1b905898dccb2996f60447692cc4d6156e55fb'
  file: ThievesGang.sol
  line: 1498
  has: 'require(private_sale, "Paused");'
  says: 'earlyMint requires private_sale, before the signature is checked'
  for:
  - what
  - evidence-1
  - justification
  - notes
- id: dormant-state
  call: '0xea1b905898dccb2996f60447692cc4d6156e55fb'
  fn: 'private_sale()(bool)'
  is: false
  says: 'private_sale is off at the block'
  for:
  - what
  - evidence-3
  - justification
  - notes
- id: dormant-setter
  source: '0xea1b905898dccb2996f60447692cc4d6156e55fb'
  file: ThievesGang.sol
  line: 1558
  has: 'function flipPrivateSale() public onlyOwner {'
  says: 'Only the owner can reopen it with flipPrivateSale'
  for:
  - what
  - action
  - evidence-2
  - notes
- id: dormant-owner
  call: '0xea1b905898dccb2996f60447692cc4d6156e55fb'
  fn: 'owner()(address)'
  is: '0x7f092f18782da93c0a6ca550effc02ed07867b02'
  says: 'The owner can turn the private sale on'
  for:
  - what
  - action
  - evidence-3
  - notes
- id: dormant-owner-code
  code: '0x7f092f18782da93c0a6ca550effc02ed07867b02'
  is: empty
  says: The owner has no code
  for:
  - evidence-3
  - notes
- id: dormant-owner-nonce
  nonce: '0x7f092f18782da93c0a6ca550effc02ed07867b02'
  min: 1
  says: 'The owner has sent transactions, so its key can still call flipPrivateSale'
  for:
  - notes
- id: "who-sends"
  source: "0xea1b905898dccb2996f60447692cc4d6156e55fb"
  file: "ThievesGang.sol"
  line: 1504
  has: "_mint(msg.sender, total_supply + 1);"
  says: "earlyMint acts for its sender: allowlisted buyers send it with the signature"
  for:
  - what
  - justification
  - notes
- id: "whose-money"
  source: "0xea1b905898dccb2996f60447692cc4d6156e55fb"
  file: "ThievesGang.sol"
  line: 1541
  has: "function withdraw(uint256 amount) public onlyOwner {"
  says: "the owner withdraws the ETH held"
  for:
  - whose
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "CPerezz:01a25132, Claude"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: earlyMint needs private_sale (false); owner's flipPrivateSale reopens; signer fixed at line 1171, no writer in source; no 1271"
  claims: "22789733c9d66faa9bac6575465aa24bf8df7ac5612735117d17c12c4308c576"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: INFORMATIONAL holds: the early (private) mint is off and nothing is behind it; the owner withdraws the ETH held; the signer is constructor-fixed, so third-party."
  claims: "64b1b28572fcbaacd31f3a0d470bc0516d3f95681a43cbc87846834991e02efe"
related: []
---

## What happens

ThievesGang's earlyMint is dormant: private_sale is off. The owner can turn it on with flipPrivateSale; then early mints need the fixed signer's ECDSA signature, and fail if that signer takes real code. Allowlisted buyers cannot make it vouch. The signer cannot be replaced.

## Evidence

- [earlyMint](https://etherscan.io/address/0xea1b905898dccb2996f60447692cc4d6156e55fb#code) requires private_sale, then checks an ECDSA signature against the fixed signer.
- [flipPrivateSale](https://etherscan.io/address/0xea1b905898dccb2996f60447692cc4d6156e55fb#code) turns the private sale on; only the owner can call it.
- private_sale is off at the block; the owner is [0x7f09…7b02](https://etherscan.io/address/0x7f092f18782da93c0a6ca550effc02ed07867b02), an account without code that has sent transactions.

## Reviewer notes

### Mechanism

verify (ThievesGang.sol, line 1574) recovers a signer on line 1577 and tests it on line 1577 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signer is written on line 1171 of ThievesGang.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Amended text: allowlisted buyers need the key's signature and lose the early mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signature path is dormant: private_sale is off and earlyMint (line 1498) requires it. The owner, an account without code that has sent transactions, can turn it on with flipPrivateSale (line 1558). The open public mint has no presale wallet limit, so it is a different act.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: second reading states private_sale off at the block and how it reopens; migration notice and rating stand.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: recorded whose money the contract holds (#6011).
