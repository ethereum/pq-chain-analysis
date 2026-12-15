---
id: proxywallet-00000000-rotate-signer-before-migrating
format: 2
title: Quorum signers must be replaced before their accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Signatures are recovered with ECDSA against a stored list; a signer can be replaced by quorum.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x00000000001bcad2be91675bd695690f3480c2f9'
  name: ProxyWallet
  code: verified
  code_url: https://etherscan.io/address/0x00000000001bcad2be91675bd695690f3480c2f9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace an authorized address with setAddressPermit before moving that address's account to real code.
evidence_level: source
checks:
- id: name
  source: '0x00000000001bcad2be91675bd695690f3480c2f9'
  file: ProxyWallet.sol
  line: 546
  has: contract ProxyWallet is
  says: the contract declaration
  for:
  - name
- id: recover
  source: '0x00000000001bcad2be91675bd695690f3480c2f9'
  file: ProxyWallet.sol
  line: 620
  has: address signer = data.recover(signatures[i]);
  says: each signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: auth
  source: '0x00000000001bcad2be91675bd695690f3480c2f9'
  file: ProxyWallet.sol
  line: 621
  has: require(authorized[signer]
  says: the recovered address must be authorized
  for:
  - action
  - evidence-1
  - justification
  - what
- id: setperm
  source: '0x00000000001bcad2be91675bd695690f3480c2f9'
  file: ProxyWallet.sol
  line: 596
  has: function setAddressPermit(
  says: setAddressPermit sets an authorized flag
  for:
  - action
  - justification
  - what
- id: quorum
  call: '0x00000000001bcad2be91675bd695690f3480c2f9'
  fn: quorumNeeded()(uint256)
  is: '2'
  says: the stored quorum number reads 2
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
- who: reader-107, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: the wallet recovers each signature with ECDSA and requires the recovered
    address to be authorized, with setAddressPermit replacing a signer on a quorum signature; the refuter was unsure
    only because the authorized signers sit in a mapping that cannot be listed without log scans, and the card names
    no signer and no count.'
- who: "reader-107"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: checkQuorum (ProxyWallet.sol:620-621) ECDSA-recovers each signer and requires authorized[signer]; setAddressPermit (596) changes it under quorum; quorumNeeded reads 2"
  claims: "c9b9e4c7d3f4e4d3f724802769396c27c0bd57e2aafe84cd6e67923c8f123c65"
related: []
---

## What happens

The wallet acts when enough signatures recover to addresses it stores as authorized; the quorum number reads 2. A signer whose account takes real code stops counting there; an authorized address can be replaced when the quorum signs.

## Evidence

- [checkQuorum](https://etherscan.io/address/0x00000000001bcad2be91675bd695690f3480c2f9#code) recovers each signature and requires the result to be authorized.

## Reviewer notes

### Mechanism

recover: checkQuorum recovers each signature with ECDSA; auth: the recovered address must be marked authorized; setperm: setAddressPermit changes an authorized flag after checkQuorum passes; quorum: the stored quorum number.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: recover and auth show the recovered address is compared with the stored authorized flag.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.
