---
id: paymentacceptance-0287ca0d-rotate-signer-before-migrating
format: 2
title: Order signer key must be replaced before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Works until the stored signer moves to real code; the owner can replace that key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0287ca0d49910fdb820c1b571e4efb8f01369817'
  name: PaymentAcceptance
  code: verified
  code_url: https://etherscan.io/address/0x0287ca0d49910fdb820c1b571e4efb8f01369817#code
  copies: 2
  family: 276d8d59d3bfe619847ab0fd7ac9699c
  upgradeable: 'no'
  admin: '0x54b13b81a6883423d5f7e87753af167ca16fb95b'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the stored signer with setSigner before moving the signer's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x0287ca0d49910fdb820c1b571e4efb8f01369817'
  file: contracts/PaymentAcceptance.sol
  line: 9
  has: contract PaymentAcceptance is Ownable, ReentrancyGuard {
  says: the contract is named PaymentAcceptance
  for:
  - name
- id: recover
  source: '0x0287ca0d49910fdb820c1b571e4efb8f01369817'
  file: contracts/PaymentAcceptance.sol
  line: 80
  has: address recoveredSigner = ECDSA.recover(
  says: the order signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: cmp
  source: '0x0287ca0d49910fdb820c1b571e4efb8f01369817'
  file: contracts/PaymentAcceptance.sol
  line: 87
  has: return recoveredSigner == signer;
  says: the recovered address is compared with the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: set
  source: '0x0287ca0d49910fdb820c1b571e4efb8f01369817'
  file: contracts/PaymentAcceptance.sol
  line: 90
  has: function setSigner(address _signer) external onlyOwner {
  says: setSigner replaces the stored signer and only the owner may call it
  for:
  - action
  - justification
  - what
- id: signer
  call: '0x0287ca0d49910fdb820c1b571e4efb8f01369817'
  fn: getSigner()(address)
  args: []
  is: '0x9B6daB4F499a830e63106E429f173f955434CdD7'
  says: the stored signer
  for:
  - justification
  - what
- id: owner
  call: '0x0287ca0d49910fdb820c1b571e4efb8f01369817'
  fn: owner()(address)
  args: []
  is: '0x54B13b81A6883423d5f7E87753aF167CA16Fb95b'
  says: the owner
  for:
  - action
  - justification
  - what
- id: scode
  code: '0x9b6dab4f499a830e63106e429f173f955434cdd7'
  is: empty
  says: the stored signer has no code
  for:
  - what
- id: snonce
  nonce: '0x9b6dab4f499a830e63106e429f173f955434cdd7'
  is: 0
  says: the stored signer has sent no transaction
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-0x0287ca0d, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: Works until the stored signer moves to real code; the owner can replace
    that key first.; the refuter was agree with no objections.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: recover/cmp (PaymentAcceptance.sol:80,87) compare ECDSA result with stored signer; setSigner onlyOwner (:90); signer has no code, nonce 0; no contract-wide pause or window guard."
  claims: "e48ae0c42d8a106273e9421967569995b639aabfa6b293cd16ced43e5dfd6eb9"
related: []
---

## What happens

The contract accepts an order only if its signature recovers with ECDSA to the stored signer. The stored signer is an account with no code and no sent transactions at the block. The owner can replace the signer.

## Evidence

- [The signature check](https://etherscan.io/address/0x0287ca0d49910fdb820c1b571e4efb8f01369817#code) recovers the signer with ECDSA and compares it with the stored signer.

## Reviewer notes

### Mechanism

recover and cmp: the recovered address is compared with the stored signer. set: setSigner replaces it, guarded by owner (owner check). signer, scode, snonce: the stored signer's address, code and transaction count.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with code: the recover check shows ECDSA recovery compared directly with the stored address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
