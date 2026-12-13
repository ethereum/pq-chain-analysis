---
id: allitoken-fec1408f-signed-shortcut-lost
format: 2
title: Signed mint stops if its governance account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Signed minting stops if governance takes real code; governance can still mint by direct calls.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6'
  name: AlliToken
  code: verified
  code_url: https://etherscan.io/address/0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
action: Mint with addMinter and mint by direct call, or move governance to a new key, before the governance account
  takes real code.
evidence_level: source
checks:
- id: ecr
  source: '0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6'
  file: AlliToken.sol
  line: 449
  has: require(governance == ecrecover(digest, v, r, s), "invalid-permit");
  says: mintDrop accepts the signature only if the recovered address is governance
  for:
  - evidence-1
  - justification
  - what
- id: gov
  call: '0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6'
  fn: governance()(address)
  is: '0x488669b5362985a9640584A05E833C2006Be61E7'
  says: the governance address
  for:
  - action
  - justification
  - what
- id: govcode
  code: '0x488669b5362985a9640584a05e833c2006be61e7'
  is: empty
  says: the governance account has no code
  for:
  - justification
  - what
- id: govnonce
  nonce: '0x488669b5362985a9640584a05e833c2006be61e7'
  min: 65
  says: the governance account has sent transactions
  for:
  - notes
- id: setgov
  source: '0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6'
  file: AlliToken.sol
  line: 307
  has: function setGovernance(address _governance)  public  onlyGovernance
  says: only governance can replace governance
  for:
  - action
- id: addminter
  source: '0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6'
  file: AlliToken.sol
  line: 499
  has: function addMinter(address _minter) public onlyGovernance
  says: governance appoints minters by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6'
  file: AlliToken.sol
  line: 471
  has: require(_minters[msg.sender], "!minter");
  says: a minter mints by a direct call
  for:
  - action
  - evidence-2
  - justification
  - what
- id: capline
  source: '0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6'
  file: AlliToken.sol
  line: 457
  has: require( newMintSupply <= _maxSupply,"supply is max!");
  says: mintDrop mints only while supply stays at or below the cap
  for:
  - what
- id: supply
  call: '0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6'
  fn: totalSupply()(uint256)
  is: '200001000000000000000000'
  says: total supply at the block
  for:
  - what
- id: cap
  call: '0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6'
  fn: maxLimitSupply()(uint256)
  is: '200000000000000000000000000'
  says: the supply cap, far above the supply
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0xfec1408f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-86, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 INFORMATIONAL: governance can replace the signed mintDrop with direct addMinter and mint
    calls (re-patterned from PQ-17 by the author); minting is open at the block; refuter agreed, no objections.'
- who: "reader-86"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: mintDrop requires governance == ecrecover (AlliToken.sol:449); governance has no code; direct addMinter/mint (499, 471) remain; supply 2.0e23 is far below cap 2.0e26, no pause or flag."
  claims: "227ee1dc1e53d17edb9496c0cc9ed892c93008e6556bff1af78667ca216ed625"
related: []
---

## What happens

mintDrop mints new tokens when the recovered signer equals the governance address, which is an account without code. If governance moves to real code, that signature stops counting; governance can still call addMinter and mint itself. Minting is open now: supply is below the cap.

## Evidence

- [mintDrop](https://etherscan.io/address/0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6#code) requires the recovered signer to equal the governance address.
- [addMinter](https://etherscan.io/address/0xfec1408fa5ef2a57c4f46edb3c105ff3804ac5d6#code) lets governance appoint a minter who calls mint.

## Reviewer notes

### Mechanism

ecr: mintDrop compares the governance address with the recovered signer. gov and govcode: governance is an address with no code. setgov: only governance replaces itself. addminter and mint: governance appoints a minter and mints directly. supply and cap: total supply is below the cap.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ecr compares governance with the recovered address directly, with no other check of the signer.
- Ruled out: govnonce: the governance account has sent transactions, so the key is in use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.
