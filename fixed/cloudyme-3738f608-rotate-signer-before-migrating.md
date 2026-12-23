---
id: cloudyme-3738f608-rotate-signer-before-migrating
format: 2
title: 'CloudyMe: replace the signer before its account moves to real code'
status: confirmed
severity: INFORMATIONAL
justification: "The signed mint has reached its cap. The owner can raise the cap and replace the signer."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  name: CloudyMe
  code: verified
  code_url: https://etherscan.io/address/0x3738f608b685320ea3f41254a5e0ca0dc4624617#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa32c83dafed34eb2e0fc15a8948d8713e6ba334f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 47
impact: liveness
action: Replace the signer with setSignedAddress before moving the current signer's account to real code.
evidence_level: source
checks:
- id: recover
  source: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  file: CloudyMe.sol
  line: 1678
  has: require(ECDSA.recover(ECDSA.toEthSignedMessageHash(keccak256(abi.encodePacked(to, amount))),_singature) ==
    sig
  says: wlMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: setter
  source: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  file: CloudyMe.sol
  line: 1707
  has: function setSignedAddress
  says: setSignedAddress changes the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  fn: signAddress()(address)
  is: '0xad570bc60adc14772542503d4d68b04486d18606'
  says: The signer it keeps in storage is 0xad570bc60adc14772542503d4d68b04486d18606 at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-code
  code: '0xad570bc60adc14772542503d4d68b04486d18606'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: guard-1
  source: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  file: CloudyMe.sol
  line: 1679
  has: totalSupply() + amount <= MAX_SUPPLY
  says: Supply plus the requested amount cannot exceed the cap
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-2
  source: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  file: CloudyMe.sol
  line: 1703
  has: external onlyOwner
  says: Only the owner can set the cap
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-3
  source: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  file: CloudyMe.sol
  line: 1704
  has: MAX_SUPPLY=_MAX_SUPPLY
  says: The setter writes the new cap
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-4
  call: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  fn: totalSupply()(uint256)
  is: 5555
  says: Supply equals the cap
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-5
  call: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  fn: MAX_SUPPLY()(uint256)
  is: 5555
  says: Mint cap at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
- id: guard-6
  call: '0x3738f608b685320ea3f41254a5e0ca0dc4624617'
  fn: owner()(address)
  is: '0xa32c83dafed34eb2e0fc15a8948d8713e6ba334f'
  says: The owner at the block
  for:
  - what
  - justification
  - evidence-1
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a25a85-9399, OpenAI (GPT)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: A positive signed mint would exceed the 5,555 cap; the verified owner-only setter can increase it."
  claims: "7a96438ed57514d06506678dbfac8a5de5f291e1544cce60642d959ffb3902cf"
related: []
---

## What happens

CloudyMe cannot mint another token: all 5,555 places are filled. The owner can raise the limit with setMaxSupply. If the signer then takes real code its ECDSA signatures fail; an EIP-7702 delegation still works.

## Evidence

- [wlMint](https://etherscan.io/address/0x3738f608b685320ea3f41254a5e0ca0dc4624617#code) rejects a mint above the cap. Supply and cap both equal 5,555; the owner can raise the cap.
- [setSignedAddress](https://etherscan.io/address/0x3738f608b685320ea3f41254a5e0ca0dc4624617#code) changes the signer; only the owner can call it.
- The signer at the block is [0xad57…8606](https://etherscan.io/address/0xad570bc60adc14772542503d4d68b04486d18606), an account without code.

## Reviewer notes

### Mechanism

wlMint (CloudyMe.sol, line 1677) recovers a signer on line 1678 and tests it on line 1678 against the signer it keeps in storage (signAddress() returns 0xad570bc60adc14772542503d4d68b04486d18606). Neither isValidSignature selector is in the code, so that account is never asked. setSignedAddress (CloudyMe.sol, line 1707) writes it. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed mint adds amount to totalSupply before comparing with MAX_SUPPLY. A zero amount is not a mint.
- Ruled out: On record means: the study's traced two weeks, the three latest transactions of the last 90 days, and a public table that ends in March 2026.
- Ruled out: Written by the signer recipe: the same reasoning on every card of this kind; the source lines, the function that changes the signer, the signer and the history were read at this contract and every check was run here. No author or refuter read this contract.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-09: checked the signed path at the card block and recorded its reopening condition.
