---
id: fanzjohnmotson-e14ecff4-rotate-signer-before-migrating
format: 2
title: FanzJohnMotson private-sale signer must rotate its key before real code
status: confirmed
severity: INFORMATIONAL
justification: Private-sale signatures stop counting if the signer takes real code; the owner can replace that key
  first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  name: FanzJohnMotson
  code: verified
  code_url: https://etherscan.io/address/0xe14ecff4bb025a98528d15e6554031422e02d583#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff14dc4d552e0e7959d0c6d59ca1c870d2c92837'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Replace the private-sale signer with setWhitelistSigner before its account takes real code.
evidence_level: source
checks:
- id: name
  source: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  file: contracts/FanzJohnMotson.sol
  line: 12
  has: contract FanzJohnMotson is
  says: the contract is named FanzJohnMotson
  for:
  - what
- id: recover
  source: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  file: contracts/FanzJohnMotson.sol
  line: 243
  has: address recoveredAddress = digest.recover(signature_);
  says: the private-sale signature is recovered with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  file: contracts/FanzJohnMotson.sol
  lines:
  - 244
  - 248
  has: recoveredAddress == address(whitelistSigner)
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
- id: setter
  source: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  file: contracts/FanzJohnMotson.sol
  line: 174
  has: function setWhitelistSigner(address whitelistSigner_) external onlyOwner {
  says: only the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
- id: privsale
  source: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  file: contracts/FanzJohnMotson.sol
  lines:
  - 271
  - 281
  has: _validatePrivateSaleSignature(signature_);
  says: the private-sale mint runs the signature check and requires not paused
  for:
  - notes
- id: setpaused
  source: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  file: contracts/FanzJohnMotson.sol
  line: 98
  has: function setPaused(bool paused_) external onlyOwner {
  says: only the owner pauses or unpauses
  for:
  - what
- id: setsales
  source: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  file: contracts/FanzJohnMotson.sol
  lines:
  - 103
  - 106
  has: function setSales(bool publicSaleActive_, bool privateSaleActive_)
  says: setSales is owner-only and switches the private sale
  for:
  - what
- id: signer
  call: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  fn: whitelistSigner()(address)
  is: '0x0b5872eBC73AD7841baE634946c71367C080Bf07'
  says: the stored signer
  for:
  - justification
  - what
- id: owner
  call: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  fn: owner()(address)
  is: '0xFF14Dc4d552e0E7959d0C6D59Ca1c870d2C92837'
  says: the owner
  for:
  - action
  - what
- id: paused
  call: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  fn: paused()(bool)
  is: true
  says: the contract is paused
  for:
  - what
- id: privoff
  call: '0xe14ecff4bb025a98528d15e6554031422e02d583'
  fn: privateSaleActive()(bool)
  is: false
  says: the private sale is off
  for:
  - what
- id: sigcode
  code: '0x0b5872ebc73ad7841bae634946c71367c080bf07'
  is: empty
  says: the signer account has no code
  for:
  - justification
- id: signonce
  nonce: '0x0b5872ebc73ad7841bae634946c71367c080bf07'
  is: 21
  says: the signer has sent transactions
  for:
  - notes
- id: owncode
  code: '0xff14dc4d552e0e7959d0c6d59ca1c870d2c92837'
  is: empty
  says: the owner account has no code
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xe14ecff4, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: the private-sale signer is a stored account with no code that only the owner
    can replace with setWhitelistSigner; dormant at the block (paused, private sale off); refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: privateSaleMint (FanzJohnMotson.sol:271-281) runs digest.recover == whitelistSigner (243-248); setWhitelistSigner is onlyOwner (174); paused true and privateSaleActive false read, so dormant is stated."
  claims: "ddbd2be449330d3892d9af0e6bf02f7fb2e4b1ae28510d5d265e0a704cbc69f9"
related: []
---

## What happens

FanzJohnMotson mints in its private sale only for buyers whose signature recovers to one stored signer. A signer account that takes real code stops matching; an EIP-7702 delegation is not affected. The sale is paused and the private sale is off now; its owner can reopen both.

## Evidence

- [the private-sale check](https://etherscan.io/address/0xe14ecff4bb025a98528d15e6554031422e02d583#code) recovers the signature and compares it with the stored signer.
- [setWhitelistSigner](https://etherscan.io/address/0xe14ecff4bb025a98528d15e6554031422e02d583#code) lets the owner replace the signer.

## Reviewer notes

### Mechanism

recover and compare: the recovered address must equal the stored signer. setter: owner-only replacement. privsale: the mint requires not paused and runs that check. paused and privoff show the path is dormant at the block; setpaused and setsales are the owner-only functions that reopen it.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 branch: recover and compare show only a recovery compared with the stored signer.
- Ruled out: sigcode and signonce show the signer is an account without code that has sent transactions; owncode shows the owner is an account without code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
