---
id: mintedtokencappedcrowdsale-5dc14eb6-rotate-signer-before-migrating
format: 2
title: 'Dormant test sale: any signer its owner sets must rotate before real code'
status: confirmed
severity: INFORMATIONAL
justification: Dormant; a signer set later stops counting once its account has real code, and the owner can replace
  it.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5dc14eb6679293d26a3013952d9192187920c21e'
  name: MintedTokenCappedCrowdsale
  code: verified
  code_url: https://etherscan.io/address/0x5dc14eb6679293d26a3013952d9192187920c21e#code
  copies: 2
  family: dd64db0f9e99fdb26507661b2b4310e7
  admin: '0xfdbb79a51b66b649faa339e3935cbb04c64cc503'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the signer with setRequireSignedAddress before its account moves to real code, if the sale reopens.
evidence_level: source
checks:
- id: ecdsa
  source: '0x5dc14eb6679293d26a3013952d9192187920c21e'
  file: MintedTokenCappedCrowdsale.sol
  line: 441
  has: if (ecrecover(hash, v, r, s) != signerAddress) throw;
  says: the signed path accepts only a signature that recovers to the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5dc14eb6679293d26a3013952d9192187920c21e'
  file: MintedTokenCappedCrowdsale.sol
  lines:
  - 538
  - 541
  has: signerAddress = _signerAddress;
  says: the owner sets or replaces the signer with setRequireSignedAddress
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setends
  source: '0x5dc14eb6679293d26a3013952d9192187920c21e'
  file: MintedTokenCappedCrowdsale.sol
  lines:
  - 580
  - 587
  has: endsAt = time;
  says: the owner can move the end of the sale to a future time
  for:
  - action
  - what
- id: owner
  call: '0x5dc14eb6679293d26a3013952d9192187920c21e'
  fn: owner()(address)
  is: '0xfdbb79a51b66b649faa339e3935cbb04c64cc503'
  says: the owner that can set the signer and reopen the sale
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-eoa
  nonce: '0xfdbb79a51b66b649faa339e3935cbb04c64cc503'
  is: 61
  says: the owner has sent transactions and is a live key
  for:
  - justification
- id: state
  call: '0x5dc14eb6679293d26a3013952d9192187920c21e'
  fn: getState()(uint8)
  is: 4
  says: 'the sale is in state Success: ended, not finalized'
  for:
  - what
- id: endsat
  call: '0x5dc14eb6679293d26a3013952d9192187920c21e'
  fn: endsAt()(uint256)
  is: 1509552000
  says: the sale ended on 2017-11-01
  for:
  - what
- id: weiraised
  call: '0x5dc14eb6679293d26a3013952d9192187920c21e'
  fn: weiRaised()(uint256)
  is: 0
  says: nobody has bought
  for:
  - what
- id: signer
  call: '0x5dc14eb6679293d26a3013952d9192187920c21e'
  fn: signerAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: no signer is set
  for:
  - what
- id: tokenname
  call: '0xfe022ed8253d921f42c980205f5a7e644fbddaa8'
  fn: name()(string)
  is: FOOBAR-test
  says: the token this sale mints is named as a test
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
- who: r-5dc14eb6, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MintedTokenCappedCrowdsale FOOBAR-test, a dormant sale whose signer is unset; its live owner can
    reopen it and set one. PQ-17, INFORMATIONAL. The refuter agrees.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: signed investing needs the stored signer, unset at the block; the sale ended in 2017 with nothing raised; the live owner can reopen it and set or replace the key."
  claims: "5230bfff390d9f95cf6bc4251f5a937e461c827ea8afa447e2046102c79e164a"
related: []
---

## What happens

This test token sale admits signed buyers only when a stored signer key signs their address. It ended in 2017 with no sales and its signer unset; the owner can reopen it and set one. A signer whose account takes real code stops counting; an EIP-7702 delegation keeps working.

## Evidence

- [investWithSignedAddress](https://etherscan.io/address/0x5dc14eb6679293d26a3013952d9192187920c21e#code) recovers the signature and requires the stored signerAddress.
- [setRequireSignedAddress](https://etherscan.io/address/0x5dc14eb6679293d26a3013952d9192187920c21e#code) lets the owner replace the signer at any time.

## Reviewer notes

### Mechanism

investWithSignedAddress (lines 439-444) hashes the buyer address with sha256, recovers it with ecrecover and throws unless the result equals the stored signerAddress, then calls investInternal, which accepts money only in the Funding or PreFunding state (lines 352-366). setRequireSignedAddress (lines 538-542, onlyOwner) sets the signer and whether the signed path is required. At the block getState() is 4 (Success): endsAt is 1509552000 (2017-11-01), weiRaised and investorCount are 0, signerAddress is zero and requiredSignedAddress is false. The owner, an account without code that has sent 61 transactions, can call setEndsAt (lines 580-587) with a future time to reopen the sale, since it is not finalized, and set a signer. The crowdsale is still a mint agent of its token, named FOOBAR-test.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for a signer with real code: investWithSignedAddress has none (lines 439-444).
- Ruled out: a path closed for good: the sale is not finalized and its live owner can extend endsAt and set a signer, so the card states it is dormant.
- Ruled out: a gas amount fixed in the code: ecrecover is called by the compiler with all gas, no constant gas in the source.
- Ruled out: funds at stake today: weiRaised is 0 and buyers' ETH is forwarded to the multisig wallet on purchase (line 397), not kept here.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.
