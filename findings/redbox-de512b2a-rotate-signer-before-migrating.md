---
id: redbox-de512b2a-rotate-signer-before-migrating
format: 2
title: Presale signer key must be rotated before its account takes real code
status: confirmed
severity: INFORMATIONAL
justification: The presale signature is compared with one stored signer address, which the owner can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  name: RedBox
  code: verified
  code_url: https://etherscan.io/address/0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c#code
  copies: 2
  family: b3dd3ae04b65bcab68e9a9b8d5f65b8a
  upgradeable: 'no'
  admin: '0x3b92473f283cb469c992963108beba988daf26c0'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Replace the presale signer with setPresaleSignerAddress before its account moves to real code.
evidence_level: source
checks:
- id: name
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: contract RedBox is
  says: the contract declaration names it RedBox
  line: 15
  for:
  - name
- id: mint-head
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: function presaleMint(
  says: presaleMint is declared here
  line: 557
  for:
  - what
- id: mint-verify
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: verifySignerAddress(_messageHash, _signature),
  says: presaleMint requires verifySignerAddress to pass
  line: 602
  for:
  - what
- id: verify-head
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: function verifySignerAddress(
  says: verifySignerAddress is declared here
  line: 545
  for:
  - evidence-1
- id: verify-body
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: presaleSignerAddress ==
  says: verifySignerAddress compares the stored presaleSignerAddress with the recovered address
  lines:
  - 545
  - 552
  for:
  - evidence-1
  - justification
  - what
- id: verify-recover
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: .recover(_signature);
  says: the compared address comes from recover on the signature
  lines:
  - 545
  - 552
  for:
  - evidence-1
  - justification
  - what
- id: decl
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: '0xce7e888ACBA5fc3F53A6635ba69BB8274791e291'
  says: the source gives presaleSignerAddress this initial value
  lines:
  - 29
  - 30
  for:
  - what
- id: slot9
  storage: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  slot: '0x9'
  is: '0x000000000000000000000000ce7e888acba5fc3f53a6635ba69bb8274791e291'
  says: slot 9 holds the address the source sets as the initial presale signer
  for:
  - what
- id: signer-code
  code: '0xce7e888acba5fc3f53a6635ba69bb8274791e291'
  is: empty
  says: that address holds no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0xce7e888acba5fc3f53a6635ba69bb8274791e291'
  is: 0
  says: that address has sent no transaction at the block
  for:
  - what
- id: setter-head
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: function setPresaleSignerAddress(
  says: setPresaleSignerAddress is declared here
  line: 434
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-guard
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: ) external onlyOwner {
  says: its guard is onlyOwner
  line: 436
  for:
  - action
  - evidence-2
  - justification
  - what
- id: setter-write
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: presaleSignerAddress = _presaleSignerAddress;
  says: it writes presaleSignerAddress
  line: 438
  for:
  - action
- id: owner
  call: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  fn: owner()(address)
  is: '0x3b92473F283cB469c992963108BEba988daF26c0'
  says: the owner at the block
  for:
  - action
- id: owner-code
  code: '0x3b92473f283cb469c992963108beba988daf26c0'
  is: empty
  says: the owner holds no code at the block
  for:
  - notes
- id: rotate-guard
  call: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  fn: setPresaleSignerAddress(address)
  args:
  - '0x0000000000000000000000000000000000000002'
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: 'Ownable: caller is not the owner'
  says: a call from another account reverts with the owner message
  for:
  - justification
  - what
- id: rotate-ok
  call: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  from: '0x3b92473f283cb469c992963108beba988daf26c0'
  reverts: false
  says: the same call from the owner does not revert
  data: '0xf47749fc0000000000000000000000000000000000000000000000000000000000000002'
  for:
  - justification
  - what
- id: paused
  call: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  fn: paused()(bool)
  is: false
  says: paused() returns false
  for:
  - what
- id: flag-req
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: require(tokenPresaleSaleActive[_tokenId], "PRESALE_IS_NOT_ACTIVE");
  says: presaleMint requires the token's presale flag
  line: 564
  for:
  - what
- id: flag-setter
  source: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  file: RedBox.sol
  has: ) external onlyOwner {
  says: setTokenPresaleState is owner-guarded
  lines:
  - 444
  - 447
  for:
  - notes
- id: flag0
  call: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 0
  is: false
  says: the presale flag for token id 0 reads false
  for:
  - what
- id: flag1
  call: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 1
  is: false
  says: the presale flag for token id 1 reads false
  for:
  - what
- id: flag2
  call: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 2
  is: false
  says: the presale flag for token id 2 reads false
  for:
  - what
- id: flag3
  call: '0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c'
  fn: tokenPresaleSaleActive(uint256)(bool)
  args:
  - 3
  is: false
  says: the presale flag for token id 3 reads false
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
- who: r-0xde512b2a, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-131, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: The presale signature is compared with one stored signer address, which
    the owner can replace.; the refuter was agree, with no objections.'
- who: "reader-131"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: source lines 545-552, 602, 434-438, slot 9, signer code/nonce, owner, paused and flag0-3 reads all passed; rule 6 met since the card states the guards read (paused false, flags false for ids 0-3) and says other ids were not read."
  claims: "bcb011066fce748ceff3ad9a258060d3776a90e2b1442e676ebbaca3487ce62c"
related: []
---

## What happens

presaleMint checks that a signature recovers to the stored presale signer. That signer address holds no code and has sent no transaction. paused() returns false; the presale flag reads false for token ids 0 to 3. setPresaleSignerAddress is owner-only.

## Evidence

- [verifySignerAddress](https://etherscan.io/address/0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c#code) compares the stored presale signer with the recovered address.
- [setPresaleSignerAddress](https://etherscan.io/address/0xde512b2a5f1cb5b6da3815cda43f04d417fe8f5c#code) is guarded by onlyOwner.

## Reviewer notes

### Mechanism

verify-body and verify-recover show the comparison; mint-verify shows presaleMint requires it; setter-write and setter-guard show the replacement path; slot9, signer-code and signer-nonce show the signer state; paused and flag0 to flag3 show the read values.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: Token ids other than 0 to 3 were not read (flag0 to flag3 only).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.
